
/* ======================================================================
 * Import Node Package
 * ====================================================================== */

var express = require('express');
var jwt = require ('jsonwebtoken');
var router = express.Router();
var assert = require('assert');

/* ======================================================================
 * Contect Database
 * ====================================================================== */

var service = require('./../../setting/service');
var password = require('./../../setting/password');

/* ======================================================================
 * Schema
 * ====================================================================== */

var User = require('./../../schema/user');
var Auth = require('./../../schema/auth');

/* ======================================================================
 * Router
 * ====================================================================== */

// GET: http://127.0.0.1:8000/v1.0/auth/token
router.get('/token', function(req, res) {
    res.json({ status: 200, success: true, message: 'OK' });
});

// POST: http://127.0.0.1:8000/v1.0/auth/token
router.post('/token', function(req, res) {
    var email = req.body.email;
    // strings only: an object such as {"$ne": null} would turn into a MongoDB query operator
    if (typeof email !== 'string' || typeof req.body.password !== 'string') {
        return res.json({ status: 400, message: 'BAD REQUEST' });
    }
    User.findOne({ email: email }).exec().then(function(responseUser) {
        if (!responseUser || !password.verify(req.body.password, responseUser.password)) {
            return res.json({ status: 401, message: 'UNAUTHORIZED' });
        }
        var payload = { _id: String(responseUser._id), email: responseUser.email }; // jsonwebtoken needs a plain object
        Auth.findOne({ email: email }).exec().then(function(responseAuth) {
            if (responseAuth) {
                var token = jwt.sign(payload, service.secret, { expiresIn: service.expires, algorithm: 'HS256' });
                res.json({ status: 200, success: true, message: 'OK', token: token });
            } else {
                var auth = new Auth({ email: email, admin: 0 });
                auth.save().then(function(responseAuth) {
                    var token = jwt.sign(payload, service.secret, { expiresIn: service.expires, algorithm: 'HS256' });
                    res.json({ status: 201, created: true, message: 'CREATED', token: token });
                }).catch(function(err) { res.json({ status: 400, message: 'BAD REQUEST' }); });
            }
        }).catch(function(err) { res.json({ status: 400, message: 'BAD REQUEST' }); });
    }).catch(function(err) { res.json({ status: 400, message: 'BAD REQUEST' }); });
});

module.exports = router;