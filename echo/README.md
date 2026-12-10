# Bridge Warning / Bus retten for Alexa

This private skill plays one free, twenty-room ZILScript adventure for
teenagers, with US English and German editions. A storm has knocked the
valley station off air. Repair it and warn the driver of an approaching bus.

- English — “Alexa, open Bridge Warning.” Then “listen to the radio,”
  “look around,” “go to the tool store,” or “pick up the crank.”
- Deutsch — „Alexa, öffne Bus retten.“ Dann „höre das Funkgerät“,
  „schau dich um“, „geh zum Werkzeuglager“ oder „nimm die Kurbel“.

“Hint” or „Tipp“ offers a progressively more direct clue. Follow up with
“Where should I look?”, “What should I do with it?”, or “What command
should I say?” In German, try „Wo soll ich suchen?“, „Was mache ich
damit?“ or „Welchen Befehl soll ich sagen?“ Named travel follows open
exits. “Repeat” or
„Wiederholen“ replays the last story response. Ask “what is left?” or
„was fehlt noch?“ for the station's status. Stop at any point and reopen
the skill to read back the latest turn. The two languages have their own
saves. “Start over” or „von vorne“ asks for confirmation.

The skill uses Alexa speech, localized character voices, a whispered radio
message, and short Sound Library effects. The ZILScript engine and its
selected sources run on AWS Lambda. DynamoDB stores a seed and an action log
per edition using a hash of the skill-specific Alexa account identifier.
Lambda replays the log to resume a turn.

## Local checks

With Node.js 24 installed, run the following in `echo/`.

```sh
npm ci
npm test
npm run build
```

The tests send Alexa request envelopes through the real Alexa SDK and play
both adventures in the packaged Lua runtime. The build stages the Lambda
code and the selected stories under `build/lambda/`.

## Deploy for developer testing

Install the Alexa Skills Kit CLI, AWS CLI v2, and AWS SAM CLI. Sign in to an
Amazon Developer account with a vendor ID and an AWS account authorized to
deploy Lambda, DynamoDB, IAM roles, and the SAM artifact bucket.

```sh
ask configure --profile zilscript-echo
aws login --profile zilscript-echo --region us-east-1
```

On the first deployment, create the development skill and retain its returned
`skillId`. For subsequent deployments use the existing ID.

```sh
mkdir -p build
node -e '
  const fs = require("node:fs");
  const data = require("./skill-package/skill.json");
  for (const locale of Object.values(data.manifest.publishingInformation.locales)) {
    delete locale.smallIconUri;
    delete locale.largeIconUri;
  }
  fs.writeFileSync("build/initial-skill.json", JSON.stringify(data));
'
ask smapi create-skill-for-vendor --profile zilscript-echo \
  --manifest file:build/initial-skill.json
```

Set `SKILL_ID` to that value before running the deployment. The stack
restricts Lambda invocation to that Alexa skill and gives the Lambda access
to its own saves table. To provision AWS before creating a skill, deploy
without the `AlexaSkillId` parameter. Apply the same stack with the skill ID
once the skill exists to enable Alexa invocation.

```sh
npm run build
sam deploy --profile zilscript-echo --region us-east-1 \
  --stack-name zilscript-echo-dev --resolve-s3 --capabilities CAPABILITY_IAM \
  --parameter-overrides "AlexaSkillId=$SKILL_ID"

export SKILL_ENDPOINT=$(aws cloudformation describe-stacks \
  --profile zilscript-echo --region us-east-1 --stack-name zilscript-echo-dev \
  --query 'Stacks[0].Outputs[?OutputKey==`SkillEndpoint`].OutputValue | [0]' --output text)
ask smapi get-skill-manifest --profile zilscript-echo --skill-id "$SKILL_ID" \
  --stage development | node -e '
  const fs = require("node:fs");
  const {manifest: remote} = JSON.parse(fs.readFileSync(0, "utf8"));
  const data = require("./skill-package/skill.json");
  data.manifest.apis.custom.endpoint = {uri: process.env.SKILL_ENDPOINT};
  for (const [locale, listing] of Object.entries(data.manifest.publishingInformation.locales)) {
    const current = remote.publishingInformation.locales[locale];
    for (const field of ["smallIconUri", "largeIconUri"]) {
      if (current?.[field]) listing[field] = current[field];
      else delete listing[field];
    }
  }
  fs.writeFileSync("build/skill.json", JSON.stringify(data));
'
ask smapi update-skill-manifest --profile zilscript-echo --skill-id "$SKILL_ID" \
  --stage development --manifest file:build/skill.json
ask smapi set-interaction-model --profile zilscript-echo --skill-id "$SKILL_ID" \
  --stage development --locale en-US \
  --interaction-model file:skill-package/interactionModels/custom/en-US.json
ask smapi set-interaction-model --profile zilscript-echo --skill-id "$SKILL_ID" \
  --stage development --locale de-DE \
  --interaction-model file:skill-package/interactionModels/custom/de-DE.json
ask smapi get-skill-status --profile zilscript-echo --skill-id "$SKILL_ID"
```

The manifest API accepts URLs for uploaded icons. The local icon files under
`skill-package/assets/images/` are included when importing through the
[Skill Package API](https://developer.amazon.com/en-US/docs/alexa/smapi/skill-package-api-reference.html).
To change an icon, import it with the package or upload it in the console.
The manifest update above keeps the URLs already assigned by Alexa.

<details>
<summary>Store icon ImageGen prompt</summary>

> Create one square store icon illustration for a teen voice adventure, with no text. A simple, bold silhouette of a hilltop radio tower sending two warm amber waves above a dark river and the broken span of a bridge. A deep blue stormy sky and a warm amber beacon. Use strong contrast, clean silhouettes, and a centered composition that reads clearly at 108 pixels. The tone is adventurous and urgent. Keep the important art in the central 75 percent. Fill the square edge to edge, with no border, no logo, no lettering, and no people. Polished illustrated game cover, minimal detail, no watermark.

</details>

After Amazon builds the model successfully, enable the skill for development.

```sh
ask smapi set-skill-enablement --profile zilscript-echo --skill-id "$SKILL_ID" --stage development
```

Select English (US) or German (DE) in the [developer console](https://developer.amazon.com/alexa/console/ask)
or on an Echo registered to the developer account. Use the invocation and
commands for that locale.
