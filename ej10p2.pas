{
10 . Se necesita contabilizar los votos de las diferentes mesas electorales registradas por
provincia y localidad. Para ello, se posee un archivo con la siguiente información: código de
provincia, código de localidad, número de mesa y cantidad de votos en dicha mesa.
Presentar en pantalla un listado como se muestra a continuación:
Código de Provincia
Código de LocalidadTotal de Votos
......................................................
......................................................
Total de Votos Provincia: ____
Código de Provincia
Código de LocalidadTotal de Votos
......................................................
Total de Votos Provincia: ___
…………………………………………………………..
Total General de Votos: ___
NOTA: La información está ordenada por código de provincia y código de localidad.
}

program untitled;

mesa= record
	codP,codL, numMesa,cantV:integer;
end;
archivo: file of mesa;

procedure leer (var a:archivo; var d:mesa)
begin
	if (not eof(a))
		read (a,d);
	else
		d.codP:=v_a;
end;

procedure informar (var a:archivo);
var
	d:mesa;
	actcodL, actcodP:integer;
	totalVotos,totalProv,totalGeneral:integer;
begin
	reset (a);
	leer (a,d);
	totalGeneral:=0;
	while (d.codP <> V_a) do begin
		totalProv:=0;
		actCodP:=d.codP;
		writeln ('codiogo provincia', actcodP);
		while (actcodP = d.codP) do begin
			totalVotos:=0;
			actcodL:=d.codL;
			writeln ('codigo localidad ', actcodL);
			while (actcodP = d.codP) and (actcodL = d.codL) do begin
				totalvotos:=totalvotos + d.cantV;
				leer (a,d);
			end;
			write  (' total votos ', totalvotos);
			totalProv:=totalProv+totalVotos;
		end;
		writeln ('total votos provincia ', totalProv);
		totalGeneral:=totalGeneral+totalProv;
	end;
	writeln ('total general de votos ', totalGeneral);
	close (a);
end;
BEGIN
	
	
END.

