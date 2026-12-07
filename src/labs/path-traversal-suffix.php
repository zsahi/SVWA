<?php
require __DIR__.'/../includes/app.php';
$file=field($_GET,'file','welcome');
$path=__DIR__.'/notes/'.$file.'.txt';
// Teaching simulation: legacy filesystem APIs truncated paths at a null byte.
// Modern PHP rejects these paths; explicitly emulate the historical behavior.
$path=explode("\0",$path,2)[0];
$contents=false;
if (is_file($path) && is_readable($path)) {
    $contents=@file_get_contents($path,false,null,0,65536);
}
start_page('Student notes v2','Path Traversal');
?>
<p class="lead">Shared class notes. The .txt extension is added automatically.</p>
<div class="panel">
<p><a href="?file=welcome">Welcome</a> &middot; <a href="?file=http">HTTP basics</a></p>
<pre><?=h($contents===false ? 'Note not found.' : $contents)?></pre>
</div>
<p><a href="/labs/path-traversal-explanation.php">Lab explanation and fix (spoilers)</a></p>
<?php end_page();
