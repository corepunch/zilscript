const soundLibrary = 'soundbank://soundlibrary/';
const sounds = new Map([
  ['thunder', 'weather/thunder/thunder_02'],
  ['static', 'radios_static/radios_static_03'],
  ['clank', 'doors/doors_metal/metal_11'],
  ['water', 'water/nature/nature_03'],
  ['warning', 'alarms/beeps_and_bloops/tone_04']
]);

const voices = {
  'en-US': { mina: 'Joanna', ivo: 'Matthew' },
  'de-DE': { mina: 'Vicki', ivo: 'Hans' }
};

function speech(text) {
  return text.replace(/[\u0000-\u0009\u000b-\u001f]+/g, ' ')
    .replace(/ *\n */g, '\n')
    .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
    .replace(/\n{2,}/g, '<break time="400ms"/>').replace(/\n/g, '<break time="200ms"/>');
}

function storySpeech(text, cues = [], locale = 'en-US') {
  const opening = /^[^\n]+\n[^\n]+\nCopyright [^\n]+\n(?:Release|Ausgabe) \d+\n\s*\n/i;
  const transcript = text.replace(opening, '').trim();
  // ZILScript records cue offsets in UTF-8 bytes.
  const buffer = Buffer.from(text.trimEnd());
  let cursor = buffer.length - Buffer.byteLength(transcript);
  let ssml = '';
  for (const { kind, offset, value, style } of cues) {
    const start = Math.min(buffer.length, Math.max(cursor, offset));
    const sound = kind === 'sound' && sounds.get(value);
    const end = kind === 'speech' ? Math.min(offset + value, buffer.length) : start;
    if (!sound && end <= start) continue;

    ssml += speech(buffer.toString('utf8', cursor, start));
    if (sound) {
      ssml += '<audio src="' + soundLibrary + sound + '"/>';
    } else {
      const phrase = speech(buffer.toString('utf8', start, end));
      const voiceName = voices[locale]?.[style];
      if (style === 'whisper') ssml += '<amazon:effect name="whispered">' + phrase + '</amazon:effect>';
      else if (voiceName) ssml += '<voice name="' + voiceName + '">' + phrase + '</voice>';
      else ssml += phrase;
    }
    cursor = end;
  }
  return ssml + speech(buffer.toString('utf8', cursor));
}

module.exports = { speech, storySpeech };
