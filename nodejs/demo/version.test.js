const test = require('node:test');
const assert = require('node:assert');
const { isNewer } = require('./version');

test('compares versions', () => {
  assert.ok(isNewer('1.10.0', '1.9.0'));
  assert.ok(!isNewer('1.9.0', '1.10.0'));
});
