const assert = require('node:assert/strict');
const fs = require('node:fs/promises');
const path = require('node:path');
const test = require('node:test');
const { createSkill } = require('./skill');
const { createEngine } = require('./engine');
const { loadBooks } = require('./index');
const { SaveConflict } = require('./store');
const { storySpeech } = require('./speech');

const root = path.join(__dirname, '..');

function listener(skill, locale, user = 'test-player') {
  let sequence = 0;
  let attributes = {};
  return async function speak(intent, target, requestId = locale + '-' + ++sequence) {
    const event = {
      version: '1.0',
      session: { sessionId: locale, attributes, user: { userId: user } },
      context: { System: { user: { userId: user } }, Viewport: { mode: 'HUB', shape: 'RECTANGLE' } },
      request: {
        type: intent ? 'IntentRequest' : 'LaunchRequest',
        requestId,
        locale,
        ...(intent && { intent: { name: intent, slots: target ?? {} } })
      }
    };
    const envelope = await skill.invoke(event);
    attributes = envelope.sessionAttributes ?? {};
    const response = envelope.response;
    assert.equal(response.card, undefined);
    assert.equal(response.directives, undefined);
    return response.outputSpeech.ssml;
  };
}

test('first-time players hear the scene and a first command, while returning players keep their place', async () => {
  const turn = await createEngine(root);
  const books = await loadBooks(root);
  const legacy = { commands: ['north'] };
  let saved = { active: 'pocket-weather', saves: { 'pocket-weather': legacy } };
  const skill = createSkill({
    books, turn,
    store: {
      read: async () => structuredClone(saved),
      write: async (_, current, save) => {
        assert.equal(current?.revision, saved?.revision);
        saved = structuredClone({ ...save, revision: (current?.revision ?? 0) + 1 });
      }
    }
  });

  for (const [locale, phrases] of Object.entries({
    'en-US': {
      opening: /bridge downstream.*Gatehouse.*listen to the radio/i,
      radio: 'the radio',
      whispered: /I'm in the studio/,
      hint: /needs a handle/,
      west: 'west',
      store: /square imprint/,
      crank: 'the crank',
      taken: /Taken/,
      returning: /Picking up/,
      progress: /needs transmit power/,
      lamp: 'the handlamp',
      switchLamp: 'on the handlamp',
      emptyLamp: /compartment is empty/
    },
    'de-DE': {
      opening: /Brücke im Tal.*Pförtnerhaus.*Höre das Funkgerät/,
      radio: 'das funkgerät',
      whispered: /Ich bin im Studio/,
      hint: /fehlt der Griff/,
      west: 'westen',
      store: /Werkzeuglager|quadratischer Abdruck/,
      crank: 'die kurbel',
      taken: /Genommen/,
      returning: /letzten Stelle/,
      progress: /braucht Sendestrom/,
      lamp: 'die handlampe',
      switchLamp: 'die handlampe ein',
      emptyLamp: /Batteriefach ist leer/
    }
  })) {
    const speak = listener(skill, locale);
    const opening = await speak();
    assert.match(opening, phrases.opening);
    assert.match(opening, /thunder_02/);
    assert.doesNotMatch(opening, /Copyright|Ausgabe \d|Release \d/);

    const whispered = await speak('ListenIntent', { target: { value: phrases.radio } });
    assert.match(whispered, /radios_static_03.*<amazon:effect name="whispered">/);
    assert.match(whispered, phrases.whispered);
    assert.equal(await speak('AMAZON.RepeatIntent'), whispered);
    assert.match(await speak('HintIntent'), phrases.hint);
    assert.match(await speak('ProgressIntent'), phrases.progress);
    const move = { direction: { value: phrases.west } };
    assert.match(await speak('MoveIntent', move, locale + '-move'), phrases.store);
    const revision = saved.revision;
    assert.match(await speak('MoveIntent', move, locale + '-move'), phrases.store);
    assert.equal(saved.revision, revision);
    assert.match(await speak('TakeIntent', { target: { value: phrases.crank } }), phrases.taken);
    await speak('AMAZON.StopIntent');

    const returning = listener(skill, locale);
    assert.match(await returning(), phrases.returning);
    assert.match(await returning('InventoryIntent'), /crank|Kurbel/i);
    await returning('RestartIntent');
    await returning('AMAZON.NoIntent');
    assert.match(await returning('InventoryIntent'), /crank|Kurbel/i);
    assert.match(await returning('TakeIntent', { target: { value: phrases.lamp } }), phrases.taken);
    assert.match(await returning('SwitchIntent', { target: { value: phrases.switchLamp } }), phrases.emptyLamp);
  }
  assert.deepEqual(saved.saves['pocket-weather'], legacy);
});

