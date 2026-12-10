const Alexa = require('ask-sdk-core');
const { randomInt } = require('node:crypto');
const { SaveConflict } = require('./store');
const voice = require('./voice');
const { speech, storySpeech } = require('./speech');

function slot(intent, name) {
  const heard = intent?.slots?.[name];
  const match = heard?.resolutions?.resolutionsPerAuthority
    ?.find(authority => authority.status.code === 'ER_SUCCESS_MATCH');
  return (match?.values?.[0]?.value?.name ?? heard?.value)?.trim().toLowerCase().replace(/\s+/g, ' ');
}

function createSkill({ books: library, turn, store, skillId }) {
  function say(input, ssml, reprompt) {
    return input.responseBuilder.speak(ssml).reprompt(speech(reprompt)).getResponse();
  }

  const handler = {
    canHandle: () => true,
    async handle(input) {
      const { request } = input.requestEnvelope;
      if (request.type === 'SessionEndedRequest') return input.responseBuilder.getResponse();
      const locale = request.locale ?? 'en-US';
      const words = voice[locale];
      const [book] = library[locale];
      const tell = (text, reprompt = words.prompt) => say(input, speech(text), reprompt);
      function storyResponse(progress, intro = '', outro = '') {
        const ending = progress.running ? outro : words.ending;
        const ssml = [speech(intro), storySpeech(progress.text, progress.cues, locale), speech(ending)]
          .filter(Boolean).join(speech('\n\n'));
        return say(input, ssml || speech(words.prompt), progress.running ? words.prompt : words.ending);
      }
      const intent = request.intent;
      const name = intent?.name;
      const attrs = input.attributesManager.getSessionAttributes();
      const pendingRestart = attrs.restart === book.key;
      input.attributesManager.setSessionAttributes({});

      if (name === 'AMAZON.HelpIntent') return tell(words.help);
      if (name === 'AMAZON.StopIntent' || name === 'AMAZON.CancelIntent') {
        return input.responseBuilder.speak(speech(words.goodbye)).withShouldEndSession(true).getResponse();
      }

      const user = input.requestEnvelope.context.System.user.userId;
      const current = await store.read(user);
      const saves = current?.saves ?? {};
      let saved = saves[book.key];
      if (current?.requestId === request.requestId) return current.response;

      const opening = request.type === 'LaunchRequest' || name === 'ContinueIntent';
      if (opening && saved) return storyResponse(saved, words.continuing);
      if (name === 'AMAZON.RepeatIntent' && saved) return storyResponse(saved);
      if (name === 'RestartIntent' && saved) {
        input.attributesManager.setSessionAttributes({ restart: book.key });
        return tell(words.restart, words.confirm);
      }
      if (pendingRestart && name === 'AMAZON.NoIntent') return tell(words.saved);

      let command;
      if (pendingRestart && name === 'AMAZON.YesIntent') {
        saved = undefined;
      } else if (!opening && saved) {
        const target = slot(intent, 'target');
        command = words.commands[name];
        if (name === 'MoveIntent') command = slot(intent, 'direction');
        if (name === 'DestinationIntent' && target) command = 'travel:' + target;
        if (name === 'CommandIntent') {
          command = slot(intent, 'command');
          if (locale === 'de-DE') command = command?.replace(/^(.+) zu lesen$/, 'lies $1');
        }
        if (words.verbs[name] && target) command = words.verbs[name] + ' ' + target;
        if (!command || command.length > 250) return tell(words.missed);
        if (command === words.save) return tell(words.saved);
        if (command === words.restore || !saved.running) return storyResponse(saved);
      }

      const seed = saved?.seed ?? randomInt(1, 2147483647);
      const commands = saved?.commands ?? [];
      const result = await turn(book, seed, commands, command);
      const next = {
        seed,
        commands: command ? [...commands, command] : commands,
        text: result.text,
        cues: result.cues,
        running: result.running
      };
      const response = storyResponse(next, '', saved ? '' : words.started);
      await store.write(user, current, {
        active: book.key, saves: { ...saves, [book.key]: next }, requestId: request.requestId, response
      });
      return response;
    }
  };

  const builder = Alexa.SkillBuilders.custom()
    .addRequestHandlers(handler)
    .addErrorHandlers({
      canHandle: () => true,
      handle(input, error) {
        const { locale, type } = input.requestEnvelope.request;
        const words = voice[locale] ?? voice['en-US'];
        if (error instanceof SaveConflict) return say(input, speech(words.conflict), words.prompt);
        console.error('Alexa request failed', type, error.name);
        return say(input, speech(words.error), words.prompt);
      }
    });
  if (skillId) builder.withSkillId(skillId);
  return builder.create();
}

module.exports = { createSkill };
