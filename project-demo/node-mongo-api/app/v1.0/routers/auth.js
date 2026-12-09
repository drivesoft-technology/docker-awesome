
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
var ratelimit = require('./../../setting/ratelimit');

// 10 failed logins per client IP in 15 minutes, then 429 until the window ends
var loginLimiter = ratelimit.create({ max: 10, windowMs: 15 * 60 * 1000 });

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
    // the socket address, not X-Forwarded-For: the API is not behind a proxy, so that header is client-controlled
    var client = req.socket.remoteAddress;
    if (loginLimiter.blocked(client)) {
        return res.status(429).json({ status: 429, message: 'TOO MANY REQUESTS' });
    }
    var email = req.body.email;
    // strings only: an object such as {"$ne": null} would turn into a MongoDB query operator
    if (typeof email !== 'string' || typeof req.body.password !== 'string') {
        return res.json({ status: 400, message: 'BAD REQUEST' });
    }
    User.findOne({ email: email }).exec().then(function(responseUser) {
        if (!responseUser || !password.verify(req.body.password, responseUser.password)) {
            loginLimiter.fail(client);
            return res.json({ status: 401, message: 'UNAUTHORIZED' });
        }
        loginLimiter.reset(client);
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