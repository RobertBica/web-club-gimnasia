# Web Club Gimnasia

Web informativa del [**Club Gimnasia Sagunto**](https://www.gimnasiasagunto.es/index.html) con una zona privada para que las administradoras actualicen los contenidos. Proyecto Intermodular del CFGS Desarrollo de Aplicaciones Web (IES Camp de Morvedre, curso 2026-2027).

- **Equipo:** VicMac & Co (Alba Vera, Robert Bica y Adrián Hernández)
- **Entidad:** Club Gimnasia Sagunto (contacto: Adriana Acosta Escamilla)
- **Profesor:** Alexis Gil Calatayud
- **Tablero (Trello):** https://trello.com/b/HT7IQgXe/proyecto-intermodular
- **Entrega y defensa final:** última semana de febrero de 2027

## Tecnologías

| Capa | Tecnología | Versión |
| --- | --- | --- |
| Servidor (API REST) | Java con Spring Boot | [completar] |
| Cliente | React | [completar] |
| Base de datos | MySQL | [completar] |
| CI/CD | GitHub Actions | - |

> Las versiones se fijan en la sesión de transferencia técnica (T05) y las usamos los tres.

## Estructura del repositorio

```
/server     API REST en Spring Boot
/client     Aplicación React
/db         Script SQL de tablas y datos de ejemplo
/docs       Documentación técnica y diagramas
```

## Cómo ejecutarlo en local

1. Clonar el repositorio y cambiar a `develop`.
2. Base de datos: crear la base en MySQL y ejecutar el script de `/db`. [completar]
3. Servidor: [completar con el comando de arranque].
4. Cliente: [completar con el comando de arranque].

Las contraseñas y claves **nunca** se suben al repositorio: se guardan en un archivo de configuración local que está en `.gitignore`.

## Flujo de trabajo

| Rama | Uso |
| --- | --- |
| `main` | Versión estable y desplegable. Protegida: solo se actualiza con pull request. |
| `develop` | Integración del trabajo del equipo. |
| `feature/Txx-descripcion` | Una rama por tarea, creada desde `develop`. |
| `fix/Ixx-descripcion` | Corrección de una incidencia registrada en Issues. |

1. Elegir una tarjeta de Trello y crear la rama desde `develop` con su identificador.
2. Hacer commits que mencionen la tarea (por ejemplo, `T16: listado de disciplinas`).
3. Abrir un pull request hacia `develop`.
4. Lo revisa otra persona (Robert revisa a Adrián, Adrián a Alba y Alba a Robert). Nadie aprueba su propio pull request.
5. Se fusiona en `develop` cuando se cumple la Definition of Done.

## Incidencias

Cada fallo se registra como Issue con la plantilla «Incidencia», con su etiqueta de gravedad (`crítica`, `alta`, `media`, `baja`) y la etiqueta `club` si sale de una validación.

## Documentación

La documentación técnica (instalación, arquitectura y despliegue) se mantiene en este README y en `/docs`. La memoria y las actas están en Google Drive.
