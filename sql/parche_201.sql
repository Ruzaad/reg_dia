-- PARCHE 201 — Tabla de incentivos nueva (80 a 130 %) rige desde el 16-11-2026
-- 1) incentivos_tabla gana `desde` (vigencia): lo existente queda desde 2000-01-01 (tabla anterior, tope 100 %);
--    la tabla nueva entra con desde = 2026-11-16 (204 filas: A-D, 80 a 130 %).
-- 2) fn_incentivos_quincena (misma firma): cada día usa la tabla vigente a su fecha y se topa en el último % de esa tabla.
--    Las quincenas anteriores al 16-11 dan lo mismo que antes. El bono modular no cambia.
-- 3) fn_incentivos_tabla_listar (misma firma): `items` = tabla más reciente; agrega `desde`, `anterior` (tabla previa) y `vigencias`.
-- 4) fn_incentivos_tabla_guardar (misma firma): edita solo la tabla más reciente; las anteriores no se tocan.
-- No se crean tablas. Rollback: parche_201_rollback.sql
begin;

alter table public.incentivos_tabla add column if not exists desde date not null default date '2000-01-01';
alter table public.incentivos_tabla drop constraint if exists incentivos_tabla_pkey;
alter table public.incentivos_tabla add primary key (categoria, pct, desde);

