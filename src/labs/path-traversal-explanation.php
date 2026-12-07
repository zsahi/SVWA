<?php
require __DIR__.'/../includes/app.php';
start_page('Path Traversal: Explanation and Fix','Path Traversal');
?>
<div class="panel">
<p>Version 2 appends <code>.txt</code>. Try <code>/labs/path-traversal-suffix.php?file=../path-traversal.php</code>, then append <code>%00</code> to the parameter. The simulated legacy filesystem behavior truncates the path at the decoded null byte, dropping the added extension and revealing the source. Modern PHP rejects null-byte paths; version 2 explicitly emulates this historical vulnerability for practice.</p>
<p>Open a student note and inspect the <code>file</code> query parameter. Change it to <code>../path-traversal.php</code> to read the PHP source outside the notes folder.</p>
<p>The server joins untrusted input to a directory path. Each <code>../</code> moves up one directory, allowing readable files outside that folder to be returned. PHP source is displayed as text, not executed.</p>
<p>Fix this by accepting a note ID and mapping it to a fixed, approved filename. Reject unknown IDs. If arbitrary paths are required, resolve the path and verify it stays inside the approved directory, including its directory separator. Limit filesystem permissions as well.</p>
</div>
<p><a href="/labs/path-traversal.php">Back to student notes</a></p>
<?php end_page();
