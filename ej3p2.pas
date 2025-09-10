{
A partir de información sobre la alfabetización en la Argentina, se necesita actualizar un
archivo que contiene los siguientes datos: nombre de provincia, cantidad de personas
alfabetizadas y total de encuestados. Se reciben dos archivos detalle provenientes de dos
agencias de censo diferentes, dichos archivos contienen: nombre de la provincia, código de
localidad, cantidad de alfabetizados y cantidad de encuestados. Se pide realizar los módulos
necesarios para actualizar el archivo maestro a partir de los dos archivos detalle.
NOTA: Los archivos están ordenados por nombre de provincia y en los archivos detalle
pueden venir 0, 1 ó más registros por cada provincia.
   
}


program untitled;
const 
v_a=999;

type 
regM= record
	nombre:string;
	cant,total:integer;
end;

redD= record
	nombre:integer;
	cod, cantA,cantE:integer;
end;

detalle: file of regD;
maestro: file of regM;

procedure minimo (var d1:detalle;var d2:detalle; var min1:regD; var min2: regD; var return:regD)
begin
	if (not EOF (d1) or (not EOF (d2))) then begin
		if (min1.nombre <= min2.nombre) then begin
			return := min1;
			leer (d1,min1);
		else  
			return :=min2;
			leer (d2,min2);
		end;
	end;
end;

procedure actualizar (var m:maestro; var d1:detalle; var d2:detalle)
var
	reg1,reg2, min:regD;
	regm:regM;

begin
	reset (m);
	reset(d1);
	reset (d2);
	leer (d1,reg1);
	leer (d2,reg2);
	minimo (d1,d2,reg1,reg2,min);
	while (min <> v_a) do begin
		read(m,regm);
		while (regm.nombre = min.nombre) do begin
			regm.cant:=regm.cant+ min.cantA;
			regm.total:= regm.total+ min.cantE;
			minimo (d1,d2,reg1,reg2,min);
		end;
	seek(m, filepos (m)-1);
	write(m,regm);
	
	end;
	close (m);
	close (d1);
	close (d2);
end;

BEGIN
	
	
END.

