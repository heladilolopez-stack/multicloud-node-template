const http = require('http');

const server = http.createServer((req, res) => {

    res.writeHead(200, {
        'Content-Type': 'text/html; charset=utf-8'
    });

    res.end(`
<!DOCTYPE html>
<html lang="es">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Práctica Packer - UNIR</title>

<style>

body{
    margin:0;
    font-family:Arial, Helvetica, sans-serif;
    background:#0f172a;
    color:white;
}

.container{
    max-width:1200px;
    margin:auto;
    padding:40px;
}

.header{
    text-align:center;
}

.logo{
    width:250px;
    background:white;
    padding:15px;
    border-radius:10px;
}

.hero{
    text-align:center;
    margin-top:30px;
}

.hero h1{
    font-size:3rem;
}

.hero p{
    color:#cbd5e1;
    font-size:1.2rem;
}

.card{
    background:#1e293b;
    padding:25px;
    border-radius:15px;
    margin-top:25px;
}

.tech{
    display:flex;
    flex-wrap:wrap;
    justify-content:center;
    gap:10px;
}

.badge{
    background:#2563eb;
    padding:10px 20px;
    border-radius:30px;
}

.dino{
    width:450px;
    max-width:100%;
    border-radius:15px;
    margin-top:20px;
}

.footer{
    margin-top:30px;
    text-align:center;
    color:#94a3b8;
}

</style>

</head>

<body>

<div class="container">

<div class="header">

<img
class="logo"
src="https://files.thehandbook.com/uploads/2021/03/aauvwngzzym6oufsd9vu0kw51iw4xp2u-92etf3enrdnhws800-c-k-c0x00ffffff-no-rj.jpg"
alt="UNIR">

</div>

<div class="hero">

<h1>Automatización de Infraestructura con Packer</h1>

<p>
Máquina virtual creada automáticamente mediante
Infraestructura como Código (IaC)
</p>

</div>

<div class="card">

<h2>Proyecto UNIR</h2>

<p>
Esta máquina virtual ha sido creada automáticamente utilizando
Packer sobre AWS.
</p>

<p>
La imagen contiene una aplicación Node.js ejecutándose como servicio
y publicada mediante Nginx.
</p>

</div>

<div class="card">

<h2>Tecnologías utilizadas</h2>

<div class="tech">

<div class="badge">Ubuntu 20.04</div>
<div class="badge">Packer</div>
<div class="badge">AWS</div>
<div class="badge">Node.js</div>
<div class="badge">Nginx</div>
<div class="badge">Systemd</div>

</div>

</div>

<div class="card" style="text-align:center;">

<h2>Mascota del Proyecto</h2>

<img
class="dino"
src="https://png.pngtree.com/png-clipart/20190905/original/pngtree-walking-green-cartoon-dinosaur-png-image_4540236.jpg"
alt="Dinosaurio">

</div>

<div class="card">

<h2>Alumno</h2>

<p><strong>Nombre:</strong> Heladilo Lopez </p>

<p><strong>Universidad:</strong> UNIR</p>

<p>
<strong>Actividad:</strong>
Despliegue de Node.js y Nginx mediante una imagen generada por Packer
</p>

<p>
<strong>Estado:</strong>
✅ Funcionando correctamente
</p>

</div>

<div class="footer">

Plantilla creada automáticamente mediante Packer

</div>

</div>

</body>

</html>
    `);

});

server.listen(3000, () => {
    console.log('Servidor iniciado en puerto 3000');
});
