<?php
session_start();

$conexion = new mysqli("mysql-db", "root", "root", "unmsm_db");

if ($conexion->connect_error) {
    die("Error de conexión: " . $conexion->connect_error);
}

$email = isset($_POST['usuario']) ? trim($_POST['usuario']) : '';
$password = isset($_POST['password']) ? $_POST['password'] : '';


$query = "SELECT * FROM usuarios WHERE email = '$email' AND password_actual = '$password'";
$resultado = $conexion->query($query);

if ($resultado->num_rows > 0) {

    $usuario = $resultado->fetch_assoc();

    $_SESSION['usuario'] = $usuario['email'];
    $_SESSION['rol'] = $usuario['rol'];

    header("Location: matricula.php");
    exit();

} else {
    echo "<script>alert('Credenciales incorrectas'); window.location='index.php';</script>";
}
?>