insert into public.incentivos_tabla (categoria, pct, soles, desde) values
  ('A',80,3.57,date '2026-11-16'),
  ('B',80,0.76,date '2026-11-16'),
  ('C',80,0.00,date '2026-11-16'),
  ('D',80,0.00,date '2026-11-16'),
  ('A',81,3.97,date '2026-11-16'),
  ('B',81,1.16,date '2026-11-16'),
  ('C',81,0.03,date '2026-11-16'),
  ('D',81,0.00,date '2026-11-16'),
  ('A',82,4.37,date '2026-11-16'),
  ('B',82,1.56,date '2026-11-16'),
  ('C',82,0.43,date '2026-11-16'),
  ('D',82,0.00,date '2026-11-16'),
  ('A',83,4.77,date '2026-11-16'),
  ('B',83,1.96,date '2026-11-16'),
  ('C',83,0.83,date '2026-11-16'),
  ('D',83,0.00,date '2026-11-16'),
  ('A',84,5.17,date '2026-11-16'),
  ('B',84,2.36,date '2026-11-16'),
  ('C',84,1.23,date '2026-11-16'),
  ('D',84,0.00,date '2026-11-16'),
  ('A',85,5.57,date '2026-11-16'),
  ('B',85,2.76,date '2026-11-16'),
  ('C',85,1.63,date '2026-11-16'),
  ('D',85,0.20,date '2026-11-16'),
  ('A',86,5.97,date '2026-11-16'),
  ('B',86,3.16,date '2026-11-16'),
  ('C',86,2.03,date '2026-11-16'),
  ('D',86,0.60,date '2026-11-16'),
  ('A',87,6.37,date '2026-11-16'),
  ('B',87,3.56,date '2026-11-16'),
  ('C',87,2.43,date '2026-11-16'),
  ('D',87,1.00,date '2026-11-16'),
  ('A',88,6.77,date '2026-11-16'),
  ('B',88,3.96,date '2026-11-16'),
  ('C',88,2.83,date '2026-11-16'),
  ('D',88,1.40,date '2026-11-16'),
  ('A',89,7.17,date '2026-11-16'),
  ('B',89,4.36,date '2026-11-16'),
  ('C',89,3.23,date '2026-11-16'),
  ('D',89,1.80,date '2026-11-16'),
  ('A',90,7.57,date '2026-11-16'),
  ('B',90,4.76,date '2026-11-16'),
  ('C',90,3.63,date '2026-11-16'),
  ('D',90,2.20,date '2026-11-16'),
  ('A',91,7.97,date '2026-11-16'),
  ('B',91,5.16,date '2026-11-16'),
  ('C',91,4.03,date '2026-11-16'),
  ('D',91,2.60,date '2026-11-16'),
  ('A',92,8.37,date '2026-11-16'),
  ('B',92,5.56,date '2026-11-16'),
  ('C',92,4.43,date '2026-11-16'),
  ('D',92,3.00,date '2026-11-16'),
  ('A',93,8.77,date '2026-11-16'),
  ('B',93,5.96,date '2026-11-16'),
  ('C',93,4.83,date '2026-11-16'),
  ('D',93,3.40,date '2026-11-16'),
  ('A',94,9.17,date '2026-11-16'),
  ('B',94,6.36,date '2026-11-16'),
  ('C',94,5.23,date '2026-11-16'),
  ('D',94,3.80,date '2026-11-16'),
  ('A',95,9.57,date '2026-11-16'),
  ('B',95,6.76,date '2026-11-16'),
  ('C',95,5.63,date '2026-11-16'),
  ('D',95,4.20,date '2026-11-16'),
  ('A',96,9.97,date '2026-11-16'),
  ('B',96,7.16,date '2026-11-16'),
  ('C',96,6.03,date '2026-11-16'),
  ('D',96,4.60,date '2026-11-16'),
  ('A',97,10.37,date '2026-11-16'),
  ('B',97,7.56,date '2026-11-16'),
  ('C',97,6.43,date '2026-11-16'),
  ('D',97,5.00,date '2026-11-16'),
  ('A',98,10.77,date '2026-11-16'),
  ('B',98,7.96,date '2026-11-16'),
  ('C',98,6.83,date '2026-11-16'),
  ('D',98,5.40,date '2026-11-16'),
  ('A',99,11.17,date '2026-11-16'),
  ('B',99,8.36,date '2026-11-16'),
  ('C',99,7.23,date '2026-11-16'),
  ('D',99,5.80,date '2026-11-16'),
  ('A',100,11.57,date '2026-11-16'),
  ('B',100,8.76,date '2026-11-16'),
  ('C',100,7.63,date '2026-11-16'),
  ('D',100,6.20,date '2026-11-16'),
  ('A',101,11.97,date '2026-11-16'),
  ('B',101,9.16,date '2026-11-16'),
  ('C',101,8.03,date '2026-11-16'),
  ('D',101,6.60,date '2026-11-16'),
  ('A',102,12.37,date '2026-11-16'),
  ('B',102,9.56,date '2026-11-16'),
  ('C',102,8.43,date '2026-11-16'),
  ('D',102,7.00,date '2026-11-16'),
  ('A',103,12.77,date '2026-11-16'),
  ('B',103,9.96,date '2026-11-16'),
  ('C',103,8.83,date '2026-11-16'),
  ('D',103,7.40,date '2026-11-16'),
  ('A',104,13.17,date '2026-11-16'),
  ('B',104,10.36,date '2026-11-16'),
  ('C',104,9.23,date '2026-11-16'),
  ('D',104,7.80,date '2026-11-16'),
  ('A',105,13.57,date '2026-11-16'),
  ('B',105,10.76,date '2026-11-16'),
  ('C',105,9.63,date '2026-11-16'),
  ('D',105,8.20,date '2026-11-16'),
  ('A',106,13.97,date '2026-11-16'),
  ('B',106,11.16,date '2026-11-16'),
  ('C',106,10.03,date '2026-11-16'),
  ('D',106,8.60,date '2026-11-16'),
  ('A',107,14.37,date '2026-11-16'),
  ('B',107,11.56,date '2026-11-16'),
  ('C',107,10.43,date '2026-11-16'),
  ('D',107,9.00,date '2026-11-16'),
  ('A',108,14.77,date '2026-11-16'),
  ('B',108,11.96,date '2026-11-16'),
  ('C',108,10.83,date '2026-11-16'),
  ('D',108,9.40,date '2026-11-16'),
  ('A',109,15.17,date '2026-11-16'),
  ('B',109,12.36,date '2026-11-16'),
  ('C',109,11.23,date '2026-11-16'),
  ('D',109,9.80,date '2026-11-16'),
  ('A',110,15.57,date '2026-11-16'),
  ('B',110,12.76,date '2026-11-16'),
  ('C',110,11.63,date '2026-11-16'),
  ('D',110,10.20,date '2026-11-16'),
  ('A',111,15.97,date '2026-11-16'),
  ('B',111,13.16,date '2026-11-16'),
  ('C',111,12.03,date '2026-11-16'),
  ('D',111,10.60,date '2026-11-16'),
  ('A',112,16.37,date '2026-11-16'),
  ('B',112,13.56,date '2026-11-16'),
  ('C',112,12.43,date '2026-11-16'),
  ('D',112,11.00,date '2026-11-16'),
  ('A',113,16.77,date '2026-11-16'),
  ('B',113,13.96,date '2026-11-16'),
  ('C',113,12.83,date '2026-11-16'),
  ('D',113,11.40,date '2026-11-16'),
  ('A',114,17.17,date '2026-11-16'),
  ('B',114,14.36,date '2026-11-16'),
  ('C',114,13.23,date '2026-11-16'),
  ('D',114,11.80,date '2026-11-16'),
  ('A',115,17.57,date '2026-11-16'),
  ('B',115,14.76,date '2026-11-16'),
  ('C',115,13.63,date '2026-11-16'),
  ('D',115,12.20,date '2026-11-16'),
  ('A',116,17.97,date '2026-11-16'),
  ('B',116,15.16,date '2026-11-16'),
  ('C',116,14.03,date '2026-11-16'),
  ('D',116,12.60,date '2026-11-16'),
  ('A',117,18.37,date '2026-11-16'),
  ('B',117,15.56,date '2026-11-16'),
  ('C',117,14.43,date '2026-11-16'),
  ('D',117,13.00,date '2026-11-16'),
  ('A',118,18.77,date '2026-11-16'),
  ('B',118,15.96,date '2026-11-16'),
  ('C',118,14.83,date '2026-11-16'),
  ('D',118,13.40,date '2026-11-16'),
  ('A',119,19.17,date '2026-11-16'),
  ('B',119,16.36,date '2026-11-16'),
  ('C',119,15.23,date '2026-11-16'),
  ('D',119,13.80,date '2026-11-16'),
  ('A',120,19.57,date '2026-11-16'),
  ('B',120,16.76,date '2026-11-16'),
  ('C',120,15.63,date '2026-11-16'),
  ('D',120,14.20,date '2026-11-16'),
  ('A',121,19.97,date '2026-11-16'),
  ('B',121,17.16,date '2026-11-16'),
  ('C',121,16.03,date '2026-11-16'),
  ('D',121,14.60,date '2026-11-16'),
  ('A',122,20.37,date '2026-11-16'),
  ('B',122,17.56,date '2026-11-16'),
  ('C',122,16.43,date '2026-11-16'),
  ('D',122,15.00,date '2026-11-16'),
  ('A',123,20.77,date '2026-11-16'),
  ('B',123,17.96,date '2026-11-16'),
  ('C',123,16.83,date '2026-11-16'),
  ('D',123,15.40,date '2026-11-16'),
  ('A',124,21.17,date '2026-11-16'),
  ('B',124,18.36,date '2026-11-16'),
  ('C',124,17.23,date '2026-11-16'),
  ('D',124,15.80,date '2026-11-16'),
  ('A',125,21.57,date '2026-11-16'),
  ('B',125,18.76,date '2026-11-16'),
  ('C',125,17.63,date '2026-11-16'),
  ('D',125,16.20,date '2026-11-16'),
  ('A',126,21.97,date '2026-11-16'),
  ('B',126,19.16,date '2026-11-16'),
  ('C',126,18.03,date '2026-11-16'),
  ('D',126,16.60,date '2026-11-16'),
  ('A',127,22.37,date '2026-11-16'),
  ('B',127,19.56,date '2026-11-16'),
  ('C',127,18.43,date '2026-11-16'),
  ('D',127,17.00,date '2026-11-16'),
  ('A',128,22.77,date '2026-11-16'),
  ('B',128,19.96,date '2026-11-16'),
  ('C',128,18.83,date '2026-11-16'),
  ('D',128,17.40,date '2026-11-16'),
  ('A',129,23.17,date '2026-11-16'),
  ('B',129,20.36,date '2026-11-16'),
  ('C',129,19.23,date '2026-11-16'),
  ('D',129,17.80,date '2026-11-16'),
  ('A',130,23.57,date '2026-11-16'),
  ('B',130,20.76,date '2026-11-16'),
  ('C',130,19.63,date '2026-11-16'),
  ('D',130,18.20,date '2026-11-16')
