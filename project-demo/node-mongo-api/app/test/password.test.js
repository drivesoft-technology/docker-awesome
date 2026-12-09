var test = require('node:test');
var assert = require('node:assert');
var password = require('../setting/password');

test('hash verifies only the right password', function () {
    var stored = password.hash('admin');
    assert.ok(stored.startsWith('scrypt$'));
    assert.ok(password.verify('admin', stored));
    assert.ok(!password.verify('wrong', stored));
});

test('plain-text or malformed stored values never verify', function () {
    assert.ok(!password.verify('admin', 'admin'));
    assert.ok(!password.verify('admin', undefined));
    assert.ok(!password.verify({ $ne: null }, password.hash('admin')));
});
