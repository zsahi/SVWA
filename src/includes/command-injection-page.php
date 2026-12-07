<?php
require __DIR__.'/app.php';
$data = input();
$target = field($data, 'ip', '127.0.0.1');

if (PHP_OS_FAMILY === 'Windows') {
    $prefix = 'ping -n 4 ';
} else {
    $prefix = 'ping -c 4 -W 2 ';
}
// Intentionally vulnerable: 
// input is added directly to a shell command.
switch ($mode) {
    case 'plain':
        $label = 'no quotes';
        $command = $prefix . $target;
        break;
    case 'single':
        $label = 'single quotes';
        $command = $prefix . "'" . $target . "'";
        break;
    case 'double':
        $label = 'double quotes';
        $command = $prefix . '"' . $target . '"';
        break;
}

start_page('Ping a device - ' . $label, 'Command Injection');
lab_form('IP address', 'ip', $target, 'Ping');
if (array_key_exists('ip', $data)) {
    $output = shell_exec($command . ' 2>&1');
    echo '<div class="panel">';
    echo '<p><strong>Command executed:</strong> <code>' . h($command) . '</code></p>';
    echo '<pre>' . h($output) . '</pre></div>';
}
end_page();
