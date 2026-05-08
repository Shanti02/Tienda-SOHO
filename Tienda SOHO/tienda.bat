@echo off

echo ============================================
echo PROYECTO TIENDA SOHO - MONOLITICA A DISTRIBUIDA
echo ============================================

REM ===============================
REM 1. INICIAR DOCKER DESKTOP
REM ===============================
echo Iniciando Docker Desktop...
start "" "C:\Program Files\Docker\Docker\Docker Desktop.exe"

echo Esperando a que Docker este listo...
:waitloop
docker info >nul 2>&1
if errorlevel 1 (
    timeout /t 5 >nul
    goto waitloop
)

echo Docker listo 

REM ===============================
REM 2. ELIMINAR CONTENEDORES VIEJOS
REM ===============================
echo Eliminando contenedores anteriores...

docker rm -f mysql-tienda >nul 2>&1
docker rm -f mongo_ventas >nul 2>&1
docker rm -f mongo_articulos >nul 2>&1
docker rm -f mongo_compras >nul 2>&1

REM ===============================
REM 3. LEVANTAR MYSQL (MONOLITICO)
REM ===============================
echo Levantando MySQL...

docker run --name mysql-tienda ^
-e MYSQL_ROOT_PASSWORD=root ^
-e MYSQL_DATABASE=TiendaMonolitica ^
-p 3306:3306 ^
-d mysql:latest

echo Esperando MySQL...
timeout /t 20 >nul

REM ===============================
REM 4. CREAR E INSERTAR DATOS
REM ===============================
echo Creando tablas...
docker exec -i mysql-tienda mysql -uroot -proot TiendaMonolitica < crear_tienda.sql

echo Insertando datos...
docker exec -i mysql-tienda mysql -uroot -proot TiendaMonolitica < insertar_datos.sql

REM ===============================
REM 5. LEVANTAR MONGO DISTRIBUIDO
REM ===============================
echo Levantando MongoDB distribuido...

docker run -d --name mongo_ventas -p 27017:27017 mongo
docker run -d --name mongo_articulos -p 27018:27017 mongo
docker run -d --name mongo_compras -p 27019:27017 mongo

timeout /t 15 >nul

REM ===============================
REM 6. EJECUTAR MIGRACION
REM ===============================
echo Construyendo contenedor de migracion...

docker build -t migracion-tienda .

echo Ejecutando migracion...

docker run --rm --network host migracion-tienda

REM ===============================
REM 7. FINALIZACION
REM ===============================
echo ============================================
echo    PROCESO COMPLETADO EXITOSAMENTE 
echo ============================================

pause