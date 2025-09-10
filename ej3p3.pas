program untitled;
const 
v_a=9999;

type
novela=record
	cod,duracion,precio:integer;
	nombre,genero,director:string;
end;
archivo= file of novela;

procedure agregar(var arch: archivo; n:novela);
var
  cabecera, libre: novela;
  posLibre: integer;
  nombre:string;
begin
  reset(arch);
  read(arch, cabecera);  // leer la cabecera

  if cabecera.cod = 0 then begin
    // No hay espacio libre, agregamos al final
    seek(arch, filesize(arch));
    write(arch, n);
  end
  else begin
    // Hay posición libre, reutilizarla
    posLibre := cabecera.cod*-1;
    seek(arch, posLibre);
    read(arch, libre);          // leer el registro libre
    seek(arch, posLibre);
    write(arch, n);             // escribir el nuevo dato en esa posición
    
    // actualizar cabecera
    seek(arch, 0);
    write(arch, libre);
  end;
  close(arch);
end;

procedure cargar (var a:archivo)
var
n:novela;
nombre:string;
begin
    read (nombre);
	assing (arch, nombre);
	n.cod:=0;
	write (a,n);
	read(n.cod);
	while (n.cod <> 1000) do begin
		read (n.duracion);read (n.precio)
		read (n.director);read (n.genero);read (n.nombre)
		agregar (a,n);
		read (n.cod);
	end;
	close(a);
end;

procedure actualizar (cod:integer; n:novela; a:archivo)
l:novela;
begin
	reset (a);
	read (l,a);
	while (not EOF (a)) and (l.cod <> cod) do begin
		read (l,a);
	end;
	if (not EOF (a)) and(l.cod = cod) then begin
		seek (filepos(a) -1)
		write (n, a);
	end;

close (a)
end;

procedure baja (cod:integer; a:archivo)
cabecera,l:novela;
i:integer;
begin
reset (a);
read (cabecera, a);
read (l,a);
while (not EOF (a) and cod <> l.cod) do begin
	read (l,a );
end;
if (not EOF(a) and cod = l.cod) then begin
	  i:=l.cod;
	  l.cod:= cabecera.cod;
	  seek (filepos (a)-1);
	  write (a,l);
	  // actualizo la pos que ya encontre el archivo y despues actualizo cabecera
	  cabecera.cod:=l.cod*-1;
	  seek(a, 0);
      write(a, cabecera);
end;
close (a);
end;

procedure other_menu(num:integer; var a:archivo) 
var
  n:novela;
  i:integer;
begin
	if (num=1)begin
		read(n.cod);
		read (n.duracion);read (n.precio)
		read (n.director);read (n.genero);read (n.nombre)
		agregar (a,n);
	end else if (num=2) begin
		read (n.duracion);read (n.precio)
		read (n.director);read (n.genero);read (n.nombre)
		writeln ('ingrese el codigo para modificar');
		read(n.cod);
		actualizar (n.cod, n, a);
	end else if (num =3) begin
			write ('ingresar codigo a baja');
			read (i);
			baja (i, a);
	end;
end;

procedure listado (var a :archivo; var t:text)
var
l:novela;
begin
	assign (t, 'novelas.txt');
	reset (a);
	rewrite (t);
	while (not EOF (a)) do begin
		read (a, l);
		writeln(t, 'Código: ', l.cod, ', Nombre: ', l.nombre, ', Género: ', l.genero);
	end;

close(a);
close(t);

end;


var
num:integer;
a:archivo;
t:text; 
BEGIN
	read(num);
	case of num do begin
		1: cargar (a);
		2:writeln ('ingrese el 1 para una alta, un 2 para modificar daots, un 3 para eliminar un codigo');
		read(other_num);
		other_menu(num, a);
		3: listado (a, t);
	
END.

