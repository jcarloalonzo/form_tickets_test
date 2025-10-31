# Tickets App

App de tickets hecha en Flutter como prueba técnica.

## Funcionalidades

- Ver lista de tickets.
- Agregar nuevo ticket mediante formulario y poder visualizar el ticket creado.

## Stack

- Flutter 3.35.5 ( FVM )
- Cubit para estados (flutter_bloc)
- GetIt para inyección de dependencias
- GoRouter para navegación
- Freezed para generar modelos inmutables
- HTTP para las peticiones

## Instalación

```bash
# Verificar la versión de flutter
fvm use 3.35.5
```

### Instalar las dependencias

```bash
fvm flutter pub get
```

### Generar código de Freezed

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Notas

La arquitectura está separada en:

- **Domain**: lógica de negocio y entidades
- **Data**: repositorios, modelos y datasources
- **Presentation**: UI, páginas y manejo de estado con Cubit

- ** Core ** : Configuración necesaria para levantar el proyecto , temas, design tokens, etc.

## Mejoras al proyecto

- Manejo de Exceptions (Capa de datos) y Failures (Capa UI, Dominio)
- Paginador
- Testing

## Screenshots

<p align="center">
  <img src="assets/screenshots/home.png" width="230" alt="Home"/>
  <img src="assets/screenshots/list_tickets.png" width="230" alt="Lista de tickets"/>
  <img src="assets/screenshots/form.png" width="230" alt="Formulario"/>
</p>

<p align="center">
  <img src="assets/screenshots/form_data.png" width="230" alt="Formulario con datos"/>
  <img src="assets/screenshots/ticket_created.png" width="230" alt="Ticket creado"/>
</p>
