const voice = {
  'en-US': {
    prompt: 'What do you do?',
    help: 'Speak your next move. You can look around, go west or go to the tool store, take an object, or listen to the radio. Say hint for a clue, then ask where to look. Say repeat to hear the last turn.',
    goodbye: 'Your place is saved. See you next time.',
    continuing: 'Picking up where you left off.',
    started: 'Try saying, listen to the radio.',
    ending: 'Say start over to play again.',
    restart: 'Start Bridge Warning over from the beginning?',
    confirm: 'Say yes or no.',
    saved: 'Your place is saved.',
    missed: 'I missed that. Say a short action or start your command with try.',
    conflict: 'Another turn just finished. Say repeat or try your command again.',
    error: 'I could not load that turn. Please try again.',
    commands: {
      LookIntent: 'look', InventoryIntent: 'inventory', HintIntent: 'hint', ProgressIntent: 'score',
      HintLocationIntent: 'cluewhere', HintActionIntent: 'cluehow', HintCommandIntent: 'cluesay',
      ClimbDownIntent: 'down', ClimbUpIntent: 'up', BroadcastIntent: 'broadcast', 'AMAZON.YesIntent': 'yes', 'AMAZON.NoIntent': 'no'
    },
    verbs: {
      ExamineIntent: 'examine', TakeIntent: 'take', OpenIntent: 'open', ReadIntent: 'read',
      ListenIntent: 'listen to', TurnIntent: 'turn', PullIntent: 'pull', PushIntent: 'push',
      TieIntent: 'tie', PutIntent: 'put', UseIntent: 'use', TalkIntent: 'talk to',
      WaveIntent: 'wave', WearIntent: 'wear', ShowIntent: 'show', SwitchIntent: 'turn'
    },
    save: 'save',
    restore: 'restore'
  },
  'de-DE': {
    prompt: 'Was tust du?',
    help: 'Sag, was du tun möchtest. Du kannst dich umschauen, nach Westen oder zum Werkzeuglager gehen, etwas nehmen oder am Funkgerät lauschen. Sag Tipp für einen Hinweis. Danach kannst du fragen, wo du suchen sollst. Sag Wiederholen für den letzten Zug.',
    goodbye: 'Dein Spielstand ist gespeichert. Bis zum nächsten Mal.',
    continuing: 'Du spielst an deiner letzten Stelle weiter.',
    started: 'Sag zum Beispiel: Höre das Funkgerät.',
    ending: 'Sag von vorne, um noch einmal zu spielen.',
    restart: 'Möchtest du das Abenteuer neu starten?',
    confirm: 'Sag ja oder nein.',
    saved: 'Dein Spielstand ist gespeichert.',
    missed: 'Das habe ich nicht verstanden. Sag eine kurze Handlung oder beginne mit versuche.',
    conflict: 'Ein anderer Zug wurde gerade gespeichert. Sag Wiederholen oder versuche deinen Befehl noch einmal.',
    error: 'Der Zug konnte nicht geladen werden. Versuch es bitte noch einmal.',
    commands: {
      LookIntent: 'schau dich um', InventoryIntent: 'inventar', HintIntent: 'tipp', ProgressIntent: 'score',
      HintLocationIntent: 'cluewhere', HintActionIntent: 'cluehow', HintCommandIntent: 'cluesay',
      ClimbDownIntent: 'hinunter', ClimbUpIntent: 'up', BroadcastIntent: 'sende', 'AMAZON.YesIntent': 'ja', 'AMAZON.NoIntent': 'nein'
    },
    verbs: {
      ExamineIntent: 'untersuche', TakeIntent: 'nimm', OpenIntent: 'öffne', ReadIntent: 'lies',
      ListenIntent: 'höre', TurnIntent: 'drehe', PullIntent: 'ziehe', PushIntent: 'drück',
      TieIntent: 'binde', PutIntent: 'stecke', UseIntent: 'benutze', TalkIntent: 'sprich mit',
      WaveIntent: 'schwenke', WearIntent: 'trage', ShowIntent: 'zeige', SwitchIntent: 'schalte'
    },
    save: 'speichern',
    restore: 'laden'
  }
};

module.exports = voice;
