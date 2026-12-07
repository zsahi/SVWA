<?php
require __DIR__.'/../includes/app.php';
start_page('File Include: Explanation and Fix','Path Traversal');
?>
<div class="panel">
<p>The file query parameter is passed directly to PHP <code>include</code>. With <code>allow_url_fopen</code> and <code>allow_url_include</code> enabled, PHP fetches the response and executes any PHP code it contains on the including server.</p>
<p>The note links include local text files. Change the file parameter to http://127.0.0.1/labs/remote-announcement.txt to include a harmless fixture over HTTP from this container. <a href="/labs/remote-announcement.txt">View the raw fixture</a> to compare its PHP source with the rendered notes shown in the lab. To demonstrate another server, host this text file on a reachable HTTP server and use its URL as the file parameter. Serve the PHP source as text; a PHP endpoint normally executes its code before returning a response.</p>
<p>Fix this by mapping approved identifiers to fixed local templates, never including a user-controlled URL, and disabling <code>allow_url_include</code>. If remote text is needed, fetch it as data and escape it when displaying it.</p>
</div>
<p><a href="/labs/remote-file-include.php">Back to notes</a></p>
<?php end_page();
