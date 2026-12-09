
/* ======================================================================
 * Failed-login limiter (in memory, one container)
 * After `max` failed attempts from one key within `windowMs`, the key is
 * blocked until the window ends. A successful login clears the key.
 * ====================================================================== */

exports.create = function (options) {
    var max = options.max;
    var windowMs = options.windowMs;
    var fails = new Map();

    function current(key, now) {
        var entry = fails.get(key);
        if (entry && now - entry.start >= windowMs) {
            fails.delete(key);
            return null;
        }
        return entry || null;
    }

    return {
        blocked: function (key, now) {
            var entry = current(key, now === undefined ? Date.now() : now);
            return !!entry && entry.count >= max;
        },
        fail: function (key, now) {
            if (now === undefined) now = Date.now();
            var entry = current(key, now);
            if (!entry) {
                if (fails.size >= 10000) fails.clear(); // keep memory bounded
                entry = { start: now, count: 0 };
                fails.set(key, entry);
            }
            entry.count += 1;
        },
        reset: function (key) {
            fails.delete(key);
        }
    };
};
