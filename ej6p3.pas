{
6) Una cadena de tiendas de indumentaria posee un archivo maestro no ordenado con
la información correspondiente a las prendas que se encuentran a la venta. De cada
prenda
se
registra:
cod_prenda,
descripción,
colores,
tipo_prenda,
stock
y
precio_unitario. Ante un eventual cambio de temporada, se deben actualizar las
prendas a la venta. Para ello reciben un archivo conteniendo: cod_prenda de lasprendas que quedarán obsoletas. Deberá implementar un procedimiento que reciba
ambos archivos y realice la baja lógica de las prendas, para ello deberá modificar el
stock de la prenda correspondiente a valor negativo.
Adicionalmente, deberá implementar otro procedimiento que se encargue de
efectivizar las bajas lógicas que se realizaron sobre el archivo maestro con la
información de las prendas a la venta. Para ello se deberá utilizar una estructura
auxiliar (esto es, un archivo nuevo), en el cual se copien únicamente aquellas prendas
que no están marcadas como borradas. Al finalizar este proceso de compactación
del archivo, se deberá renombrar el archivo nuevo con el nombre del archivo maestro
original. 
}
program untitled;
const
v_a= 9999;
type
prenda = record
	cod,stock:integer;
	colores,tipo,descripcion:string;
	precio:real;
end;
archivo= file of prenda; // vale para maestro y para aux
cod_prenda=file of integer;

procedure leer (var a:integer; var r:prenda)
begin
	if (eof (a))then
		r.cod:=v_a;
	else
		read (a,r);
end;

procedure actualizar (var m:archivo; var c_p:cod_prenda)
var
 pos,c:integer;
begin
	reset (m);
	reset (c_p);
	leer (m,mae);
	leer (c_p, c);
	while (c <> v_a) do begin
		while (mae.cod <> v_a) then 
			leer (m,mae)
			if (mae.cod =c) then begin
				pos:=filepos(m)-1;
				mae.stock:=mae.stock*-1;
				seek (m, pos);
				write (m, mae)
				seek (m,0);
		end;
		leer (c_p,c);
	end;
close (m);
close (c_p);
end;

procedure actualizar_aux (var m:archivo; var aux:archivo)
var
mae:prenda;
begin
	assign (aux,'aux');
	rewrite (aux);
	reset(m);
	leer (m,mae);
	while (mae.cod <>v_a) do begin
		if (mae.stock > 0) then
			write (aux,mae);
		leer (m,mae);
	end;
	rename (aux,'nuevo archivo maestro');
	close(m);
	close (aux);
end;

BEGIN
	
	
END.

