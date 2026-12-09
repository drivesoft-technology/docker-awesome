
/* ======================================================================
 * Import Node Package
 * ====================================================================== */

var express     = require('express');
var router      = express.Router();

/* ======================================================================
 * Schema
 * ====================================================================== */

var User = require('./../../schema/user');
var Auth = require('./../../schema/auth');

/* ======================================================================
 * Router
 * ====================================================================== */

// GET: http://localhost:8000/v1.0/users (admins only: col_auth.admin = 1)
router.get ('', function (req, res) {
    Auth.findOne({ email: req.auth.email }).exec().then(function(responseAuth) {
        if (!responseAuth || responseAuth.admin !== 1) {
            return res.status(403).json({ status: 403, message: 'FORBIDDEN' });
        }
        return listUsers(res);
    }).catch(function(err) { res.json({ status: 400, message: 'BAD REQUEST' }); });
});

function listUsers (res) {
    return User.find().select('-password').exec().then(function(responseUsers) {
        if (responseUsers) {
            res.json ({ status: 200, success: true, message: 'OK', items: responseUsers }); 
        } else {
            res.json({ status: 400, message: 'BAD REQUEST' });
        }
    }).catch(function(err) { res.json({ status: 400, message: 'BAD REQUEST' }); });
}

module.exports = router;