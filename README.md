# Multi-Cloud Infrastructure Image Builder with Packer

Proyecto de automatización de infraestructura **multinube** utilizando **HashiCorp Packer** para construir imágenes de máquinas virtuales reproducibles y consistentes en diferentes proveedores cloud.

Actualmente soporta:

- Amazon Web Services (AWS)
- Microsoft Azure

El objetivo del proyecto es crear imágenes base listas para producción con una configuración estandarizada que incluye:

- Actualización del sistema operativo
- Instalación de Node.js
- Configuración de Nginx
- Despliegue de una aplicación Node.js
- Configuración del servicio mediante systemd

---

## Arquitectura del proyecto

```
.
├── app
│   └── app.js
├── azure.auto.pkrvars.example.hcl
├── azure.auto.pkrvars.hcl
├── build.log
├── deploy-aws.sh
├── deploy-azure.sh
├── main.pkr.hcl
├── scripts
│   ├── app.sh
│   ├── base.sh
│   ├── nginx.sh
│   ├── node.sh
│   └── systemd.sh
└── variables.pkr.hcl
```

---

# Características principales

## Enfoque Multi-Cloud

El proyecto está diseñado bajo un enfoque **cloud agnostic**, permitiendo generar imágenes de infraestructura utilizando el mismo flujo de automatización para diferentes proveedores.

Actualmente incluye:

| Proveedor | Resultado |
|---|---|
| AWS | Creación de Amazon Machine Images (AMI) |
| Azure | Creación de imágenes administradas |

La lógica de configuración del servidor está separada de la capa del proveedor cloud, permitiendo reutilizar los mismos scripts de aprovisionamiento.

---

# Tecnologías utilizadas

- HashiCorp Packer
- Amazon Web Services (AWS)
- Microsoft Azure
- Linux
- Bash scripting
- Nginx
- Node.js
- systemd

---

# Estructura de configuración

## Packer

Archivo principal:

```
main.pkr.hcl
```

Contiene la definición de los builders y el flujo de creación de imágenes.

Variables:

```
variables.pkr.hcl
```

Centraliza los parámetros utilizados durante la construcción.

---

# Scripts de aprovisionamiento

Los scripts ubicados en `scripts/` se ejecutan durante el proceso de creación de la imagen:

| Archivo | Función |
|---|---|
| base.sh | Configuración inicial del sistema operativo y actualización de paquetes |
| node.sh | Instalación y configuración de Node.js |
| nginx.sh | Instalación y configuración del servidor web Nginx |
| app.sh | Instalación y despliegue de la aplicación |
| systemd.sh | Configuración del servicio para ejecución automática |

---

# Requisitos

## Packer

Instalar HashiCorp Packer y verificar:

```bash
packer version
```

## AWS

Instalar AWS CLI:

```bash
aws --version
```

Configurar credenciales:

```bash
aws configure
```

## Azure

Instalar Azure CLI:

```bash
az --version
```

Autenticación:

```bash
az login
```

---

# Configuración de Azure

Crear el archivo de variables a partir del ejemplo:

```bash
cp azure.auto.pkrvars.example.hcl azure.auto.pkrvars.hcl
```

Configurar los valores necesarios:

```hcl
subscription_id = "SUBSCRIPTION_ID"
tenant_id       = "TENANT_ID"
client_id       = "CLIENT_ID"
client_secret   = "CLIENT_SECRET"
```

No subir este archivo al repositorio si contiene credenciales reales.

---

# Construcción de imágenes

Inicializar Packer:

```bash
packer init .
```

Validar configuración:

```bash
packer validate .
```

---

# Despliegue en AWS

Ejecutar:

```bash
./deploy-aws.sh
```

Este proceso:

1. Ejecuta validaciones necesarias.
2. Construye la imagen mediante Packer.
3. Ejecuta los scripts de aprovisionamiento.
4. Genera una AMI lista para desplegar.

---

# Despliegue en Azure

Ejecutar:

```bash
./deploy-azure.sh
```

Este proceso:

1. Utiliza las variables configuradas para Azure.
2. Construye la imagen administrada.
3. Instala y configura los componentes del servidor.
4. Genera una imagen reutilizable.

---

# Aplicación

La aplicación de ejemplo se encuentra en:

```
app/app.js
```

Es desplegada automáticamente durante la creación de la imagen y configurada como un servicio Linux mediante systemd.

---

# Logs

Los procesos de construcción generan información en:

```
build.log
```

Para revisar la ejecución:

```bash
cat build.log
```

# Flujo de trabajo

Clonar el repositorio:

```bash
git clone <repository-url>
```

Inicializar Packer:

```bash
packer init .
```

Validar:

```bash
packer validate .
```

Construir imagen en AWS:

```bash
./deploy-aws.sh
```

Construir imagen en Azure:

```bash
./deploy-azure.sh
```
---

# Autor

Nombre del autor
***Heladilo Lopez***
