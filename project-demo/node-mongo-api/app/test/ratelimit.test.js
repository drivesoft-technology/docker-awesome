var test = require('node:test');
var assert = require('node:assert');
var ratelimit = require('../setting/ratelimit');

test('blocks a key after max failures and unblocks after the window', function () {
    var limiter = ratelimit.create({ max: 3, windowMs: 1000 });
    for (var i = 0; i < 3; i++) {
        assert.ok(!limiter.blocked('ip', 0));
        limiter.fail('ip', 0);
    }
    assert.ok(limiter.blocked('ip', 999));
    assert.ok(!limiter.blocked('other-ip', 999));
    assert.ok(!limiter.blocked('ip', 1000));
});

test('a successful login clears the failures', function () {
    var limiter = ratelimit.create({ max: 2, windowMs: 1000 });
    limiter.fail('ip', 0);
    limiter.reset('ip');
    limiter.fail('ip', 0);
    assert.ok(!limiter.blocked('ip', 0));
});
