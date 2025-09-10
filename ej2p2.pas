{
2.​ El encargado de ventas de un negocio de productos de limpieza desea administrar el stock
de los productos que vende. Para ello, genera un archivo maestro donde figuran todos los
productos que comercializa. De cada producto se maneja la siguiente información: código de
producto, nombre comercial, precio de venta, stock actual y stock mínimo. Diariamente se
genera un archivo detalle donde se registran todas las ventas de productos realizadas. De
cada venta se registran: código de producto y cantidad de unidades vendidas. Se pide
realizar un programa con opciones para:
a.​ Actualizar el archivo maestro con el archivo detalle, sabiendo que:
●​ Ambos archivos están ordenados por código de producto.
●​ Cada registro del maestro puede ser actualizado por 0, 1 ó más registros del
archivo detalle.
●​ El archivo detalle sólo contiene registros que están en el archivo maestro.
b.​ Listar en un archivo de texto llamado “stock_minimo.txt” aquellos productos cuyo
stock actual esté por debajo del stock mínimo permitido.
   
}


program untitled;
const 
v_a=999;
type

regM= record
	codP,  precio, stockA, stockM:integer;
	nombre:string;
end;

regD= record
	codP, cantV=integer;
end;

detalle = file of regD;
maestro = file of regM;

procedure leer (var a:detalle; var dato:regd)
begin
	if (not EOF (a))
		read(a,dato)
	else
		dato.codP=v_a;
end;

procedure actualizar (var m:maestro; var d:detalle; vat t:text)
var
rd:regD;
rm:regM;

begin
	reset (m); reset (d); rewrite(t);
	leer (d,rd);
	read (m,rm);
	while (rd.codP<> v_a) do begin
		if (rd.codP = rm.codP) then begin
			rm.stockA:= rm.stockA - rd.cantV;	
			leer (d,rd);
		end;
		seek (m,filePos(m)-1)
		write (m,rm);
		if (rm.stockA < rm.stockM) then begin
			writeln (t,rm.nombre);
		end;
	read (m,rm);
	end;
	close(m); close(d); close(t);

end;

BEGIN
	
	
END.

