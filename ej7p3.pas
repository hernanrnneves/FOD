{
Se cuenta con un archivo que almacena información sobre especies de aves en vía
de extinción, para ello se almacena: código, nombre de la especie, familia de ave,
descripción y zona geográfica. El archivo no está ordenado por ningún criterio. Realice
un programa que permita borrar especies de aves extintas. Este programa debe
disponer de dos procedimientos:
a.​ Un procedimiento que dada una especie de ave (su código) marque la misma
como borrada (en caso de querer borrar múltiples especies de aves, se podría
invocar este procedimiento repetidamente).
b.​ Un procedimiento que compacte el archivo, quitando definitivamente las
especies de aves marcadas como borradas. Para quitar los registros se deberá
copiar el último registro del archivo en la posición del registro a borrar y luego
eliminar del archivo el último registro de forma tal de evitar registros duplicados.
i.​ Implemente una variante de este procedimiento de compactación del
archivo (baja física) donde el archivo se trunque una sola vez. 
   
}
program untitled;
const
baja= -1;
v_a=999;
type 
aves=record
	cod:integer;
	nombre,familia,desc,zona:string;
end;
archivo:file of aves;

procedure baja_logica (var a:archivo; cod: integer)
var
ave:aves;
begin
	reset(a);
	leer (a, ave);
	while (ave.cod <> v_a) do begin
		if (ave.cod = cod) then begin
			ave.cod:=baja;
			seek(filepos(a)-1);
			write (a,ave);
		end;
		leer (a,ave);
	end;
close (a);
end;

procedure baja_fisica(var a: archivo; baja: integer);
var
  ave,avebaja: aves;
  posActual, posUltimo: integer;
begin
  reset(a);
  leer(a, ave);
  while (ave.cod <> v_a) do
  begin
    posActual := filepos(a) - 1;  // ya leíste el registro, así que retrocedés uno

    if (ave.cod = baja) then
    begin
      posUltimo := filesize(a) - 1;
      if (posActual <> posUltimo) then
      begin
        seek(a, posUltimo);
        read(a, ave);               // traés el último registro
        seek(a, posActual);         // vas a la posición del que querés borrar
        write(a, ave);              // lo sobreescribís
      end;
      seek(a, filesize(a) - 1);     // te posicionás al final
      truncate(a);                  // eliminás el último
    end;

    leer(a, ave);
  end;
  close(a);
end;

BEGIN
	
	
END.

