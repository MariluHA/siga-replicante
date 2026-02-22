<?php
session_start();
date_default_timezone_set('America/Lima');

if (!isset($_SESSION['usuario'])) {
    header("Location: index.php");
    exit();
}

// Tiempo máximo de sesión: 15 minutos (900 segundos)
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
<title>SUM - Matrícula</title>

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

/* Logo superior */
.sidebar .logo-header{
    width:160px;
    margin-bottom:30px;
    z-index:2;
    position:relative;
}

/* Escudo marca de agua */
.sidebar .watermark{
    position:absolute;
    top:50%;
    left:50%;
    transform:translate(-50%, -50%);
    width:200px;
    opacity:0.08;
    z-index:1;
}

/* Links */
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

table{
    width:100%;
    border-collapse:collapse;
}

th, td{
    padding:10px;
    border-bottom:1px solid #ccc;
}

th{
    background:#f0f4fa;
}

.btn-confirmar{
    margin-top:20px;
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

<!-- ICONOS BLANCOS (FontAwesome CDN) -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<script>
// Cronómetro regresivo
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

    <!-- Logo superior -->
    <img src="logo_sum_header.png" class="logo-header">

    <!-- Escudo centrado transparente -->
    <img src="escudo_unmsm.png" class="watermark">

    <a href="#"><i class="fas fa-home"></i>Inicio</a>
    <a href="#"><i class="fas fa-user"></i>Mi Información</a>
    <a href="#"><i class="fas fa-clipboard-list"></i>Matrícula</a>
    <a href="tramite_documentario.php"> <i class="fas fa-file-upload"></i>Trámite Documentario </a>
    <a href="#"><i class="fas fa-chart-bar"></i>Reportes</a>
    <a href="#"><i class="fas fa-book"></i>Plan de Estudios</a>

</div>

<div class="topbar">

    <div class="user-info">
        <div> <span id="contador"></span></div>
        <div><?php echo $_SESSION['usuario']; ?></div>
        <form method="POST" action="logout.php">
            <button class="logout-btn">Salir</button>
        </form>
    </div>

</div>

<div class="content">

    <div class="card">

        <div class="status-box">
            MATRÍCULA INTERNET HABILITADA
        </div>

        <h3>Cursos Disponibles</h3>

        <form method="POST" action="procesar_matricula.php">

            <table>
                <tr>
                    <th></th>
                    <th>Código</th>
                    <th>Curso</th>
                    <th>Créditos</th>
                </tr>

                <tr>
                    <td><input type="checkbox" name="curso[]" value="MAT101"></td>
                    <td>MAT101</td>
                    <td>Matemática I</td>
                    <td>4</td>
                </tr>

                <tr>
                    <td><input type="checkbox" name="curso[]" value="INF202"></td>
                    <td>INF202</td>
                    <td>Programación Web</td>
                    <td>3</td>
                </tr>

                <tr>
                    <td><input type="checkbox" name="curso[]" value="HIS110"></td>
                    <td>HIS110</td>
                    <td>Historia del Perú</td>
                    <td>2</td>
                </tr>
            </table>

            <button type="submit" class="btn-confirmar">
                Confirmar Matrícula
            </button>

        </form>

    </div>

</div>

</body>
</html>