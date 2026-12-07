<?php
require __DIR__.'/../includes/app.php';

$file=isset($_GET['file']) ? $_GET['file'] : 'welcome.txt';

// Intentionally vulnerable: user input can escape the notes directory.
$path=__DIR__.'/notes/'.$file;
$contents=false;
if (is_file($path) && is_readable($path)) {
    $contents=@file_get_contents($path,false,null,0,65536);
}
start_page('Student notes','Path Traversal');
?>
<p class="lead">Shared notes for your web security class.</p>
<div class="panel">
<p><a href="?file=welcome.txt">Welcome</a> &middot; 
<a href="?file=http.txt">HTTP basics</a></p>
<pre><?=h($contents===false ? 'Note not found.' : $contents)?></pre>
</div>
<p>
<a href="/labs/path-traversal-explanation.php">Lab explanation and fix (spoilers)</a></p>
<?php end_page();