test('players can follow a hint, travel by name and use the spoken scenery and item names', async () => {
  const turn = await createEngine(root);
  const books = await loadBooks(root);
  const saves = new Map();
  const skill = createSkill({ books, turn, store: {
    read: async user => saves.get(user),
    write: async (user, current, save) => saves.set(user, save)
  } });

  for (const [locale, trials] of Object.entries({
    'en-US': [
      ['HintIntent', '', /needs a handle/],
      ['HintLocationIntent', 'the handle', /tool store is west/],
      ['HintActionIntent', '', /Pick up the iron crank/],
      ['HintCommandIntent', '', /Take the crank/],
      ['DestinationIntent', 'the station yard', /tide mark/],
      ['DestinationIntent', 'the cable vault', /Water covers the cable vault steps/],
      ['LookIntent', '', /tide mark/],
      ['DestinationIntent', 'the battery room', /charge meter/],
      ['ExamineIntent', 'the charge meter', /battery still has power/],
      ['TakeIntent', 'the spare ceramic fuse', /Taken/],
      ['DestinationIntent', 'the loading bay', /ladder drops/],
      ['ClimbDownIntent', '', /ledge above a culvert/],
      ['ClimbUpIntent', '', /ladder drops/],
      ['DestinationIntent', 'the lookout', /Bus headlights/],
      ['ExamineIntent', 'the plank', /station side/],
      ['PushIntent', 'the plank', /reach it from here/],
      ['MoveIntent', 'east', /gap is wider/],
      ['DestinationIntent', 'the sluice', /square socket/],
      ['DestinationIntent', 'the tool store', /square imprint/],
      ['TakeIntent', 'the iron crank', /Taken/],
      ['DestinationIntent', 'the sluice', /square socket/],
      ['PutIntent', 'the crank in the socket', /clicks into place/],
      ['TurnIntent', 'the crank', /water rushes/i],
      ['DestinationIntent', 'the cable vault', /wet lines/i]
    ],
    'de-DE': [
      ['HintIntent', '', /fehlt der Griff/],
      ['HintLocationIntent', 'den griff', /Werkzeuglager.*westlich/],
      ['HintActionIntent', '', /eiserne Kurbel/],
      ['HintCommandIntent', '', /Nimm die Kurbel/],
      ['DestinationIntent', 'das studio', /Mina hält/],
      ['DestinationIntent', 'den batterieraum', /Messgerät tickt/],
      ['ExamineIntent', 'das messgerät', /Batterie liefert noch Strom/],
      ['TakeIntent', 'die ersatzsicherung', /Genommen/],
      ['TakeIntent', 'die trockenbatterie', /Genommen/],
      ['DestinationIntent', 'zur laderampe', /Leiter führt/],
      ['ClimbDownIntent', '', /Absatz über dem Kanal/],
      ['ClimbUpIntent', '', /Leiter führt/],
      ['DestinationIntent', 'die werkstatt', /Werkbänke/],
      ['TakeIntent', 'das seil und den schraubenschlüssel', /Seil.*[Gg]enommen.*Schraubenschlüssel.*[Gg]enommen/i],
      ['DestinationIntent', 'die fußbrücke', /überflutete Straße/],
      ['TakeIntent', 'die signalkarte', /Genommen/],
      ['CommandIntent', 'die signalkarte zu lesen', /Drei Töne heißen/],
      ['DestinationIntent', 'zum ausguck', /Scheinwerfer/],
      ['ExamineIntent', 'das brett', /Stationsseite/]
    ]
  })) {
    const speak = listener(skill, locale);
    await speak();
    for (const [intent, target, expected] of trials) {
      const field = intent === 'MoveIntent' ? 'direction' : intent === 'CommandIntent' ? 'command' : 'target';
      assert.match(await speak(intent, target ? { [field]: { value: target } } : {}), expected,
        [locale, intent, target].join(' '));
    }
  }
});

test('localized character voices preserve UTF-8 cue boundaries and escape text', () => {
  const dialogue = 'Ivo: Die Straße ist frei. Mina: Glück gehabt & weiter.';
  const first = 'Die Straße ist frei.';
  const second = 'Glück gehabt & weiter.';
  const cues = [
    { kind: 'speech', style: 'ivo', offset: Buffer.byteLength('Ivo: '), value: Buffer.byteLength(first) },
    { kind: 'speech', style: 'mina', offset: Buffer.byteLength('Ivo: ' + first + ' Mina: '), value: Buffer.byteLength(second) }
  ];
  assert.equal(storySpeech(dialogue, cues, 'de-DE'),
    'Ivo: <voice name="Hans">Die Straße ist frei.</voice> Mina: <voice name="Vicki">Glück gehabt &amp; weiter.</voice>');
  assert.equal(storySpeech('<audio/> & symbols.'), '&lt;audio/&gt; &amp; symbols.');
});

test('a concurrent save asks the listener to retry', async () => {
  const books = await loadBooks(root);
  const skill = createSkill({
    books, turn: async () => ({ text: 'Gatehouse', running: true }),
    store: { read: async () => undefined, write: async () => { throw new SaveConflict(); } }
  });
  assert.match(await listener(skill, 'en-US')(), /try your command again/);
});

test('each Alexa model invokes the single free voice adventure', async () => {
  const manifest = require('./skill-package/skill.json').manifest;
  assert.equal(manifest.privacyAndCompliance.allowsPurchases, false);
  assert.deepEqual(manifest.apis.custom.interfaces, []);
  for (const [locale, books] of Object.entries(await loadBooks(root))) {
    const { languageModel } = require('./skill-package/interactionModels/custom/' + locale + '.json').interactionModel;
    assert.equal(books.length, 1);
    const title = books[0].title;
    const listing = manifest.publishingInformation.locales[locale];
    assert.match(languageModel.invocationName, /^[a-z]+ [a-z]+$/u);
    assert.equal(languageModel.invocationName, title.toLowerCase());
    assert.equal(listing.name, title);
    const launch = locale === 'de-DE' ? 'öffne' : 'open';
    assert.equal(listing.examplePhrases[0], `Alexa, ${launch} ${title}`);
    for (const [field, size] of [['smallIconUri', 108], ['largeIconUri', 512]]) {
      const file = listing[field].replace(/^file:\/\//u, '');
      const png = await fs.readFile(path.join(__dirname, 'skill-package', file));
      assert.equal(png.toString('ascii', 12, 16), 'IHDR');
      assert.equal(png.readUInt32BE(16), size);
      assert.equal(png.readUInt32BE(20), size);
    }
    const utterances = languageModel.intents.flatMap(intent => intent.samples ?? []);
    assert.equal(new Set(utterances).size, utterances.length);
  }
});
