{Definir un programa que genere un archivo con registros de longitud fija conteniendo
información de asistentes a un congreso a partir de la información obtenida por
teclado. Se deberá almacenar la siguiente información: nro de asistente, apellido y
nombre, email, teléfono y D.N.I. Implementar un procedimiento que, a partir del
archivo de datos generado, elimine de forma lógica todos los asistentes con nro de
asistente inferior a 1000.
Para ello se podrá utilizar algún carácter especial situándolo delante de algún campo
String a su elección. Ejemplo: ‘@Saldaño’.}

program Hello;
const
v_a= 9999;
type
asistente= record
    nro,tel,dni:integer;
    nombre, mail:String;
end;
    archivo:file of asistente;

procedure leer (a:archivo; var asi:asistente)
begin
if (eof(a)) then 
	asi.nro=v_a;
else
	read(a, asi);

end;


procedure cargaryleer(var a:archivo)
var
asi:asistente;
begin
assign(a, 'archivo');
rewrite(a);
while (asi.nro <> -1)
begin
    read(asi.nro);
    read(asi.nombre);
    read(asi.mail);
    read(asi.tel);read(asi.dni);
    write (a,asi);
end;
close(a);
end;

procedure baja_logica(var a:archivo)
var
asi:asistente
begin
reset (a);
leer (a,asi)
while (asi.nro <> v_a) do begin
    if (asi.nro > 1000) then begin	
		asi.nombre= @;
		seek(a,filePos(a)-1)
		write(a, asi);
	end;
	leer (a,asi);
end;





begin



end.
