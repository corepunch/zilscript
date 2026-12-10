const fs = require('node:fs/promises');
const path = require('node:path');
const { DynamoDBClient } = require('@aws-sdk/client-dynamodb');
const catalog = require('./catalog.json');
const { createEngine } = require('./engine');
const { createSkill } = require('./skill');
const { createStore } = require('./store');

async function loadBooks(root) {
  return Object.fromEntries(await Promise.all(Object.entries(catalog).map(async ([locale, library]) => {
    const books = await Promise.all(library.books.map(async book => {
      const directory = path.posix.join(library.directory, book.slug);
      const file = path.join(root, directory, 'game.json');
      const { id, title, startFile } = JSON.parse(await fs.readFile(file, 'utf8'));
      const key = library.directory === 'books' ? book.slug : id;
      return { ...book, directory, key, title, startFile };
    }));
    return [locale, books];
  })));
}

let skill;

exports.handler = async function handler(event, context) {
  if (!skill) {
    const root = path.join(__dirname, 'game');
    const { ALEXA_SKILL_ID: skillId, SAVES_TABLE: table } = process.env;
    if (!skillId || !table) throw new Error('Missing Alexa skill ID or saves table');
    const [books, turn] = await Promise.all([loadBooks(root), createEngine(root)]);
    skill = createSkill({ books, turn, store: createStore(new DynamoDBClient({}), table), skillId });
  }
  return skill.invoke(event, context);
};

exports.loadBooks = loadBooks;
