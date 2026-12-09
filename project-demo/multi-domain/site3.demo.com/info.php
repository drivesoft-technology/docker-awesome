<?php
// Demo page: PHP version and loaded extensions.
// phpinfo() is not used: it also prints environment variables
// (database passwords), file paths and the whole configuration.
header('Content-Type: text/plain; charset=utf-8');
echo 'PHP Version ', PHP_VERSION, ' (', PHP_SAPI, ")\n\nExtensions:\n";
$extensions = get_loaded_extensions();
natcasesort($extensions);
foreach ($extensions as $name) {
    echo '  ', $name, ' ', phpversion($name), "\n";
}
