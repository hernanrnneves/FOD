{
12.​ La empresa de software ‘X’ posee un servidor web donde se encuentra alojado el sitio web
de la organización. En dicho servidor, se almacenan en un archivo todos los accesos que se
realizan al sitio. La información que se almacena en el archivo es la siguiente: año, mes, día,
idUsuario y tiempo de acceso al sitio de la organización. El archivo se encuentra ordenado
por los siguientes criterios: año, mes, día e idUsuario.
Se debe realizar un procedimiento que genere un informe en pantalla, para ello se indicará
el año calendario sobre el cual debe realizar el informe.
Se deberá tener en cuenta las siguientes aclaraciones:
●​ El año sobre el cual realizará el informe de accesos debe leerse desde el teclado.
●​ El año puede no existir en el archivo, en tal caso, debe informarse en pantalla “año
no encontrado”.
●​ Debe definir las estructuras de datos necesarias.
●​ El recorrido del archivo debe realizarse una única vez procesando sólo la información
necesaria
   
}


program informeAccesos;

const
  valor_alto = 9999;

type
  servidor = record
    anio, mes, dia, id, tiempo: integer;
  end;

  archivo = file of servidor;

procedure leer(var a: archivo; var r: servidor);
begin
  if not eof(a) then
    read(a, r)
  else
    r.anio := valor_alto;
end;

procedure informar(var a: archivo);
var
  r: servidor;
  anioBuscado, anioACT, mesACT, diaACT, idACT: integer;
  tiempoAnio, tiempoMes, tiempoDia, tiempoUsuario: integer;
begin
  write('Ingrese el año a informar: ');
  readln(anioBuscado);

  reset(a);
  leer(a, r);

  // Buscar primer registro del año pedido
  while (r.anio <> valor_alto) and (r.anio < anioBuscado) do
    leer(a, r);

  if r.anio <> anioBuscado then begin 
    writeln('Año no encontrado');
  end
  else  begin
		  writeln('Año: ', anioBuscado);
		  tiempoAnio := 0;
		  while (r.anio = anioBuscado) do begin
			mesACT := r.mes;
			writeln('Mes: ', mesACT);
			tiempoMes := 0;

			while (r.anio = anioBuscado) and (r.mes = mesACT) do begin
			  diaACT := r.dia;
			  writeln('  Día: ', diaACT);
			  tiempoDia := 0;
			  while (r.anio = anioBuscado) and (r.mes = mesACT) and (r.dia = diaACT) do begin
				idACT := r.id;
				tiempoUsuario := 0;
				while (r.anio = anioBuscado) and (r.mes = mesACT) and (r.dia = diaACT) and (r.id = idACT) do begin
				  tiempoUsuario := tiempoUsuario + r.tiempo;
				  leer(a, r);
				end;

				writeln('    idUsuario ', idACT, ' Tiempo total de acceso en el día ', diaACT, ' mes ', mesACT, ': ', tiempoUsuario);
				tiempoDia := tiempoDia + tiempoUsuario;
			  end;

			  writeln('  Tiempo total acceso día ', diaACT, ' mes ', mesACT, ': ', tiempoDia);
			  writeln('  -------------');
			  tiempoMes := tiempoMes + tiempoDia;
			end;

			writeln('Total tiempo de acceso mes ', mesACT, ': ', tiempoMes);
			writeln('-----');
			tiempoAnio := tiempoAnio + tiempoMes;
		  end;

		  writeln('Total tiempo de acceso año ', anioBuscado, ': ', tiempoAnio);
  end;
  close(a);
end;

BEGIN
	
	
END.

