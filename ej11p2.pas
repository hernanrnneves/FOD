{
11.​ Se tiene información en un archivo de las horas extras realizadas por los empleados de una
empresa en un mes. Para cada empleado se tiene la siguiente información: departamento,
división, número de empleado, categoría y cantidad de horas extras realizadas por el
empleado. Se sabe que el archivo se encuentra ordenado por departamento, luego por
división y, por último, por número de empleado. Presentar en pantalla un listado con el
siguiente formato:
Departamento
División
​
Número de Empleado
Total de Hs. Importe a cobrar
.........................
.........................
Total de horas división: ____
Monto total por división: ____División
.................
Total horas departamento: ____
Monto total departamento: ____
Para obtener el valor de la hora se debe cargar un arreglo desde un archivo de texto al
iniciar el programa con el valor de la hora extra para cada categoría. La categoría varía
de 1 a 15. En el archivo de texto debe haber una línea para cada categoría con el número
de categoría y el valor de la hora, pero el arreglo debe ser de valores de horas, con la
posición del valor coincidente con el número de categoría.
}


program untitled;
const 
v_a='zzz';
type
extras= record
	departamento:string;
	division, num,categoria,cant:integer;
end;
archivo= file of extras;
vector =array [1..15] of integer;

procedure leer (var a:archivo; var dato:extras);
begin
	if (not eof(a)) then
		read(a,dato);
	else
		dato.departamento:=v_a;

end;

procedure informar (var a:archivo; var horas:text; var v:vector);
var
	e:extras;
	depACT:string;
	numACT,divACT:integer;
	totalHoras,importe, totalHorasDivision,montoTotaldivision,totalHorasDepartamento,montoTotalDepartamento:integer;
begin
	cargarHoras(horas,vector); // esto podria hacerlo afuera y cargarlo en el main y pasar ya el vector cargado como parametro y listo
	reset (a);
	leer (a, e); 
	while (e.departamento <> v_a) do begin
		totalHorasDepartamento:=0;
		montoTotalDepartamento:=0;
		writeln ('departamento');
		depACT:=e.departamento;
		while (depACT = e.departamento) do begin
			writeln ('division');
			montoTotalDivision:=0;
			totalHorasDivision:=0;
			divACt:=e.division;
			while (depACT = e.departamento and divACT = e.division) do begin
				writeln ('numero de empleado', e.num);
				totalHoras:=0;
				importe:=0;
				numACT:=e.num;
				while (depACT = e.departamento and divACT = e.division and numACT=e.num) do begin
					totalHoras:=totalHoras+e.cant;
					importe:=importe+ v[e.categoria] * e.cant;
					leer (a,e);
				end;
			writeln ('horas del empleado ', totalHoras, 'importe a cobrar ', importe)
			totalHorasDivision:=totalHorasDivision+totalHoras;
			montoTotalDivision:=montoTotalDivision + importe;
			end;
		writeln ('total de horas division ', totalHorasDivision);
		writeln ('monto total por division ', MontoTotalDivision);
		totalHorasDepartamento:=totalHorasDepartamentos+ totalHorasDivision;
		montoTotalDepartamento:=montoTotalDepartamento+montoTotalDivision;
	end;
	writeln ('total horas departamento', totalhorasDepartamento);
	writeln ('monto total departamento ', montoTotalDepartamento);
end;
close (a);
end;

procedure cargarHoras (var horas:text; var v:vector)
var
	e, i:integer;
begin
	reset (horas);
	for i:= 1 to 15 do begin
		read (horas,e);
		v[i]:=e;
	end;
	close(horas);
end;

BEGIN
	
	
END.

