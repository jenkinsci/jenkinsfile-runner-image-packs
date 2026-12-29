const semver = require('semver');

exports.isNewer = (a, b) => semver.gt(a, b);
