{
Se cuenta con un archivo con información de las diferentes distribuciones de linux
existentes. De cada distribución se conoce: nombre, año de lanzamiento, número deversión del kernel, cantidad de desarrolladores y descripción. El nombre de las
distribuciones no puede repetirse. Este archivo debe ser mantenido realizando bajas
lógicas y utilizando la técnica de reutilización de espacio libre llamada lista invertida.
   a.​ BuscarDistribucion: módulo que recibe por parámetro el archivo, un
nombre de distribución y devuelve la posición dentro del archivo donde se
encuentra el registro correspondiente a la distribución dada (si existe) o
devuelve -1 en caso de que no exista..
b.​ AltaDistribucion: módulo que recibe como parámetro el archivo y el registro
que contiene los datos de una nueva distribución, y se encarga de agregar
la distribución al archivo reutilizando espacio disponible en caso de que
exista. (El control de unicidad lo debe realizar utilizando el módulo anterior).
En caso de que la distribución que se quiere agregar ya exista se debe
informar “ya existe la distribución”.
c.​ BajaDistribucion: módulo que recibe como parámetro el archivo y el
nombre de una distribución, y se encarga de dar de baja lógicamente la
distribución dada. Para marcar una distribución como borrada se debe
utilizar el campo cantidad de desarrolladores para mantener actualizada
la lista invertida. Para verificar que la distribución a borrar exista debe utilizar
el módulo BuscarDistribucion. En caso de no existir se debe informar
“Distribución no existente”.
}
program untitled;
type 
	distr=record
		nombre,descrip:string;
		anio, cant,version:integer;
	end;
archivo:file of distr;

function buscarDistribucion(var a :archivo; nombre:string) :integer;
var
l:distr;
ret:integer;
begin
ret:=-1;
reset (a);
leer (a,l);
leer (a,l);
	while (l.nombre <> v_a) and (l.nombre <> nombre) do begin
		leer (a,l);
	end;
	if (l.nombre = nombre) then
			ret:=filepos(a)-1;
close (a);
buscarDistribucion:=ret;
end;

procedure AltaDistribucion (var a: archivo; new:distr)
var
d,cabecera:distr; pos:integer;
begin
pos:= buscarDistribucion (a,new.nombre);
if (pos <> -1 ) then 
	writeln ('la distribucion ya existe...');
else
	begin
		if (cabecera.cant = 0) then begin
			seek (a,filesize (a));
			write (a,new);
		end;
		else begin
		      reset (a)
			  seek (a, cabecera.cant*-1);
			  read (a,cabecera);
			  seek (a, filepos -1)
			  write (a,new)
			  seek (a,0);
			  write (a,cabecera)
			  close (a);
		end;
	end;
end;

procedure bajaDistribucion (var a:archivo;name:string);
var
	pos:integer;
	cabecera, dato:distr;
begin
	pos:=buscarDistribucion(a, name);
	if (pos =-1) then begin
		writeln ('la distr ya no existe..');
	else
		reset (a);
		leer (a,cabecera);
		seek (a,pos);
		read (a,dato);
		seek(a,filepos-1);
		write(a, cabecera);
		


end;


BEGIN

	
END.

