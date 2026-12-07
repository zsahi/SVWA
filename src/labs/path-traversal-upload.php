<?php
require __DIR__.'/../includes/app.php';
$notice='';
$base=__DIR__.'/../uploads/traversal/';
if ($_SERVER['REQUEST_METHOD']==='POST') {
    $file=$_FILES['file'] ?? null;
    if (!$file || !is_scalar($file['error']) || $file['error']!==UPLOAD_ERR_OK) {
        $notice='Upload failed.';
    } else {
        // PHP sanitizes name; full_path preserves the supplied multipart filename.
        $name=$file['full_path'] ?? $file['name'];
        if (!is_dir($base)) @mkdir($base,0775,true);
        // Intentionally vulnerable: no basename or directory containment check.
        if (@move_uploaded_file($file['tmp_name'],$base.$name)) {
            $notice='File saved to uploads/traversal/'.$name;
        } else {
            $notice='Could not save the file. The destination directory must exist and be writable.';
        }
    }
}
start_page('File upload','Path Traversal');
?>
<form class="panel" method="post" enctype="multipart/form-data">
<label for="file">Choose a file</label>
<input type="file" id="file" name="file" required>
<button>Upload file</button>
</form>
<?php if ($notice): ?><div class="panel"><?=h($notice)?></div><?php endif ?>
<p><a href="path-traversal-upload-explanation.php">Lab explanation and fix (spoilers)</a></p>
<?php end_page();