on conflict (categoria, pct, desde) do nothing;

create or replace function public.fn_incentivos_quincena(p_dni text, p_token uuid, p_desde date, p_hasta date, p_area text)
 returns json
 language plpgsql
 security definer
 set search_path to 'public'
 set statement_timeout to '60s'
as $function$

declare v json; v_dias json; v_bonos json; v_mod json;
begin
  perform _vista(p_dni, p_token, array['pasoInc'], coalesce(p_area, ''));
  if p_hasta < p_desde then return json_build_object('ok',false,'error','Rango inválido'); end if;
  if (p_hasta - p_desde) > 40 then
    return json_build_object('ok',false,'error','Rango máximo 40 días (una quincena)'); end if;

  with dias as (
    select d::date f,
           extract(isodow from d)::int idow, _laborable(d::date) lab, _feriado(d::date) fer,
           (d::date - ((extract(isodow from d)::int - 1) * interval '1 day'))::date lunes
    from generate_series(p_desde, p_hasta, interval '1 day') d
  ),
  bloques as (
    select lunes, dense_rank() over (order by lunes) n
    from (select distinct lunes from dias where lab) z
  ),
  /* RENDIMIENTO (parche 62): UNA pasada por reclamos y otra por
     ocurrencias, apoyadas en `reclamos_fecha_dni_idx (fecha, dni)`.
     Todo lo demás sale de aquí; nada vuelve a tocar las tablas base. */
  rec as materialized (
    select r.dni, r.fecha, r.area, r.minutos
      from reclamos r
     where r.fecha between p_desde and p_hasta and r.estado = 'ACTIVO'
  ),
  ocu_r as materialized (
    select oc.dni, oc.fecha, oc.tipo, oc.minutos
      from ocurrencias oc
     where oc.fecha between p_desde and p_hasta
  ),
  /* Minutos PRODUCIDOS que no vienen de un ticket (parche 72). Solo pesan aquí. */
  cons as materialized (
    select c.dni, c.fecha, sum(c.minutos) mins
      from minutos_consideracion c
     where c.fecha between p_desde and p_hasta
     group by 1,2
  ),
  /* Eficiencia escrita a mano: se SUMA a la que salga de los tickets. */
  efm as materialized (
    select m.dni, m.fecha, m.pct from eficiencia_manual m
     where m.fecha between p_desde and p_hasta
  ),
  /* Bono modular del ÁREA por día. Los soles los pone `bono_modular_tabla`; por
     debajo de su tramo más bajo no hay fila y el día no paga. */
  mod_dia as materialized (
    select d.area, d.fecha, d.pct,
           coalesce((select t.soles from bono_modular_tabla t
                      where t.pct = least(100, round(d.pct)::int)), 0) soles
      from bono_modular_dia d
     where d.fecha between p_desde and p_hasta
  ),
  /* Semi-join sobre lo ya leído, en vez de dos `exists` correlacionados
     que disparaban un recorrido de `reclamos` POR OPERARIO. */
  /* Parche 166: la bonificación va con la estructura del mes. Tramos de estructura_mes
     de los meses del rango; quien no figura (o el mes no tiene estructura) sigue la regla vieja. */
  est_rango as materialized (
    select e.dni, e.mes, e.desde, e.hasta from estructura_mes e
     where e.mes between date_trunc('month', p_desde)::date and date_trunc('month', p_hasta)::date
       and (e.desde is null or e.desde <= p_hasta) and (e.hasta is null or e.hasta >= p_desde)
  ),
  activos_rango as (
    select dni from rec
    union select dni from ocu_r
    union select dni from cons
    union select dni from efm
  ),
  /* Retrospectivo: quien cesó a mitad de quincena ganó lo que ganó.
     El área que agrupa es la de ORIGEN (parche 71): quien está prestado a otra
     área sigue perteneciendo a su área madre. */
  gente as (
    select o.dni, o.nombres_apellidos nombre, o.area_origen area_base,
           /* El bono modular es del área donde la persona TRABAJA hoy: si es de
              ACABADO pero está prestada a CAMISA COSTURA, le toca el modular de
              CAMISA COSTURA, que es al que aportó. Agrupar sigue siendo por
              área de origen (parche 71). */
           o.area_actual area_mod, o.categoria,
           (o.estado <> 'ACTIVO') cesado,
           /* Parche 131: la supervisora de cada área entra solo por el modular. */
           (o.cargo = 'SUPERVISORA') sup
    from operarios o
    where (coalesce(p_area,'') = '' or o.area_origen = p_area)
      and o.cargo in ('OPERARIO','SUPERVISORA')
      /* INGENIERIA no es área de planta: no entra en bonificaciones. */
      and coalesce(o.area_origen,'') <> 'INGENIERIA'
      and ((o.estado = 'ACTIVO' and (o.dni in (select dni from est_rango) or not exists (select 1 from est_rango)))
           or o.dni in (select dni from activos_rango))
  ),
  est as (
    select dni, fecha, estado from (
      select a.dni, a.fecha, a.estado,
             row_number() over (partition by a.dni, a.fecha order by a.creado desc) rn
      from asistencia a
      where a.fecha between p_desde and p_hasta) z
    where rn = 1
  ),
  prod as (
    select dni, fecha, sum(minutos) mins, count(*) tk from rec group by 1,2
  ),
  /* El JSON del desglose por área se arma UNA vez por (dni, fecha).
     Antes era una subconsulta correlacionada dentro de CADA celda. */
  areas_dia as (
    select dni, fecha, json_object_agg(area, mins) areas
      from (select dni, fecha, area, round(sum(minutos),1) mins
              from rec where area is not null group by 1,2,3) z
     group by 1,2
  ),
  ocu as (
    select dni, fecha, sum(minutos) mins from ocu_r group by 1,2
  ),
  celda as (
    select g.dni, g.sup, g.categoria, g.area_base, g.area_mod, d.f, d.idow, d.lab, d.fer, d.lunes,
           /* Fuera de estructura: el mes tiene tramos para la persona y ninguno cubre el día. */
           (exists (select 1 from est_rango x where x.dni = g.dni and x.mes = date_trunc('month', d.f)::date)
            and not exists (select 1 from est_rango x where x.dni = g.dni and x.mes = date_trunc('month', d.f)::date
                             and (x.desde is null or x.desde <= d.f) and (x.hasta is null or x.hasta >= d.f))) fuera,
           coalesce(e.estado,'ACTIVO') estado,
           /* Producido = tickets + consideración. */
           coalesce(p.mins,0) + coalesce(cs.mins,0) prod,
           coalesce(p.mins,0) prod_tk,
           coalesce(cs.mins,0) cons_min,
           /* Parches 168 y 183: CORTE y REPROCESO sin eficiencia manual toman la del bono modular de su área ese día;
              si reclamó tickets, solo se le suma lo que falta para llegar. */
           coalesce(em.pct, case when g.area_base in ('CORTE','REPROCESO') and not g.sup and mc.pct is not null
                  then greatest(0, round(mc.pct - case when _jornada(d.f) + coalesce(o.mins,0) > 0
                       then (coalesce(p.mins,0) + coalesce(cs.mins,0)) / (_jornada(d.f) + coalesce(o.mins,0)) * 100 else 0 end, 1)) end) ef_manual,
           /* Minutos disponibles REALES del día: el turno más lo que le
              sumaron o restaron. Es contra esto que se juzga si entregó. */
           _jornada(d.f) + coalesce(o.mins,0) disp,
           coalesce(p.tk,0) tk
    from gente g cross join dias d
    left join est  e  on e.dni  = g.dni and e.fecha  = d.f
    left join prod p  on p.dni  = g.dni and p.fecha  = d.f
    left join ocu  o  on o.dni  = g.dni and o.fecha  = d.f
    left join cons cs on cs.dni = g.dni and cs.fecha = d.f
    left join efm  em on em.dni = g.dni and em.fecha = d.f
    left join mod_dia mc on mc.area = g.area_base and g.area_base in ('CORTE','REPROCESO') and mc.fecha = d.f
  ),
  /* Parche 182: apoyo en áreas sin ticket (DESPACHO, CORTE, ALMACEN, UDP, REPROCESO): el día toma el promedio de eficiencia
     de los días con ticket de la quincena (si no hubo ninguno, el de los 31 días anteriores). El área queda en `apoyo`. */
  celda2 as (
    select c.*,
           case when c.lab and not c.fuera and not c.sup and c.idow < 6 and c.estado like 'EN %' and _ausente(c.estado)
                     and c.cons_min = 0 and c.ef_manual is null
                then substr(c.estado, 4) end apoyo
      from celda c
  ),
  eval0 as (
    select c.*,
      case
        when c.fer then 'FERIADO' when c.idow = 6 then 'SABADO'
        when c.idow = 7 then 'DOMINGO'
        when c.fuera and c.tk = 0 and c.cons_min = 0 and c.ef_manual is null then 'FUERA'
        when _ausente(c.estado) and c.apoyo is null then c.estado
        /* La supervisora no llena boleta: no hay NO ENTREGO ni SIN MINUTOS. */
        when c.sup then null
        when c.apoyo is not null then null
        /* Sin un solo ticket reclamado no llenó su Boleta Virtual, aunque haya
           pedido descuento de tiempo (parche 57). El `disp > 0` es el único
           eximente: sin minutos disponibles no había con qué producir.
           Los minutos de consideración y la eficiencia manual también cuentan
           como entrega (parche 72). */
        when not (c.tk > 0 or c.cons_min > 0 or c.ef_manual is not null)
             and c.disp > 0 then 'NO ENTREGO'
        /* Día activo sin minutos disponibles: no entregó, pero tampoco pudo. */
        when not (c.tk > 0 or c.cons_min > 0 or c.ef_manual is not null) then 'SIN MINUTOS'
        else null
      end etiqueta0,
      case when c.sup and c.lab and not c.fuera and not _ausente(c.estado)
           /* Supervisora: un porcentaje fijo entre 70 y 79 por día (el mismo cada vez
              que se consulta), lo justo para pasar la puerta del 70% del modular. */
           then 70 + mod(abs(hashtext(c.dni || c.f::text)), 10)
           when c.sup then null
           when c.lab and not _ausente(c.estado)
                and (c.tk > 0 or c.cons_min > 0 or c.ef_manual is not null)
                and c.disp > 0
           then round(c.prod / c.disp * 100, 1) + coalesce(c.ef_manual, 0)
           else null end ef0
    from celda2 c
  ),
  ant as materialized (
    select r.dni, r.fecha, sum(r.minutos) mins
      from reclamos r
     where r.fecha between p_desde - 31 and p_desde - 1 and r.estado = 'ACTIVO'
       and r.dni in (select dni from eval0 where apoyo is not null)
     group by 1,2
  ),
  ef_ant as (
    select dni, round(avg(mins / nullif(_jornada(fecha), 0) * 100), 1) v
      from ant where _laborable(fecha) group by 1
  ),
  ap as (
    select e.dni, round(avg(e.ef0), 1) v from eval0 e where e.ef0 is not null and e.apoyo is null and not e.sup group by 1
  ),
  eval as (
    select e.*,
           case when e.apoyo is not null then coalesce(ap.v, ea.v) else e.ef0 end ef,
           case when e.apoyo is not null and coalesce(ap.v, ea.v) is null then e.estado else e.etiqueta0 end etiqueta
      from eval0 e
      left join ap on ap.dni = e.dni
      left join ef_ant ea on ea.dni = e.dni
  ),
  vig as materialized (
    select d.f, (select max(t.desde) from incentivos_tabla t where t.desde <= d.f) v from dias d
  ),
  tope as materialized (
    select categoria, desde, max(pct) m from incentivos_tabla group by 1, 2
  ),
  pago as (
    select e.*,
      /* Piso en 80; el tope es el de la tabla vigente ese día (100 la anterior, 130 la nueva). Parche 201. */
      /* La supervisora solo gana el modular, nunca el incentivo por categoría. */
      case when e.sup or e.ef is null or e.categoria is null then 0
           else coalesce((select t.soles from incentivos_tabla t
                           where t.categoria = e.categoria and t.desde = vg.v
                             and t.pct = least(round(e.ef)::int, tp.m)
                             and round(e.ef)::int >= 80), 0) end soles
    from eval e
    /* Parche 201: la tabla que rige es la de la fecha del día (vigencia); su tope es su propio último porcentaje. */
    left join vig vg on vg.f = e.f
    left join tope tp on tp.categoria = e.categoria and tp.desde = vg.v
  ),
  por_bloque as (
    select p.dni, b.n, round(sum(p.soles),3) soles
    from pago p join bloques b on b.lunes = p.lunes
    where p.lab
    group by 1,2
  ),
  /* Promedio de eficiencia sobre TODOS los días laborables: el día sin
     porcentaje (falta, licencia, NO ENTREGO) cuenta como 0 y baja el promedio. */
  prom as (
    select dni, round(avg(coalesce(ef,0)),1) prom_ef
      from eval where lab and etiqueta is distinct from 'FUERA' group by 1
  ),
  /* Modular de cada persona: solo suman los días en que ESA persona tiene
     porcentaje. Si ese día estuvo de licencia, faltó o no entregó, se le
     descuenta el modular de ese día aunque el área sí lo haya ganado. */
  modular_persona as (
    select e.dni, round(sum(md.soles),3) soles, count(*) dias
      from eval e
      join mod_dia md on md.area = e.area_mod and md.fecha = e.f
     where e.lab and e.ef is not null
     group by 1
  ),
  /* Override manual de la quincena: sin fila, manda la regla del 70%. */
  ovr as (
    select dni, forzar from bono_modular_override
     where desde = p_desde and hasta = p_hasta
  ),
  /* El modular solo se paga con promedio de eficiencia >= 70%, salvo que se haya
     forzado a mano. Forzarlo levanta esa puerta, no el descuento por día: se
     siguen pagando solo los días en que la persona tuvo porcentaje. */
  modular_final as (
    select g.dni,
           coalesce(pr.prom_ef,0) prom_ef,
           coalesce(mp.soles,0) modular_bruto,
           coalesce(mp.dias,0) modular_dias,
           ov.forzar modular_forzado,
           case when ov.forzar is true  then coalesce(mp.soles,0)
                when ov.forzar is false then 0
                when coalesce(pr.prom_ef,0) >= 70 then coalesce(mp.soles,0)
                else 0 end modular
      from gente g
      left join prom pr on pr.dni = g.dni
      left join modular_persona mp on mp.dni = g.dni
      left join ovr ov on ov.dni = g.dni
  ),
  /* El modular se suma al ÚLTIMO bono de la quincena. */
  bloque_final as (select coalesce(max(n),0) n from bloques),
  bonos_calc as (
    select pb.dni, pb.n,
           round(pb.soles + case when pb.n = (select n from bloque_final)
                                 then mf.modular else 0 end, 3) soles
      from por_bloque pb
      left join modular_final mf on mf.dni = pb.dni
  ),
  faltas as (
    select dni, count(*) n from eval where etiqueta = 'FALTA' group by 1
  ),
  /* BOLETA = días en que estuvo activo, tuvo minutos y no reclamó nada.
     Se CALCULA (parche 57); ya no se digita: `incentivos_ajuste` se
     eliminó en el parche 56 y con ella CALIDAD y la nota. */
  boletas as (
    select dni, count(*) n from eval where etiqueta = 'NO ENTREGO' group by 1
  ),
  tardanzas as (
    select dni, count(*) n from ocu_r where tipo = 'TARDANZA' group by 1
  ),
  /* Un JSON por persona, armado de una vez. Antes cada persona disparaba
     un recorrido de `pago` y otro de `por_bloque`. */
  dias_json as (
    select pg.dni,
           json_object_agg(to_char(pg.f,'YYYY-MM-DD'), json_build_object(
               'ef', pg.ef, 'etiqueta', pg.etiqueta, 'soles', pg.soles,
               'prod', round(pg.prod,1), 'disp', round(pg.disp,0),
               'cons', round(pg.cons_min,1), 'ef_manual', pg.ef_manual, 'apoyo', pg.apoyo,
               'areas', coalesce(ad.areas, '{}'::json))) dias
      from pago pg
      left join areas_dia ad on ad.dni = pg.dni and ad.fecha = pg.f
     group by pg.dni
  ),
  bonos_json as (
    select dni, json_object_agg(n::text, soles) bonos, sum(soles) bono_total
      from bonos_calc group by dni
  ),
  totales as (
    select g.dni, g.nombre, g.area_base, g.categoria, g.cesado, g.sup,
           coalesce(bj.bono_total,0) bono_total,
           coalesce(bj.bonos, '{}'::json) bonos,
           coalesce(dj.dias,  '{}'::json) dias,
           coalesce(fa.n,0) faltas,
           coalesce(ta.n,0) tardanzas,
           coalesce(bo.n,0) boleta,
           coalesce(mf.prom_ef,0) prom_ef,
           coalesce(mf.modular,0) modular,
           coalesce(mf.modular_bruto,0) modular_bruto,
           coalesce(mf.modular_dias,0) modular_dias,
           mf.modular_forzado
    from gente g
    left join bonos_json bj on bj.dni = g.dni
    left join dias_json  dj on dj.dni = g.dni
    left join faltas     fa on fa.dni = g.dni
    left join tardanzas  ta on ta.dni = g.dni
    left join boletas    bo on bo.dni = g.dni
    left join modular_final mf on mf.dni = g.dni
  )
  select
    (select coalesce(json_agg(json_build_object(
        'fecha', to_char(f,'YYYY-MM-DD'), 'idow', idow,
        'laborable', lab, 'feriado', fer,
        'bloque', (select n from bloques b where b.lunes = dias.lunes))
        order by f), '[]'::json) from dias),
    (select coalesce(json_agg(json_build_object('n', n, 'lunes', to_char(lunes,'YYYY-MM-DD'),
        'ultimo', n = (select n from bloque_final))
        order by n), '[]'::json) from bloques),
    /* El cuadro del modular: lo escrito por área y día, para pintarlo aparte. */
    (select coalesce(json_agg(json_build_object(
        'area', area, 'fecha', to_char(fecha,'YYYY-MM-DD'),
        'pct', pct, 'soles', soles) order by area, fecha), '[]'::json) from mod_dia),
    coalesce((select json_agg(json_build_object(
        'dni', t.dni, 'nombre', t.nombre, 'area', t.area_base,
        'categoria', case when t.sup then 'SUPERVISORA' else t.categoria end,
        'supervisora', t.sup,
        'cesado', t.cesado,
        'dias', t.dias,
        'bonos', t.bonos,
        'bono_total', round(t.bono_total,3),
        'prom_ef', t.prom_ef,
        'modular', round(t.modular,3),
        'modular_bruto', round(t.modular_bruto,3),
        'modular_dias', t.modular_dias,
        'modular_forzado', t.modular_forzado,
        'faltas', t.faltas, 'tardanzas', t.tardanzas, 'boleta', t.boleta,
        /* Falta o boleta anulan la quincena con una sola. La tardanza no: recién anula a partir de la TERCERA del periodo (parche 77). */
        'penalizado', ((t.faltas + t.boleta) > 0 or t.tardanzas >= 3),
        'final', case when ((t.faltas + t.boleta) > 0 or t.tardanzas >= 3)
                      then 0 else round(t.bono_total,3) end)
        order by t.area_base, t.sup, t.nombre)
      from totales t), '[]'::json)
    into v_dias, v_bonos, v_mod, v;

  return json_build_object('ok', true, 'desde', to_char(p_desde,'YYYY-MM-DD'),
    'hasta', to_char(p_hasta,'YYYY-MM-DD'), 'dias', v_dias, 'bonos', v_bonos,
    'modular', v_mod, 'personas', v);
