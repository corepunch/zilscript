const { createHash } = require('node:crypto');
const { GetItemCommand, PutItemCommand } = require('@aws-sdk/client-dynamodb');

class SaveConflict extends Error {}

function createStore(client, table) {
  function key(userId) {
    return { player: { S: createHash('sha256').update(userId).digest('hex') } };
  }

  return {
    async read(userId) {
      const { Item } = await client.send(new GetItemCommand({
        TableName: table, Key: key(userId), ConsistentRead: true
      }));
      return Item && { revision: Number(Item.revision.N), ...JSON.parse(Item.save.S) };
    },

    async write(userId, current, save) {
      const revision = current?.revision ?? 0;
      try {
        await client.send(new PutItemCommand({
          TableName: table,
          Item: {
            ...key(userId),
            revision: { N: String(revision + 1) },
            save: { S: JSON.stringify(save) }
          },
          ConditionExpression: revision ? 'revision = :revision' : 'attribute_not_exists(player)',
          ...(revision && { ExpressionAttributeValues: { ':revision': { N: String(revision) } } })
        }));
      } catch (error) {
        if (error.name === 'ConditionalCheckFailedException') throw new SaveConflict();
        throw error;
      }
    }
  };
}

module.exports = { createStore, SaveConflict };
