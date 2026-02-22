<?php
session_start();
date_default_timezone_set('America/Lima');

if (!isset($_SESSION['usuario'])) {
    header("Location: index.php");
    exit();
}

// Control de sesión 15 minutos
if (!isset($_SESSION['inicio'])) {
    $_SESSION['inicio'] = time();
}

$tiempo_transcurrido = time() - $_SESSION['inicio'];
$tiempo_restante = 900 - $tiempo_transcurrido;

if ($tiempo_restante <= 0) {
    session_destroy();
    header("Location: index.php");
    exit();
}
?>

<!DOCTYPE html>
<html>
<head>
<title>SUM - Trámite Documentario</title>

<style>
body{
    margin:0;
    font-family: Arial, Helvetica, sans-serif;
    background:#e6edf7;
}

/* SIDEBAR */
.sidebar{
    position:fixed;
    width:250px;
    height:100%;
    background:#2f4668;
    color:white;
    padding-top:20px;
    text-align:center;
    overflow:hidden;
}

.sidebar .logo-header{
    width:160px;
    margin-bottom:30px;
    z-index:2;
    position:relative;
}

.sidebar .watermark{
    position:absolute;
    top:50%;
    left:50%;
    transform:translate(-50%, -50%);
    width:200px;
    opacity:0.08;
    z-index:1;
}

.sidebar a{
    display:flex;
    align-items:center;
    padding:14px 25px;
    text-decoration:none;
    color:white;
    font-size:14px;
    position:relative;
    z-index:2;
}

.sidebar a i{
    margin-right:10px;
}

.sidebar a:hover{
    background:#1f324d;
}

/* TOPBAR */
.topbar{
    margin-left:250px;
    height:60px;
    background:#5f7897;
    display:flex;
    justify-content:flex-end;
    align-items:center;
    padding:0 20px;
    color:white;
    font-size:14px;
}

.topbar .user-info{
    display:flex;
    align-items:center;
    gap:20px;
}

.logout-btn{
    background:transparent;
    border:1px solid white;
    color:white;
    padding:6px 12px;
    border-radius:15px;
    cursor:pointer;
}

.logout-btn:hover{
    background:white;
    color:#5f7897;
}

/* CONTENT */
.content{
    margin-left:250px;
    padding:30px;
}

.card{
    background:white;
    padding:25px;
    border-radius:15px;
    box-shadow:0 5px 20px rgba(0,0,0,0.1);
}

.status-box{
    background:#d4edda;
    color:#155724;
    padding:15px;
    border-radius:10px;
    font-weight:bold;
    text-align:center;
    margin-bottom:20px;
}

.input-group{
    margin-bottom:20px;
}

.input-group label{
    font-weight:bold;
}

.input-group input{
    width:100%;
    padding:12px;
    border-radius:10px;
    border:1px solid #ccc;
    margin-top:6px;
}

.btn-confirmar{
    background:#003366;
    color:white;
    padding:12px 25px;
    border:none;
    border-radius:25px;
    cursor:pointer;
    font-weight:bold;
}

.btn-confirmar:hover{
    background:#001f4d;
}
</style>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<script>
let tiempo = <?php echo $tiempo_restante; ?>;

function iniciarContador(){
    let contador = document.getElementById("contador");

    let intervalo = setInterval(function(){

        let minutos = Math.floor(tiempo / 60);
        let segundos = tiempo % 60;

        segundos = segundos < 10 ? "0" + segundos : segundos;

        contador.innerHTML = minutos + ":" + segundos;

        tiempo--;

        if(tiempo < 0){
            clearInterval(intervalo);
            alert("Sesión expirada");
            window.location.href = "logout.php";
        }

    },1000);
}

window.onload = iniciarContador;
</script>

</head>

<body>

<div class="sidebar">

    <img src="logo_sum_header.png" class="logo-header">
    <img src="escudo_unmsm.png" class="watermark">

    <a href="#"><i class="fas fa-home"></i>Inicio</a>
    <a href="#"><i class="fas fa-user"></i>Mi Información</a>
    <a href="matricula.php"><i class="fas fa-clipboard-list"></i>Matrícula</a>
    <a href="tramite_documentario.php"><i class="fas fa-file-upload"></i>Trámite Documentario</a>
    <a href="#"><i class="fas fa-chart-bar"></i>Reportes</a>
    <a href="#"><i class="fas fa-book"></i>Plan de Estudios</a>

</div>

<div class="topbar">

    <div class="user-info">
        <div><span id="contador"></span></div>
        <div><?php echo $_SESSION['usuario']; ?></div>
        <form method="POST" action="logout.php">
            <button class="logout-btn">Salir</button>
        </form>
    </div>

</div>

<div class="content">

    <div class="card">

        <div class="status-box">
            TRÁMITE DOCUMENTARIO
        </div>

        <h3>Subir Documento</h3>

        <?php
        if(isset($_FILES['archivo'])){
            $nombre = $_FILES['archivo']['name'];
            $tmp = $_FILES['archivo']['tmp_name'];

            move_uploaded_file($tmp, "uploads/".$nombre);

            echo "<p style='color:green; font-weight:bold;'>Archivo subido correctamente</p>";
        }
        ?>

        <form method="POST" enctype="multipart/form-data">

            <div class="input-group">
                <label>Seleccionar Archivo</label>
                <input type="file" name="archivo" required>
            </div>

            <button type="submit" class="btn-confirmar">
                Subir Documento
            </button>

        </form>

    </div>

</div>

</body>
</html>