{
 5.​ Suponga que trabaja en una oficina donde está montada una LAN (red local). La misma fue
construida sobre una topología de red que conecta 5 máquinas entre sí y todas las
máquinas se conectan con un servidor central. Semanalmente cada máquina genera un
archivo de logs informando las sesiones abiertas por cada usuario en cada terminal y por
cuánto tiempo estuvo abierta. Cada archivo detalle contiene los siguientes campos:
cod_usuario, fecha, tiempo_sesion. Debe realizar un procedimiento que reciba los archivos
detalle y genere un archivo maestro con los siguientes datos: cod_usuario, fecha,
tiempo_total_de_sesiones_abiertas.
Notas:
●​ Cada archivo detalle está ordenado por cod_usuario y fecha.
●​ Un usuario puede iniciar más de una sesión el mismo día en la misma máquina, o
inclusive, en diferentes máquinas.
●​ El archivo maestro debe crearse en la siguiente ubicación física: /var/log.
   
}


program untitled;
const
	v_a=999;
	x=5;
type
	regM= record
		cod_usuario, fecha,tiempo_total_de_sesiones_abiertas:integer;
	end;
	regD= record
		cod_usuario,fecha,tiempo_sesion:integer;
	end;
detalle :file of regD;
maestro:file of regM;
detalles= array [rango] of detalle;
vR= array[rango] of regD;



procedure leer(var a: detalle; var dato: regD);
begin
  if not EOF(a) then
    read(a, dato)
  else
    dato.cod_usuario := v_a;
end;

procedure minimo(var detalles: detalles; var vR: vR; var min: regD);
var
  i, pos: integer;
begin
  min.cod_usuario := v_a;
  pos := -1;
  for i := 1 to X do begin
    if (vR[i].cod_usuario < min.cod_usuario) then begin
      min := vR[i];
      pos := i;
    end;
  end;
  if (pos <> -1) then
    leer(detalles[pos], vR[pos]);
end;

procedure crearMae (var m:maestro; var d:detalles)
var
	i:integer;
	regM:regm;
	regd,min:regD;
	vR:vR;
	codACT,fechaACT:integer
begin
	assign (m, '/var/log');
	rewrite (m);
	for i:= 1 to x do begin
		reset (d[i]);
		leer (d[i],vR[i]);
	end;
	minimo (d,vR, min)
	while (min.cod_usuario <> v_a) do begin
		codACT:=min.cod_usuario
		while (codACT = min .cod_usuario) do begin
			tiempo:=0;
			fechaACT:=min.fecha;
			while (fechaACT = min.fecha) do begin	
				tiempo:=tiempo + min.tiempo_sesion;
				minimo (d,vR,min);
			end;
		regm.tiempo_total_de_sesiones_abiertas:=tiempo;
		regm.fecha:= fechaACT;
		regm.cod_usuario:=codACT;
		write (m,regm)
	end;
	end;
	close (m);
	for i:= 1 to 5 do begin
		close (d[i]);
	end;
end;

S
BEGIN
	
	
END.

