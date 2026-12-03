# Evidencias -- Actividad EC2

## Preguntas de reflexión

**1. ¿Por qué EC2 mostró un rol y no un usuario? ¿De dónde salieron las
credenciales?**

Porque la instancia tenía asignado el rol `ec2-lector-s3`. AWS le
entregó las credenciales temporales automáticamente mediante el perfil
de instancia.

**2. ¿Por qué el puerto 80 estaba abierto a Internet, pero el puerto 22
no?**

El puerto 80 permite que cualquier persona pueda entrar a la página web.
El puerto 22 se dejó permitido solamente desde mi IP para que no
cualquiera pudiera conectarse por SSH.

**3. ¿Dónde se configuraron los permisos para leer el archivo, pero no
listar el bucket?**

Se configuraron en la política `leer-reportes`, asociada al rol
`ec2-lector-s3`. La política permitía leer el archivo, pero no tenía
permiso para listar el contenido del bucket.

**4. ¿Por qué cambió la IP pública después de detener e iniciar la
instancia? ¿Qué impacto tendría en una página real?**

La IP pública cambia porque AWS puede asignar una dirección diferente
cuando se inicia de nuevo una instancia. En una página real esto podría
hacer que el sitio deje de estar disponible desde su dirección anterior.
Para evitarlo se puede usar una IP elástica o un dominio configurado
correctamente.

**5. ¿Cuáles son las responsabilidades del usuario y cuáles son las de
AWS en IaaS?**

AWS se encarga de la infraestructura física, los centros de datos y el
hardware. Yo me encargo de configurar el servidor, el sistema operativo,
las aplicaciones, los permisos y la seguridad de lo que instalo.

**6. ¿Qué necesitaría para alojar el mismo servidor físicamente en una
oficina?**

Necesitaría un computador o servidor físico, conexión a Internet,
energía eléctrica, sistema de refrigeración, un sistema operativo,
instalar Apache y configurar la red y la seguridad.
