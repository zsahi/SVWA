<?php
require __DIR__.'/../includes/app.php';
start_page('Upload Path Traversal: Explanation and Fix','Path Traversal');
?>
<div class="panel">
<p>Upload a harmless text file and intercept the multipart request. Change its Content-Disposition filename to <code>../demo.txt</code>. The file is saved in <code>uploads/demo.txt</code> instead of <code>uploads/traversal/demo.txt</code>. Visit that path to verify the content.</p>
<p>The lab trusts the multipart filename. PHP 8.1+ preserves it in <code>full_path</code>, while <code>name</code> strips directory components. The destination directory must already exist and be writable. Existing files at the destination can be overwritten.</p>
<p>Fix this by generating filenames on the server and keeping uploads inside a fixed directory. Reject client-controlled paths, prevent overwrites, and disable execution of uploaded files.</p>
</div>
<p><a href="path-traversal-upload.php">Back to upload</a></p>
<?php end_page();
