# Parche 201 — Tabla de incentivos nueva rige desde el 16-11-2026

**Problema:** la tabla nueva (A-D, 80 a 130 %, tope 130 %) ya se usa, pero solo desde el 16 de noviembre de 2026; las quincenas anteriores deben seguir igual.

**Cambio:**
- `incentivos_tabla` gana `desde` (vigencia). Lo existente queda desde 2000-01-01; la tabla nueva entra con `desde = 2026-11-16` (204 filas).
- `fn_incentivos_quincena` (misma firma): cada día usa la tabla vigente a su fecha y topa en el último % de esa tabla. El bono modular no cambia.
- `fn_incentivos_tabla_listar` (misma firma): `items` = tabla más reciente; agrega `desde`, `anterior`, `vigencias`.
- `fn_incentivos_tabla_guardar`: edita solo la tabla más reciente.
- Front: Incentivos muestra «rige desde», COMPARAR TABLA compara anterior vs nueva desde la base, el Excel usa la tabla de cada fecha y el SUSTENTO aclara qué tabla rigió.

**Verificar:** quincenas hasta el 15-11 dan los mismos montos que antes; 16-30 nov usa la tabla nueva. Rollback: `sql/parche_201_rollback.sql`.
