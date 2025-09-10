{
8.​Se quiere optimizar la gestión del consumo de yerba mate en distintas provincias de
Argentina. Para ello, se cuenta con un archivo maestro que contiene la siguiente
información: código de provincia, nombre de la provincia, cantidad de habitantes y cantidad
total de kilos de yerba consumidos históricamente.
Cada mes, se reciben 16 archivos de relevamiento con información sobre el consumo de
yerba en los distintos puntos del país. Cada archivo contiene: código de provincia y cantidad
de kilos de yerba consumidos en ese relevamiento. Un archivo de relevamiento puede
contener información de una o varias provincias, y una misma provincia puede aparecer
cero, una o más veces en distintos archivos de relevamiento.
Tanto el archivo maestro como los archivos de relevamiento están ordenados por código de
provincia.
Se desea realizar un programa que actualice el archivo maestro en base a la nueva
información de consumo de yerba. Además, se debe informar en pantalla aquellas
provincias (código y nombre) donde la cantidad total de yerba consumida supere los 10.000
kilos históricamente, junto con el promedio consumido de yerba por habitante. Es importante
tener en cuenta tanto las provincias actualizadas como las que no fueron actualizadas.
Nota: cada archivo debe recorrerse una única vez.
   
}
program untitled;
const 
x=16;
v_a=99999;
type
regm= record
	codP,cantH,cantTotalHis:integer;
	nombre:string;
end;
regD= record 
	codP, cantK:integer;
end;

detalle = file of regD;
maestro= file of regM;
detalles= array[1..x] of detalle;
vec= array[1..x] of regD;


procedure leer (var a:detalle; var dato:regD)
begin
if (not eof(a))
	read (a,dato);
else
	dato.codP:=v_a;
end;

minimo (var d:detalles; var vr:vec; var min:regD);
var
	i,pos:integer;
begin
	min.codP:=v_a;
	for i:= 1 to x do begin	
		if (min.codP > vr[i].codP) then begin
			min:=vr[i];
			pos:=i;
		end;
	end;
	if (min.cod <> v_a) then 
		leer (d[i],vr[i]);
end;

{Además, se debe informar en pantalla aquellas
provincias (código y nombre) donde la cantidad total de yerba consumida supere los 10.000
kilos históricamente, junto con el promedio consumido de yerba por habitante. Es importante
tener en cuenta tanto las provincias actualizadas como las que no fueron actualizadas.}
procedure actualizar (var m:maestro; var d:detalles);
var
	i:integer;
	min:regD;
	regM:regM;
	regD:regD;
	vr:vec;
begin
	reset (m);
	for i:= 1 to x do begin
		reset (d[i]);
		leer (d[i],vr[i]);
	end;
	minimo (d,vr,min)
	while (min.codP <> v_a ) do begin
		read(a,regM);
		while (regM.codL = min.codL) do begin
			regm.cantTotalHis:= regm.cantTotalHis + min.cantK;
			minimo (d,vr,min);
		end;
		if (regm.cantTotalHis > 10000) then begin
			writeln ('la provincia ', regm.nombre, 'con codigo' , regm.codL, ' supera los 10.000 kg historicamente');
			writeln ('el promedio por persona es de: ', 1*regm.cantTotalhHis/regm.cantH);
		end;
		seek (m,filepos (m)-1);
		write (m,regm);
	end;
	close (m);
	for i:=1 to x do begin
		close (d[i]);
	end;
end;

BEGIN
	
	
END.

