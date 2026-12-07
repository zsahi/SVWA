<?php
require __DIR__.'/../includes/app.php';
$file=field($_GET,'file','notes/welcome.txt');
start_page('File include','Path Traversal');
?>
<p class="lead">Shared notes for your web security class.</p>
<div class="panel">
<p><a href="?file=notes/welcome.txt">Welcome</a> &middot; <a href="?file=notes/http.txt">HTTP basics</a></p>
<pre>
<?php
// Intentionally vulnerable: the caller controls a local or remote include path.
include $file;
?>
</pre>
</div>
<p><a href="/labs/remote-file-include-explanation.php">Lab explanation and fix (spoilers)</a></p>
<?php end_page();
