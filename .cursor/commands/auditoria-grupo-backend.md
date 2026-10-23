# auditoria-grupo-backend — eco-bogota (orquestador)

Auditoría del backend NestJS: REST, base de datos y rendimiento.

## Scope

Solo `api` (default: `api`). Si el usuario pide otro scope, avisar que este grupo es exclusivo de API.

## Secuencia

1. `/auditoria-api`
2. `/auditoria-base-datos`
3. `/auditoria-rendimiento` (scope api)

## Delegación

Todos en `api/.cursor/commands/`.

## Pasos

1. Ejecutar los tres checklists en orden.
2. Consolidar: endpoints, Prisma, N+1, índices, paginación.
3. Marcar gap de Swagger si no está configurado.

## No hacer

Commits, push, cambios de código sin pedirlo.
