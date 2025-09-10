{
6.​ Se desea modelar la información necesaria para un sistema de recuentos de casos de covid
para el ministerio de salud de la provincia de buenos aires.Diariamente se reciben archivos provenientes de los distintos municipios, la información
contenida en los mismos es la siguiente: código de localidad, código cepa, cantidad de
casos activos, cantidad de casos nuevos, cantidad de casos recuperados, cantidad de casos
fallecidos.
El ministerio cuenta con un archivo maestro con la siguiente información: código localidad,
nombre localidad, código cepa, nombre cepa, cantidad de casos activos, cantidad de casos
nuevos, cantidad de recuperados y cantidad de fallecidos.
Se debe realizar el procedimiento que permita actualizar el maestro con los detalles
recibidos, se reciben 10 detalles. Todos los archivos están ordenados por código de
localidad y código de cepa.
Para la actualización se debe proceder de la siguiente manera:
1.​ Al número de fallecidos se le suman el valor de fallecidos recibido del detalle.
2.​ Idem anterior para los recuperados.
3.​ Los casos activos se actualizan con el valor recibido en el detalle.
4.​ Idem anterior para los casos nuevos hallados.
Realice las declaraciones necesarias, el programa principal y los procedimientos que
requiera para la actualización solicitada e informe cantidad de localidades con más de 50
casos activos (las localidades pueden o no haber sido actualizadas).
}


program covid_update;

const
  x = 10;
  v_a = 9999;

type
  regM = record
    codL, codC, cantC_A, cant_n, cant_recuperados, cant_fallecidos: integer;
    localidad, cepa: string[30];
  end;

  regD = record
    codL, codC, cantC_A, cant_n, cant_recuperados, cant_fallecidos: integer;
  end;

  maestro = file of regM;
  detalle = file of regD;

  detalles_array = array[1..x] of detalle;
  registros_array = array[1..x] of regD;

procedure leer(var a: detalle; var dato: regD);
begin
  if not EOF(a) then
    read(a, dato)
  else
    dato.codL := v_a;
end;

procedure minimo(var d: detalles_array; var vr: registros_array; var min: regD);
var
  i, pos: integer;
begin
  min.codL := v_a;
  pos := -1;
  for i := 1 to x do begin
    if (vr[i].codL < min.codL) or 
      ((vr[i].codL = min.codL) and (vr[i].codC < min.codC)) then
    begin
      min := vr[i];
      pos := i;
    end;
  end;
  if pos <> -1 then
    leer(d[pos], vr[pos]);
end;

procedure actualizar_mae(var m: maestro; var d: detalles_array; var informe: integer); // asumo que se pasa el ultimo parametro en 0;
var
  min: regD;
  vec: registros_array;
  regM: regM;
  i: integer;
begin
  reset(m);
  for i := 1 to x do begin
    reset(d[i]);
    leer(d[i], vec[i]);
  end;

  minimo(d, vec, min);
  while min.codL <> v_a do begin
    read(m, regM);
    while (regM.codL <> min.codL) or (regM.codC <> min.codC) do
      read(m, regM); 
    while (regM.codL = min.codL) and (regM.codC = min.codC) do begin
      regM.cant_fallecidos := regM.cant_fallecidos + min.cant_fallecidos;
      regM.cant_recuperados := regM.cant_recuperados + min.cant_recuperados;
      regM.cantC_A := min.cantC_A;
      regM.cant_n := min.cant_n;
      minimo(d, vec, min);
    end;

    // informe
    if regM.cantC_A > 50 then
      informe := informe + 1;

    seek(m, filePos(m) - 1);
    write(m, regM);
  end;

  close(m);
  for i := 1 to x do
    close(d[i]);
end;

BEGIN
	
	
END.

