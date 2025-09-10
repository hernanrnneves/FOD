{
Se cuenta con un archivo de productos de una cadena de venta de alimentos congelados.
De cada producto se almacena: código del producto, nombre, descripción, stock disponible,
stock mínimo y precio del producto.
Se recibe diariamente un archivo detalle de cada una de las 30 sucursales de la cadena. Se
debe realizar el procedimiento que recibe los 30 detalles y actualiza el stock del archivo
maestro. La información que se recibe en los detalles es: código de producto y cantidad
vendida. Además, se deberá informar en un archivo de texto: nombre de producto,
descripción, stock disponible y precio de aquellos productos que tengan stock disponible por
debajo del stock mínimo. Pensar alternativas sobre realizar el informe en el mismo
procedimiento de actualización, o realizarlo en un procedimiento separado (analizar
ventajas/desventajas en cada caso).
Nota: todos los archivos se encuentran ordenados por código de productos. En cada detalle
puede venir 0 o N registros de un determinado producto.  
}


program untitled;

const
  v_a = 9999;
  X = 30;

type
  rango = 1..X;

  regM = record
    codP, stock, stockM, precio: integer;
    nombre, descr: string[30];
  end;

  regD = record
    codP, cantV: integer;
  end;

  detalle = file of regD;
  maestro = file of regM;

  vec_r = array[rango] of regD;
  vec_d = array[rango] of detalle;

procedure leer(var a: detalle; var dato: regD);
begin
  if not EOF(a) then
    read(a, dato)
  else
    dato.codP := v_a;
end;

procedure minimo(var detalles: vec_d; var vR: vec_r; var min: regD);
var
  i, pos: integer;
begin
  min.codP := v_a;
  pos := -1;
  for i := 1 to X do begin
    if (vR[i].codP < min.codP) then begin
      min := vR[i];
      pos := i;
    end;
  end;
  if (pos <> -1) then
    leer(detalles[pos], vR[pos]);
end;

procedure actualizar(var m: maestro; var vD: vec_d; var t: Text);
var
  i: integer;
  vR: vec_r;
  min: regD;
  rm: regM;
begin
  reset(m);
  for i := 1 to X do begin
    reset(vD[i]);
    leer(vD[i], vR[i]);
  end;

  assign(t, 'stock_minimo.txt');
  rewrite(t);

  minimo(vD, vR, min);
  while (min.codP <> v_a) do begin
    read(m, rm);
    while (rm.codP < min.codP) do
      read(m, rm);
    
    while (rm.codP = min.codP) do begin
      rm.stock := rm.stock - min.cantV;
      minimo(vD, vR, min);
    end;

    seek(m, filePos(m) - 1);
    write(m, rm);

    if (rm.stock < rm.stockM) then
      writeln(t, 'Nombre: ', rm.nombre, ' | Desc: ', rm.descr, ' | Stock: ', rm.stock, ' | Precio: ', rm.precio);
  end;

  close(m);
  close(t);
  for i := 1 to X do
    close(vD[i]);
end;


