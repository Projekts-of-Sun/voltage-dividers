input3=false ;
while ~input3
input1=false ;
while ~input1
prompt = "Geben Sie die Max Gesamtwiderstand: ";
m = input(prompt);

  % Überprüfen , ob die max Gesamtwiderstand eine gültige Zahl ist

if isempty(m) ||  m <= 0  
        disp('Ungültige Eingabe! Bitte geben Sie eine positive Zahl ein.'); 
else
    input1 = true;
end
end 


input2=false ;
while ~input2
    prompt = "Geben Sie die Min Gesamtwiderstand: ";
t = input(prompt); 

  % Überprüfen , ob die Min Gesamtwiderstand eine gültige Zahl ist

if isempty(t) ||  t <= 0  
        disp('Ungültige Eingabe! Bitte geben Sie eine positive Zahl ein.'); 
else
    input2 = true;
end
end 

  % Überprüfen , ob die Min und max Gesamtwiderstand eine gültige Zahl ist
  if m<t
    disp('Fehler : Rmax < Rmin ! ');
else

    input3 = true;

    end
end 

 % Erstellung der Widerstände in der Reihe 24      

Reihe24 = [];
N =24 ; 
format bank

f = zeros(1, N);
g = zeros(1, N) ;

for n = 0:(N-1)          
  if n==22
      f(n+1)= 8.2 ;
      g(n+1) = round(f(n+1), 1) ;
  else

if n >= 10 && n <= 16   
   f(n + 1) = 10.^(n/24) ;
   g(n+1) = round(f(n+1), 1)+0.1 ;
else
    f(n + 1) = 10.^(n/24) ;
      g(n+1) = round(f(n+1), 1);

end
end
g2(n+1) =g(n+1)*10^1 ;
g3(n+1) =g(n+1)*10^2 ;
g4(n+1) =g(n+1)*10^3 ;
g5(n+1) =g(n+1)*10^4 ;
g6(n+1) =g(n+1)*10^5 ;
g7(n+1) =g(n+1)*10^6 ;
end
Reihe24 = [Reihe24, g,g2,g3,g4,g5,g6,g7];   % Ganze Widerstände in der Reihe 24

validPairs = {};

for i = 1:length(Reihe24)
    for j = i:length(Reihe24)
        RL = Reihe24(i) + Reihe24(j);  % Berechnen  die Summe der Widrestands
        
        % Überprüfen , ob die Summe innerhalb der benutzerdefinierten Grenzen liegt
        if t < RL && RL < m
 
           validPairs{end+1}  =[Reihe24(i), Reihe24(j)];
           
        end
    end
end
  % Überprüfen , ob die Eingangsspannung und Ausgangsspannung eine gültige
  % Zahl sind 

input7= false ;
while ~input7
input5= false ;
while ~input5
prompt = "Geben Sie die Eingangsspannung : ";
Vi = input(prompt);  
if isempty(Vi) 
        disp('Ungültige Eingabe! Bitte geben Sie eine positive Zahl ein.'); 
else
    input5 = true;
end
end 
input6= false ;
while ~input6
prompt = "Geben Sie die Ausgangsspannung : ";
Va = input(prompt);
if isempty(Va)   
        disp('Ungültige Eingabe! Bitte geben Sie eine positive Zahl ein.'); 
else
    input6 = true;
end
end 
if Vi<Va 
    disp('Fehler : Vin < Vout !');
else
input7= true ;
end
end



validPairsAndErrors = {};


for k=1 : length(validPairs)     % Berechnung der Ausgangsspannugn : Vi*R2/(R1+R2)

    pair = validPairs{k};
    sum1 = pair(1) + pair(2);
    Rg = pair(2) / sum1;
    Va2 = Rg * Vi;
    Verror = (Va2 - Va)/Va ; % Berechnung der Fehler 
    validPairsAndErrors{end+1} = {pair, Verror};

end

% Sortieren alle Paare nach dem absoluten Wert von Verror in aufsteigender Reihenfolge

[~, sort1] = sort(abs(cellfun(@(x) x{2}, validPairsAndErrors)), 'ascend');
sortedPairs = validPairsAndErrors(sort1);

% Stimmen , wie viele Fehler angezeigt werden mussen 

final = min(3, length(sortedPairs));

% Anzeige der drei kleinsten Fehler und ihre entsprechenden Widierstände

disp('drei kleinste Fehlerwerte und ihre entsprechenden Widierstände:');
for i = 1:final
    pair = sortedPairs{i}{1};
    error_value = sortedPairs{i}{2};
    fprintf('Widierstände: [%.1f, %.1f], Spannung_Fehler: %.3f%%\n', pair(1), pair(2), error_value*100);
end
