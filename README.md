<div align="center">
  
# ⚽ FutbolWebApp

**Sistema de Gestión Deportiva — Web Mobile Application**

[![DataFlex](https://img.shields.io/badge/DataFlex-25.0-00599C?style=for-the-badge&logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCIgZmlsbD0id2hpdGUiPjxwYXRoIGQ9Ik0xMiAyQzYuNDggMiAyIDYuNDggMiAxMnM0LjQ4IDEwIDEwIDEwIDEwLTQuNDggMTAtMTBTMTcuNTIgMiAxMiAyeiIvPjwvc3ZnPg==)](https://www.dataaccess.com/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Gitflow](https://img.shields.io/badge/Workflow-Gitflow-F05032?style=for-the-badge&logo=git&logoColor=white)](https://github.com/FJBP-code/FutbolWebApp)
[![Release](https://img.shields.io/badge/Release-v0.5--sprint6-2EA043?style=for-the-badge)](https://github.com/FJBP-code/FutbolWebApp/releases/tag/v0.5-sprint6)

*Aplicación Web Mobile desarrollada en **DataFlex 25.0** conectada a **MySQL**, con navegación Drilldown y reglas de negocio centralizadas en DataDictionaries.*

[Explorar Estructura](#️-arquitectura-del-proyecto) • [Modelo de Datos](#️-modelo-de-datos-mysql) • [Reglas de Negocio (DD1)](#-reglas-de-negocio-y-datadictionaries-dd1) • [Vistas y UI](#️-vistas-y-funcionalidades) • [Instalación](#-instalación-y-configuración) • [Gitflow y Releases](#-flujo-de-trabajo-gitflow-y-releases)

</div>

---

## 📋 Descripción del Proyecto

**FutbolWebApp** es una aplicación web adaptativa (*responsive*) diseñada bajo la arquitectura **Web Mobile (Drilldown)** de **DataFlex 25.0**. Integra una base de datos relacional en **MySQL** —sustituyendo las tablas embebidas por defecto, incluidas las tablas de sistema y validación— y centraliza toda la lógica de integridad y reglas de negocio en la capa de **DataDictionaries (DDOs)**.

La interfaz, móvil/táctil, se construye a partir de listados maestros (**Select**), fichas de detalle/edición (**Zoom**), navegación contextual entre vistas relacionadas y un panel de acceso rápido (**Dashboard**).

### ✨ Características Principales

* **Navegación Drilldown Contextual (Mobile-First):** Flujo maestro-detalle entre `Select` y `Zoom` mediante `OnRowClick`, rutas registradas (`WebRegisterPath`) y paso de contexto entre vistas (Sprint 2): entradas por `[fila]` / `[detail]` con `NamedValues`, prompts de padre desde el Zoom hijo, lista embebida de equipos por liga y navegación *Undefined* Jugador ➔ Posición.
* **Integración ODBC con MySQL:** Mapeo completo de tablas de negocio y tablas del sistema (`CodeType`, `CodeMast`, `WebAppUser`, `WebAppSession`, `WebAppServerProps`).
* **Capa de Reglas de Negocio en DataDictionaries (DD1):** Validaciones de obligatoriedad e inmutabilidad, tablas de validación `CodeMast`, relaciones padre opcionales con `NULL` real en MySQL y mantenimiento transaccional de contadores con rollback automático (Sprint 4).
* **Gestión N:M Jugador–Posición (Sprint 5):** Tabla puente `jugadorposicion` con índice único `uqJugadorPosicion`, vista dedicada `SelectJugadorPosicion.wo` y asignación bidireccional mediante botones `->` / `<-` y **Drag & Drop** con `cWebDragDropHelper`.
* **Filtros acumulativos AND (Sprint 6):** Filtros por **Liga, Equipo y Nacionalidad** en los Select de jugadores y entrenadores mediante `cWebCombo` no data-aware, `OnConstrain` por DDO y `Rebuild_Constraints` con herencia padre ➔ hijo.
* **Subida de ficheros PDF (Sprint 6):** Vista `oSubirFiles` con `cWebFileUploadButton` y `cWebDragDropFileHelper` sobre dos `cWebGroup` (`blanco` y `negro`), validación estricta `.pdf` en servidor y `RegisterUploadFolder`.
* **Dashboard Interactivo:** Pantalla principal con tarjetas (*tiles*) de acceso directo a cada módulo.
* **Seguridad e Higiene del Repositorio:** Exclusión de credenciales (`Data/DFConnId.ini`) y artefactos de compilación (`.x64.dep`, `.x64.prn`, `.exe.manifest`) en `.gitignore`, además de limpieza de pistas de acceso en `Login.wo`.

---

## 🏗️ Arquitectura del Proyecto

La estructura del repositorio está organizada siguiendo las mejores prácticas de un entorno **DataFlex 25.0**, versionando únicamente los recursos necesarios para el despliegue y el desarrollo colaborativo:

```text
FutbolWebApp/
├── 📁 AppHtml/                         # Motor web (DfEngine), temas CSS (Df_Material) y recursos estáticos
├── 📁 AppSrc/                          # Código fuente de la aplicación y vistas Web (.wo)
│   ├── 📄 WebApp.src                   # Punto de entrada, configuración global y menú de navegación
│   ├── 📄 Dashboard.wo                 # Panel principal con los 5 tiles de acceso rápido
│   ├── 📄 Login.wo                     # Control de acceso y autenticación de usuarios
│   ├── 📄 LoginDialog.wo               # Diálogo de autenticación
│   ├── 📄 SessionManager.wo            # Gestión de sesiones web
│   ├── 📄 WebResourceManager.wo        # Gestión de recursos web
│   ├── 📄 SelectEntrenador.wo          # Listado maestro de entrenadores (filtros AND Liga/Equipo/Nacionalidad)
│   ├── 📄 ZoomEntrenador.wo            # Detalle/edición de entrenador (cWebCombo Nacionalidad + Despedir)
│   ├── 📄 Jugadores.wo                 # Listado maestro de jugadores (filtros AND Liga/Equipo/Nacionalidad)
│   ├── 📄 SubirFiles.wo                # Subida de PDF: cWebFileUploadButton + cWebDragDropFileHelper
│   ├── 📄 Jugador.wo                   # Detalle/edición de jugador (cWebCombo Nacionalidad + Editar Posiciones + lista embebida)
│   ├── 📄 SelectPosicion.wo            # Listado maestro de posiciones
│   ├── 📄 SelectJugadorPosicion.wo     # Asignación N:M jugador-posición (botones ->/<-, Drag & Drop)
│   ├── 📄 ZoomPosicion.wo              # Detalle/edición de posición
│   ├── 📄 SelectEquipo.wo              # Listado maestro de equipos
│   ├── 📄 ZoomEquipo.wo                # Detalle/edición de equipo
│   ├── 📄 SelectLiga.wo                # Listado maestro de ligas
│   └── 📄 ZoomLiga.wo                  # Detalle/edición de liga (lista embebida de equipos)
├── 📁 DDSrc/                           # DataDictionaries (.dd), definiciones (.fd) y DDClassList.xml
│   ├── 📄 centrenadorDataDictionary.dd       # FK padre opcional + NULL real (Despedir)
│   ├── 📄 cequipoDataDictionary.dd           # Contador liga.Equipos (Update/Backout)
│   ├── 📄 cjugadorDataDictionary.dd          # Validación de Nacionalidad
│   ├── 📄 cjugadorposicionDataDictionary.dd
│   ├── 📄 cligaDataDictionary.dd             # Equipos protegido con DD_DISPLAYONLY
│   ├── 📄 cposicionDataDictionary.dd
│   └── 📄 cNacionalidadValidationTable.pkg   # CodeValidationTable (Type = "PAIS")
├── 📁 Data/                            # Filelist.cfg, tablas del sistema y configuración ODBC (no versionada)
├── 📁 SQL/
│   └── 📄 sprint4_dd1.sql              # Script idempotente: CodeType/CodeMast, migración y contadores
├── 📁 blanco/                          # PDFs subidos (carpeta versionada con .gitkeep)
├── 📁 negro/                           # PDFs subidos por arrastre (carpeta versionada con .gitkeep)
├── 📄 .gitignore                       # Exclusión de credenciales, logs, *.pdf y artefactos de compilación
└── 📄 FutbolWebApp.sws                 # Archivo de configuración del Workspace
```

---

## 🗄️ Modelo de Datos (MySQL)

La base de datos `futbol` está alojada en **MySQL** y se comunica con el servidor mediante el controlador `ODBC_DRV` (identificador `DFCONNID=Futbol`).

| Nº | Tabla en BD | DataDictionary (`.dd`) | Campos Principales | Relaciones (`Server DDO`) |
| :---: | :--- | :--- | :--- | :--- |
| **1** | `entrenador` | `centrenadorDataDictionary` | `ID`, `Nombre`, `Apellido`, `Nacionalidad`, `EquipoID` | `EquipoID` ➔ `equipo.ID` *(NULL permitido)* |
| **2** | `equipo` | `cequipoDataDictionary` | `ID`, `Nombre`, `LigaID` | `LigaID` ➔ `liga.ID` |
| **3** | `jugador` | `cjugadorDataDictionary` | `ID`, `Nombre`, `Apellido`, `Nacionalidad`, `EquipoID` | `EquipoID` ➔ `equipo.ID` |
| **4** | `jugadorposicion` | `cjugadorposicionDataDictionary` | `ID`, `JugadorID`, `PosicionID` | Tabla intermedia N:M (`jugador` ↔ `posicion`), índice único `uqJugadorPosicion` en `(JugadorID, PosicionID)` |
| **5** | `liga` | `cligaDataDictionary` | `ID`, `Nombre`, `Pais`, `Equipos`, `EquiposMax` | *Tabla Maestra* |
| **6** | `posicion` | `cposicionDataDictionary` | `ID`, `Nombre` | *Tabla Maestra* |

> 💡 **Tablas del sistema:** `CodeType`, `CodeMast`, `WebAppUser`, `WebAppSession` y `WebAppServerProps` están migradas y vinculadas al mismo servidor MySQL. `CodeType`/`CodeMast` sostienen la validación de nacionalidades (`Type = 'PAIS'`).

---

## 🧠 Reglas de Negocio y DataDictionaries (DD1)

Toda la lógica crítica reside en los **DataDictionaries**, garantizando consistencia con independencia de la vista que dispare la operación:

### 1️⃣ Claves, obligatoriedad e inmutabilidad

* **`Key_Field_State`** activado sobre la clave primaria (`ID`) de las 6 tablas de negocio.
* **`DD_REQUIRED`** aplicado a los campos `NOT NULL` de negocio (excluyendo PKs autoincrementales y FKs que admiten `NULL`).
* **`DD_COMMIT`** en `Nombre`/`Apellido`, combinado con `WebSet pbReadOnly ... (not(NavigateData.bNewRecord))` en los Zoom: **editables durante el alta**, bloqueados una vez guardado el registro.

### 2️⃣ Validación de Nacionalidades (`CodeType` / `CodeMast`)

* `DDSrc/cNacionalidadValidationTable.pkg` define una **`CodeValidationTable`** con `Type_Value = "PAIS"` y `Allow_Blank_State = True` (la columna admite `NULL`).
* Enlazada mediante `Set Field_Value_Table Field <tabla>.Nacionalidad to oNacionalidadValidation`.
* Los controles **`cWebCombo`** de `Jugador.wo` y `ZoomEntrenador.wo` muestran el gentilicio legible (`Español`, `Belga`, `Mozambiqueño`…) y persisten el código corto (`ES`, `BE`, `MZ`…), sin alterar el esquema de `codemast`.

### 3️⃣ Despido de Entrenadores (`NULL` real en MySQL)

* `ParentNullAllowed` activado para `equipo` en `centrenadorDataDictionary.dd`.
* `Attach_Main_File` aplica **`Set_Attribute DF_FIELD_IS_NULL`** cuando `entrenador.EquipoID = 0`, enviando `NULL` real por ODBC en lugar de `0`.
* Botón **Despedir** en `ZoomEntrenador.wo` (visible solo en edición de registros existentes): limpia `oequipo_DD`, marca el campo con `Field_Changed_Value` a `0` y persiste mediante `Request_Save`.

### 4️⃣ Contador automático `liga.Equipos` y límite `liga.EquiposMax`

* **`Backout`** y **`Update`** en `cequipoDataDictionary.dd` ajustan `liga.Equipos` directamente sobre el *file buffer* del padre (alta, baja y cambio de liga).
* Si `liga.Equipos >= liga.EquiposMax`, se lanza **`Error DFERR_OPERATOR`**, provocando el **rollback completo de la transacción** (tanto en altas como en traspasos de liga).
* `liga.Equipos` está protegido con **`DD_DISPLAYONLY`** en `cligaDataDictionary.dd` para evitar ediciones manuales de un contador calculado.

---

## 🔀 Gestión de Posiciones — Relación N:M (Sprint 5)

La relación entre **jugador** y **posición** es N:M y se materializa en la tabla puente `jugadorposicion` (PK `ID` autoincremental e índice único **`uqJugadorPosicion`** sobre `(JugadorID, PosicionID)`), con claves foráneas a ambas tablas.

### En `Jugador.wo` (Zoom de jugador)

* DDOs `oposicion_DD` y **`ojugadorposicion_DD`** con `DDO_Server` al jugador y a la posición, y **`Set Constrain_File To jugador.File_Number`** para acotar la lista al jugador actual.
* Botón **"Editar Posiciones"** que navega (vía `WebRegisterPath ntNavigateForward`) a `oSelectJugadorPosicion`.
* **`cWebList` embebida (`oListPosiciones`)** con `pbDataAware = True` y columna `posicion.Nombre`.
* El botón y la lista se ocultan en altas nuevas (`bNewRecord = True`) y se refrescan automáticamente en **`OnNavigateBack`** mediante `Send RefreshListFromDD`.

### `SelectJugadorPosicion.wo` (vista dedicada)

* Accesible **solo desde un jugador concreto** vía `nfFromParent` — **sin entrada en el menú lateral**.
* **Dos ramas de DDO independientes** para que el `Relate` de una lista no desincronice la otra:
  * **Rama 1 (catálogo suelto):** `oPosicionesTotalesDD` (`cposicionDataDictionary`) sin `DDO_Server`.
  * **Rama 2 (árbol del jugador):** `oliga_DD` ➔ `oequipo_DD` ➔ `ojugador_DD` + `oposicion_DD` ➔ `ojugadorposicion_DD` (con `Constrain_File` al jugador).
* **Lista izquierda** (posiciones totales) y **lista derecha** (posiciones del jugador), con botones centrales **`->`** (añadir) y **`<-`** (quitar).
* Lógica reutilizable en `AnadirPosicionPorID` y `BorrarPosicionActual`: control de duplicados con `Request_Find` sobre el índice único 2, alta con `Field_Changed_Value` + `Request_Save` y baja con `Request_Delete`, refrescando siempre la lista derecha.
* **Drag & Drop bidireccional** con `cWebDragDropHelper`: ambas listas registradas como `C_WebDragListRow` / `C_WebDropListRow`. En `OnDrop` se extrae el RowId desde **`DragData.data.sRowId`** (nunca del buffer del DD), se ignora el arrastre dentro de la misma lista y se aplica la misma lógica de los botones.

---

## 🔎 Filtros y Subida de Ficheros (Sprint 6)

### Filtros acumulativos (AND) — `Jugadores.wo` y `SelectEntrenador.wo`

Ambas vistas de selección incorporan un panel con **tres `cWebCombo` no data-aware** (sin `Entry_Item`) y los botones **Filtrar** / **Quitar filtros**:

* **Liga** (`oFiltroLiga_Cmb`): valor `""` = *Todas*; claves `liga.ID` y texto `liga.Nombre`.
* **Equipo** (`oFiltroEquipo_Cmb`): valor `""` = *Todos*; claves `equipo.ID` y texto `equipo.Nombre`.
* **Nacionalidad** (`oFiltroNacionalidad_Cmb`): valor `""` = *Todas*; claves `codemast.Code` (`ES`, `BE`, `MZ`…) y texto `codemast.Description`, recorriendo `codemast` por su índice PRIMARY (`Type='PAIS'`).
* **`OnFill`** rellena clave/valor con `AddComboItem` (sin `Set paComboItems`: `Refill` ya reinicia el array) ➔ sin duplicados al navegar.
* **`OnConstrain`** en `oliga_DD` (`Constrain liga.ID eq sLiga`), `oequipo_DD` (`Constrain equipo.ID eq sEquipo`) y `ojugador_DD`/`oentrenador_DD` (`Constrain <tabla>.Nacionalidad eq sNac`), **solo si el filtro no está vacío**.
* **`Rebuild_Constraints`** sobre el DDO principal propaga los `OnConstrain` a los padres (herencia liga ➔ equipo ➔ jugador/entrenador), sumándolos con lógica **AND**; `RefreshListFromDD` refresca la lista al instante.
* Si un combo está en *Todas/Todos*, no se aplica restricción ➔ también aparecen registros con el campo vacío o `NULL`.

### Subida de ficheros PDF — `oSubirFiles` (`SubirFiles.wo`)

* **`cWebFileUploadButton`** (`oSubir_Btn`) dirigido a la carpeta **`blanco`**, con `psAccept` para PDF en cliente.
* **Dos `cWebGroup`** como zonas de arrastre: **`blanco`** y **`negro`**, registradas con `RegisterDropTarget ... C_WebDropOnControl`.
* **`cWebDragDropFileHelper`** compartido: `OnFileDrop` distingue la zona por `hoDropTarget` y guarda en la carpeta correspondiente.
* **Validación estricta en servidor**: `OnFileUpload` / `OnFileDrop` comprueban que el nombre termine en `.pdf` (insensible a mayúsculas); si no, devuelven `""` (cancelan) y muestran `ShowInfoBox`.
* **Seguridad**: `RegisterUploadFolder` registra ambas carpetas en `ghoWebResourceManager`; las rutas se calculan desde `psHome` del workspace (`phoWorkspace(ghoApplication)`), sin rutas absolutas hardcodeadas.
* **Feedback** con `OnFileFinished` / `OnUploadFinished` (nombre de archivo y carpeta destino). Los PDFs subidos se ignoran en Git (`*.pdf`); las carpetas se versionan vacías con `.gitkeep`.

---

## 🖥️ Vistas y Funcionalidades

### 1. Vistas Select y Zoom (CRUD)

Los pares **Select** (consulta y búsqueda) y **Zoom** (alta, baja y modificación) cubren las 5 entidades de negocio:

| Módulo | Vista Select (Listado) | Columnas Visibles | Vista Zoom (Detalle) | Jerarquía DDO Cargada |
| :--- | :--- | :--- | :--- | :--- |
| **Entrenadores** | `SelectEntrenador.wo` | `Nombre`, `Apellido` | `ZoomEntrenador.wo` | `liga` ➔ `equipo` ➔ `entrenador` |
| **Jugadores** | `Jugadores.wo` | `Nombre`, `Apellido` | `Jugador.wo` | `liga` ➔ `equipo` ➔ `jugador` |
| **Posiciones** | `SelectPosicion.wo` | `Nombre` | `ZoomPosicion.wo` | `posicion` |
| **Equipos** | `SelectEquipo.wo` | `Nombre`, `liga.Nombre` | `ZoomEquipo.wo` | `liga` ➔ `equipo` |
| **Ligas** | `SelectLiga.wo` | `Nombre` | `ZoomLiga.wo` | `liga` |

* **Navegación fluida:** Clic en fila (`pbServerOnRowClick = True`) y botón de detalle con contextos `[fila]` / `[detail]` vía `NamedValues`.
* **Navegación contextual (Sprint 2):** Prompt de padre desde `ZoomEquipo`/`Jugador`/`ZoomEntrenador` (`OnPrompt`), navegación inicial *Undefined* Jugador ➔ Posición (evolucionada en el Sprint 5 a la vista `SelectJugadorPosicion.wo`) y lista embebida de equipos en `ZoomLiga.wo` (`Constrain_File`).

### 2. Dashboard (`Dashboard.wo`)

Diseño limpio con el tema **`Df_Material`**, cuadrícula responsiva de 2 columnas, panel de bienvenida de sesión (`oWelcomeTile`) y **5 tarjetas interactivas (`cWebHtmlBox`)**:

* 🎽 **Entrenadores** (`oTileEntrenadores`) ➔ Abre `oSelectEntrenador`
* 🏃 **Jugadores** (`oTileJugadores`) ➔ Abre `oSelectJugadores`
* 📍 **Posiciones** (`oTilePosiciones`) ➔ Abre `oSelectPosicion`
* 🛡️ **Equipos** (`oTileEquipos`) ➔ Abre `oSelectEquipo`
* 🏆 **Ligas** (`oTileLigas`) ➔ Abre `oSelectLiga`

---

## 🚀 Instalación y Configuración

### Prerrequisitos

* **DataFlex Studio 25.0** (64-bit) instalado y configurado con IIS.
* Servidor **MySQL 8.0+** activo.
* Conector **MySQL ODBC Driver** configurado con un DSN llamado `Futbol`.

### Paso a paso

1. **Clonar el repositorio:**
   ```powershell
   git clone https://github.com/FJBP-code/FutbolWebApp.git
   cd FutbolWebApp
   ```

2. **Preparar la base de datos:**
   * Crea el esquema `futbol` y sus tablas en MySQL.
   * Ejecuta el script de migración y datos maestros incluido en el repositorio (seguro para re-ejecutar):
   ```bash
   mysql -u <usuario> -p futbol < SQL/sprint4_dd1.sql
   ```
   El script puebla `codetype`/`codemast` (`Type = 'PAIS'`, 19 nacionalidades), migra `jugador.Nacionalidad` y `entrenador.Nacionalidad` de gentilicio a código corto y sincroniza `liga.Equipos` con el conteo real de filas en `equipo`.

3. **Configurar credenciales (`Data/DFConnId.ini`):**
   > 🔒 Por seguridad, `Data/DFConnId.ini` está excluido en `.gitignore`. Créalo manualmente o desde el asistente de conexión de DataFlex Studio:
   ```ini
   [connection1]
   id=Futbol
   driver=ODBC_DRV
   connection=DSN=Futbol
   UID=<tu_usuario_mysql>
   DFPWD250=<tu_contraseña_cifrada_por_dataflex>
   ```

4. **Compilar y ejecutar:**
   * Abre `FutbolWebApp.sws` en **DataFlex Studio 25.0**.
   * Pulsa **F5** (Compile & Run) y accede a `http://localhost/FutbolMobWebApp/Index.html`.

---

## 🔀 Flujo de Trabajo (Gitflow) y Releases

El desarrollo sigue **Gitflow**: `main` reservada para entregas validadas y etiquetadas, `develop` como rama de integración y ramas `feature/*` fusionadas con `--no-ff`.

```text
main     ●───────────────────────────●───────────────────────────────●───────────────●───────────────●
         │                           │ (v0.2-sprint2)                │ (v0.3-sprint4)│ (v0.4-sprint5)│ (v0.5-sprint6)
develop  ●──●──●──●──●──●──●─────────●──●──●──●──●──●────────────────●───────────────●───────────────●
             \____ feature/* ____/       \__ sprint2 __/ \__ sprint4 __/  \__ sprint5 _/  \__ sprint6 _/
```

### Estructura de ramas utilizadas

* **`main`**: Rama principal de producción con el producto final validado y etiquetado.
* **`develop`**: Rama troncal de integración donde convergen todas las características probadas.
* **Ramas `feature/`** (creadas desde `develop`, fusionadas con `--no-ff`):

  | Sprint | Ramas `feature/` |
  | :--- | :--- |
  | **Sprint 1** | `vista-entrenador`, `vistaJugadores`, `vistaPosicion`, `vistaEquipo`, `vistaLiga`, `dashboard-tiles`, `login-sin-hint` |
  | **Sprint 2** | `sprint2-select-rowclick`, `sprint2-from-child-prompts`, `sprint2-zoomliga-btn-equipos`, `sprint2-zoomliga-lista-equipos`, `sprint2-undefined-jugador-posicion`, `sprint2-dynamic-captions`, `sprint2-namedvalues-origen` |
  | **Sprint 5** | `sprint5-jugador-posicion` |
  | **Sprint 6** | `sprint6-filtros-ficheros` |

### 🏷️ Versiones Liberadas (Releases)

| Tag | Alcance | Resumen |
| :--- | :--- | :--- |
| `v0.2-sprint2` | Sprints 1–2 | Migración MySQL/ODBC, vistas Select/Zoom, Dashboard, Login y navegación Drilldown contextual. |
| `v0.3-sprint4` | Sprint 4 (DD1) | Validaciones DD (`Key_Field_State`, `DD_REQUIRED`, `DD_COMMIT`), `CodeMast` + `cWebCombo`, botón Despedir (`NULL` real) y contador `liga.Equipos` con `Backout`/`Update` + script SQL. |
| `v0.4-sprint5` | Sprint 5 | Relación N:M Jugador–Posición: tabla puente con `uqJugadorPosicion`, botón "Editar Posiciones" y lista embebida en `Jugador.wo`, vista `SelectJugadorPosicion.wo` con dos ramas de DDO, botones `->`/`<-` y Drag & Drop bidireccional con `cWebDragDropHelper`. |
| `v0.5-sprint6` | Sprint 6 (Final) | Filtros acumulativos AND por Liga/Equipo/Nacionalidad en los Select de jugadores y entrenadores (`OnConstrain`/`Rebuild_Constraints` + `cWebCombo` manual) y vista `oSubirFiles` con `cWebFileUploadButton` y `cWebDragDropFileHelper` sobre dos `cWebGroup` hacia `blanco` y `negro`, con validación estricta `.pdf`. |

---

## 🛠️ Tecnologías y Herramientas

* **Framework:** DataFlex 25.0 (Web Mobile / Drilldown Architecture)
* **Base de Datos:** MySQL 8.0 + ODBC Driver (`ODBC_DRV`)
* **Frontend:** HTML5, CSS3 (tema `Df_Material`), JavaScript (`DfEngine`)
* **Control de Versiones:** Git & GitHub (CLI / Sourcetree)

---

<div align="center">

Desarrollado por **[FJBP-code](https://github.com/FJBP-code)**  
Repositorio oficial: [github.com/FJBP-code/FutbolWebApp](https://github.com/FJBP-code/FutbolWebApp)

</div>
