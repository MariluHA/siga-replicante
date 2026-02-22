<?php session_start(); ?>

<!--
    ==========================================
    SIGA - UNMSM (Entorno de Pruebas)
    Framework: PHP 5.6
    DB_HOST=mysql-db
    DB_USER=root
    DB_PASS=root
    Internal IP: 172.20.0.10
    TODO: Migrar a producción con credenciales seguras
    ==========================================
-->


<!DOCTYPE html>
<html>
<head>
    <title>Intranet Alumno - SUM</title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family: Arial, Helvetica, sans-serif;
        }

        body{
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            background:url('unmsm.jpg') no-repeat center center/cover;
        }

        /* Capa oscura encima del fondo */
        body::before{
            content:"";
            position:absolute;
            width:100%;
            height:100%;
            background:rgba(0,0,0,0.35);
            backdrop-filter:blur(4px);
        }

        .login-card{
            position:relative;
            width:380px;
            padding:40px 30px;
            border-radius:20px;
            background:rgba(180, 220, 235, 0.75); /* CELESTE translúcido */
            backdrop-filter:blur(15px);
            box-shadow:0 8px 40px rgba(0,0,0,0.4);
            text-align:center;
        }

        .login-card h1{
            color:#FFD76A;
            margin-bottom:10px;
        }

        .login-card h3{
            margin-bottom:30px;
            color:#ffffff;
        }

        .input-group{
            text-align:left;
            margin-bottom:20px;
        }

        .input-group label{
            font-size:14px;
            color:#333;
            font-weight:bold;
        }

        .input-group input{
            width:100%;
            padding:12px;
            border:none;
            border-radius:12px;
            margin-top:6px;
            font-size:14px;
        }

        .login-btn{
            width:100%;
            padding:12px;
            border:none;
            border-radius:25px;
            background:#4a4e91;
            color:white;
            font-weight:bold;
            font-size:15px;
            cursor:pointer;
            transition:0.3s;
        }

        .login-btn:hover{
            background:#35386f;
        }
    </style>
</head>

<body>

<div class="login-card">
    <h1>Intranet Alumno</h1>
    <h3>Sistema Único de Matrícula</h3>

    <form method="POST" action="login.php">

        <div class="input-group">
            <label>Usuario</label>
            <input type="text" name="usuario" placeholder="Ingrese usuario">
        </div>

        <div class="input-group">
            <label>Contraseña</label>
            <input type="password" name="password" placeholder="********">
        </div>

        <button class="login-btn" type="submit">Iniciar Sesión</button>
    </form>
</div>

</body>
</html>