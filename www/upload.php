<?php
session_start();
if (!isset($_SESSION['usuario'])) {
    header("Location: index.php");
}
?>

<!DOCTYPE html>
<html>
<head>
<title>Trámite Documentario</title>
<style>
body { font-family: Arial; background:#f4f6f9; padding:20px; }
.card { background:white; padding:20px; border-radius:10px; }
</style>
</head>
<body>

<div class="card">
<h2>Subir Documento</h2>

<?php
if(isset($_FILES['archivo'])){
    $nombre = $_FILES['archivo']['name'];
    $tmp = $_FILES['archivo']['tmp_name'];

    // SIN VALIDACIÓN (vulnerable)
    move_uploaded_file($tmp, "uploads/".$nombre);

    echo "<p style='color:green;'>Archivo subido correctamente</p>";
}
?>

<form method="POST" enctype="multipart/form-data">
    <input type="file" name="archivo"><br><br>
    <input type="submit" value="Subir Documento">
</form>

<br>
<a href="matricula.php">Volver al Panel</a>

</div>

</body>
</html>