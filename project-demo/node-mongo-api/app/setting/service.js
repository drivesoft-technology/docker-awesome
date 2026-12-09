
/* ======================================================================
 * Config RESTful API
 * ====================================================================== */

module.exports = {
    
    /* api service */
    'db_address' : '0.0.0.0',
    'port'       : 8000,

    /* db service */
    'db_host'    : 'mongodb',
    'db_port'    : 27017,
    'db_user'    : 'root',
    'db_pass'    : '123456',
    'db_name'    : 'db_node_api',
    
    /* url */
    'apiUrl'     : 'http://0.0.0.0:8000',
    // set JWT_SECRET to keep tokens valid across restarts; never commit the value
    'secret'     : process.env.JWT_SECRET || require('crypto').randomBytes(32).toString('hex'),
    // browser origin allowed to call the API (CORS); empty = same origin only
    'corsOrigin' : process.env.CORS_ORIGIN || '',
    'expires'    : (1440 * 1) // expires in 24 hours (1440:24 hours)
    
};