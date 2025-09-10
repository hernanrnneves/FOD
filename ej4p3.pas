program untitled;


type
​​ ​
reg_flor = record
	nombre: String[45];
	codigo: integer;
end;

tArchFlores = file of reg_flor;

procedure agregarFlor (var a:tarchflores;nombre:string; codigo:integer)
var
cabecera,info, libre:reg_flor;
pos:integer;
begin
reset (a);
read (a,cabecera);
info.nombre:=nombre;
info.codigo:=codigo;
if (cabecera.cod = 0) then begin
	seek (a, filesize(a));
	write (a,info);
else
	// si hay espacio libre lo uso
	pos:=cabecera*-1;
	seek (a, pos);
	read (a,libre);
	seek (a, pos);
	write (a,info);
	// actualizo cabecera
	
	seek (a,0);
	read (a, libre.codigo);
end;
close (a);
end;

procedure imprimir (var a:tarchflores)
var 
f:reg_flor;
begin
reset (a);
read (a,f); // leo cabecera para no imprimir basura
	while not eof (a) do begin
		read (a,f);
		if (f > 0) then
			writeln (f.nombre,f.codigo);
	end;

end;
procedure eliminarFlor (var a: tArchFlores; flor:reg_flor);
var 
pos:integer;
info, cabecera:reg_flor;
begin
reset (a);
read (a, cabecera);
while (not EOF (a) and info <> flor) do begin
	read (a, info);
end;
if (not EOF (a) and info = flor) then begin
	 pos:=filepos(a)-1;
     seek(a,pos);
     write(a,cabecera);
     seek(a,0);
     f.codigo:= pos* -1;
     write(a,f);
end;
close (a);
end;
BEGIN
	
	
END.

