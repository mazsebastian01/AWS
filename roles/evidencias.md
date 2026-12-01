# Evidencias - Práctica de roles IAM para EC2

**Nombre:** Sebastián Maz

**Rol:** `ec2-lector-s3`  
**Bucket:** `reportes-sebastian-4821`

## 1. Archivos JSON

### confianza.json

Este archivo permite que EC2 pueda utilizar el rol.

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Service": "ec2.amazonaws.com"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
```

### permisos.json

Este archivo permite leer los archivos que están guardados en el bucket S3.

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::reportes-sebastian-4821/*"
    }
  ]
}
```

## 2. Evidencias

- **Paso 7:** Intenté crear el rol sin la política de confianza y AWS mostró un error.
- **Paso 9:** Consulté la información del rol y guardé su ARN.
- **Paso 13:** Consulté los permisos que tiene el rol.
- **Paso 16:** Revisé la información del rol y comprobé que tuviera su descripción y etiqueta.
- **Paso 19:** Revisé el perfil de instancia y confirmé que tenía el rol agregado.
- **Paso 20:** Intenté eliminar el rol, pero AWS no lo permitió porque todavía está conectado al perfil de instancia.

## 3. Preguntas de reflexión

**1. ¿Cuál es la diferencia entre una política de confianza y una de permisos?**

La de confianza dice quién puede usar el rol y la de permisos dice qué puede hacer.

**2. ¿Por qué es mejor usar roles IAM en EC2 y no guardar claves de acceso?**

Porque es más seguro y no necesito guardar mis claves directamente en la instancia.

**3. ¿Qué permite hacer el permiso `s3:GetObject`?**

Permite leer o descargar archivos del bucket S3, pero no subirlos ni eliminarlos.

**4. ¿Por qué no se pudo eliminar el rol?**

Porque todavía está agregado al perfil de instancia. Primero tendría que quitarlo de ahí.

**5. ¿Qué tendría que cambiar para permitir subir archivos al bucket?**

Tendría que agregar el permiso `s3:PutObject` a la política de permisos.

## 4. Conclusión

En esta actividad aprendí a crear un rol IAM para EC2, configurar sus permisos y conectarlo a un perfil de instancia. También comprobé cómo funciona el acceso a un bucket S3 y por qué AWS no permite eliminar un rol que todavía está en uso.