exception when others then
  if SQLERRM like '%SESION_INVALIDA%' or SQLERRM like '%NO_AUTORIZADA%' then raise; end if;
  return json_build_object('ok', false, 'error', SQLERRM);
end $function$;

create or replace function public.fn_incentivos_tabla_listar(p_dni text, p_token uuid)
 returns json language plpgsql security definer set search_path to 'public'
as $function$
declare v_d date; v_a date;
begin
  perform _vista(p_dni, p_token, array['pasoInc'], null);
  select max(desde) into v_d from incentivos_tabla;
  select max(desde) into v_a from incentivos_tabla where desde < v_d;
  return json_build_object('ok', true, 'desde', v_d, 'desde_anterior', v_a,
    'items', coalesce((select json_agg(json_build_object('categoria',categoria,'pct',pct,'soles',soles) order by categoria, pct)
                         from incentivos_tabla where desde = v_d), '[]'::json),
    'anterior', coalesce((select json_agg(json_build_object('categoria',categoria,'pct',pct,'soles',soles) order by categoria, pct)
                         from incentivos_tabla where desde = v_a), '[]'::json),
    'vigencias', coalesce((select json_agg(distinct desde) from incentivos_tabla), '[]'::json));
exception when others then
  if SQLERRM like '%SESION_INVALIDA%' or SQLERRM like '%NO_AUTORIZADA%' then raise; end if;
  return json_build_object('ok', false, 'error', SQLERRM);
