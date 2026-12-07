<?php
require __DIR__.'/app.php';
$data=input();
$target=field($data,'ip','127.0.0.1');
$labels=['plain'=>'no quotes','single'=>'single quotes','double'=>'double quotes'];
$command=null;
$output='';
if (array_key_exists('ip',$data)) {
    $prefix=PHP_OS_FAMILY==='Windows' ? 'ping -n 4 ' : 'ping -c 4 -W 2 ';
    $quote=['plain'=>'','single'=>"'",'double'=>'"'][$mode];
    // Intentionally vulnerable: quotes alone do not make shell input safe.
    $command=$prefix.$quote.$target.$quote;
    $output=shell_exec($command.' 2>&1') ?? '';
}
start_page('Ping a device — '.$labels[$mode],'Command Injection');
lab_form('IP address','ip',$target,'Ping');
if ($command!==null): ?>
<div class="panel"><p><strong>Command executed:</strong> <code><?=h($command)?></code></p><pre><?=h($output)?></pre></div>
<?php endif; end_page();
