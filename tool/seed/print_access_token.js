const fs = require('fs');
const path = require('path');
const { execSync } = require('child_process');

const firebaseBin = execSync('which firebase').toString().trim();
const toolsRoot = path.resolve(path.dirname(fs.realpathSync(firebaseBin)), '../..');
const auth = require(path.join(toolsRoot, 'lib/auth'));
const scopes = require(path.join(toolsRoot, 'lib/scopes'));

const account = auth.getGlobalDefaultAccount();
if (!account?.tokens?.refresh_token) {
  process.stderr.write('No Firebase CLI account. Run: firebase login\n');
  process.exit(1);
}

auth
  .getAccessToken(account.tokens.refresh_token, [scopes.CLOUD_PLATFORM])
  .then((tokens) => {
    if (!tokens?.access_token) {
      process.stderr.write('Firebase CLI did not return an access token.\n');
      process.exit(1);
    }
    process.stdout.write(tokens.access_token);
  })
  .catch((error) => {
    process.stderr.write(`${error}\n`);
    process.exit(1);
  });