end $function$;

create or replace function public.fn_incentivos_tabla_guardar(p_dni text, p_token uuid, p_items jsonb)
returns json language plpgsql security definer set search_path to 'public' as $$
declare o operarios; antes jsonb; v_mal int; v_dup text; v_nuevas int; v_borradas int; v_total int; v_d date;
begin
  o := _admin(p_dni, p_token);
  if jsonb_typeof(p_items) is distinct from 'array' or jsonb_array_length(p_items) = 0 then
    return json_build_object('ok', false, 'error', 'La tabla no puede quedar vacía');
  end if;
  select count(*) into v_mal from jsonb_array_elements(p_items) x
   where not (upper(coalesce(x->>'categoria','')) in ('A','B','C','D')
          and coalesce(x->>'pct','') ~ '^[0-9]{1,3}$'
          and coalesce(x->>'soles','') ~ '^[0-9]{1,5}(\.[0-9]{1,2})?$');
  if v_mal > 0 then
    return json_build_object('ok', false, 'error', v_mal||' fila(s) inválidas: categoría A-D, porcentaje entero y monto con hasta 2 decimales');
  end if;
  if exists (select 1 from jsonb_array_elements(p_items) x where (x->>'pct')::int > 300) then
    return json_build_object('ok', false, 'error', 'El porcentaje no puede pasar de 300');
  end if;
  select string_agg(c||' '||p||'%', ', ') into v_dup from (
    select upper(x->>'categoria') c, (x->>'pct')::int p from jsonb_array_elements(p_items) x
     group by 1, 2 having count(*) > 1) d;
  if v_dup is not null then
    return json_build_object('ok', false, 'error', 'Porcentaje repetido: '||v_dup);
  end if;
  select max(desde) into v_d from incentivos_tabla;
  select coalesce(jsonb_agg(to_jsonb(t)), '[]') into antes from incentivos_tabla t where t.desde = v_d;
  with it as (select upper(x->>'categoria') c, (x->>'pct')::int p, (x->>'soles')::numeric s
                from jsonb_array_elements(p_items) x),
       del as (delete from incentivos_tabla t
                where t.desde = v_d and not exists (select 1 from it where it.c = t.categoria and it.p = t.pct) returning 1),
       up as (insert into incentivos_tabla(categoria, pct, soles, desde) select c, p, s, v_d from it
              on conflict (categoria, pct, desde) do update set soles = excluded.soles
              returning (xmax = 0) nuevo)
  select (select count(*) from up where nuevo), (select count(*) from del), (select count(*) from up)
    into v_nuevas, v_borradas, v_total;
  insert into correcciones_log(dni, tabla, accion, antes) values (o.dni, 'incentivos_tabla', 'EDITAR', antes);
  return json_build_object('ok', true, 'filas', v_total, 'nuevas', v_nuevas, 'borradas', v_borradas);
exception when others then
  if SQLERRM like '%SESION_INVALIDA%' or SQLERRM like '%NO_AUTORIZADA%' then raise; end if;
  return json_build_object('ok', false, 'error', SQLERRM);
end $$;

grant execute on function public.fn_incentivos_tabla_guardar(text, uuid, jsonb) to anon, authenticated;

commit;
