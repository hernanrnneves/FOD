{Una plataforma digital organiza cada año una serie de eventos de sesiones musicales en vivo. Cada evento cuenta con múltiples presentaciones realizadas en distintas fechas, y un mismo artista puede participar varias veces en el mismo evento en un mismo año.

Se dispone de un archivo que contiene la información de cada presentación individual. Cada registro indica: el año del evento, el nombre del artista, el año en el que se realizó la presentación, el código del evento, el nombre del evento, la cantidad de “likes” recibidos durante esa presentación, la cantidad de “dislikes” recibidos, y el puntaje total del jurado en dicha presentación. El archivo está ordenado primero por año, luego por código de evento, y finalmente por código de artista.

Se solicita definir las estructuras de datos necesarias y escribir el módulo que reciba el archivo y genere por pantalla un conjunto de salidas con el siguiente formato de ejemplo:

Resumen de menor influencia por evento:
Año: 2022
Evento: nombreEvento1 (Código: códigoEvento1)
Artista: nombreArtista1 (Código: códigoArtista1)
Likes totales: total likes artista 1
Dislikes totales: total dislikes artista 1
Puntaje total del jurado: puntaje total artista 1

El artista nombreArtistaMenosInfluyente fue el menos influyente de nombreEvento1 del año 2022.

Evento: nombreEventoN (Código: códigoEventoN)
Durante el año 2022 se registraron “nroPresentaciones” de presentaciones de artistas.

Año: N
Resumen anterior para cada evento del año N
Durante el año N se registraron “nroPresentaciones” de presentaciones de artistas.

El promedio total de presentaciones por año es de: “promedioPresentacionesPorAño” presentaciones.

Nota:
El artista menos influyente del evento, es aquel con menor puntaje total del jurado acumulado. En caso de empate, se debe elegir el que haya recibido más dislikes, independientemente de la diferencia. En caso de que haya más de un empate, elegir cualquiera de los que tiene el menor puntaje total del jurado y la mayor cantidad de dislikes.}

program untitled;

type
  presentacion = record
    codA, annio, codE, likes, dislikes, puntaje: integer;
    nombreE, nombreA: string;
  end;

  archivo = file of presentacion;

procedure leer(var a: archivo; var dato: presentacion);
begin
  if not EOF(a) then
    read(a, dato)
  else
    dato.annio := 999;
end;

procedure procesar(var a: archivo);
var
  dato: presentacion;
  anioACT, EACT, AACT: integer;
  likes, dislikes, puntaje, diferencia: integer;
  menorPuntaje, mayorDislikes: integer;
  nombreMen: string;
  cantPres, cantP, totalAnios: integer;
  promedio: real;
begin
  reset(a);
  leer(a, dato);
  cantPres := 0;
  totalAnios := 0;

  while (dato.annio <> 999) do
  begin
    anioACT := dato.annio;
    writeln('Año: ', anioACT);
    cantP := 0;

    while (dato.annio = anioACT) do
    begin
      EACT := dato.codE;
      writeln('Evento: ', dato.nombreE, ' (Código: ', EACT, ')');
      menorPuntaje := 9999;
      mayorDislikes := -1;
      nombreMen := '';
      
      while (dato.annio = anioACT) and (dato.codE = EACT) do
      begin
        AACT := dato.codA;
        likes := 0;
        dislikes := 0;
        puntaje := 0;

        while (dato.annio = anioACT) and (dato.codE = EACT) and (dato.codA = AACT) do
        begin
          likes := likes + dato.likes;
          dislikes := dislikes + dato.dislikes;
          puntaje := puntaje + dato.puntaje;
          leer(a, dato);
        end;

        writeln('Artista: ', dato.nombreA, ' (Código: ', AACT, ')');
        writeln('Likes: ', likes, ' - Dislikes: ', dislikes, ' - Puntaje total: ', puntaje);

        if (puntaje < menorPuntaje) or ((puntaje = menorPuntaje) and (dislikes > mayorDislikes)) then
        begin
          menorPuntaje := puntaje;
          mayorDislikes := dislikes;
          nombreMen := dato.nombreA;
        end;
        cantP := cantP + 1;
      end;

      writeln('El artista menos influyente fue: ', nombreMen);
    end;

    writeln('Durante el año ', anioACT, ' se registraron ', cantP, ' presentaciones.');
    cantPres := cantPres + cantP;
    totalAnios := totalAnios + 1;
  end;

  if totalAnios > 0 then
  begin
    promedio := cantPres / totalAnios;
    writeln('El promedio total de presentaciones por año es de: ', promedio:0:2);
  end;

  close(a);
end;



BEGIN
	
	
END.

