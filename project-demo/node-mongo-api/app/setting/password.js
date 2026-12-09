
/* ======================================================================
 * Password hashing (scrypt, Node.js built-in crypto)
 * Stored format: scrypt$<salt hex>$<hash hex>
 * Make a hash: node -e "console.log(require('./setting/password').hash('admin'))"
 * ====================================================================== */

var crypto = require('crypto');

exports.hash = function (password) {
    var salt = crypto.randomBytes(16).toString('hex');
    return 'scrypt$' + salt + '$' + crypto.scryptSync(password, salt, 64).toString('hex');
};

exports.verify = function (password, stored) {
    var parts = String(stored || '').split('$');
    if (typeof password !== 'string' || parts.length !== 3 || parts[0] !== 'scrypt') return false;
    var expected = Buffer.from(parts[2], 'hex');
    var actual = crypto.scryptSync(password, parts[1], expected.length);
    return expected.length > 0 && crypto.timingSafeEqual(actual, expected);
};
