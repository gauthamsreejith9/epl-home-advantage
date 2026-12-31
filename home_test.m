T = readtable('epl_matches.csv', 'TextType', 'string');

pre  = T.match_date < datetime(2020,6,1);
post = T.match_date > datetime(2021,5,23);
homeWin = T.result == "H";

n1 = sum(pre);   p1 = mean(homeWin(pre));
n2 = sum(post);  p2 = mean(homeWin(post));

p  = mean(homeWin(pre | post));
se = sqrt(p*(1-p)*(1/n1 + 1/n2));
z  = (p1 - p2) / se;
pValue = erfc(abs(z)/sqrt(2));

fprintf('Before: %.1f%%   After: %.1f%%\n', 100*p1, 100*p2)
fprintf('z = %.2f, p-value = %.3f\n', z, pValue)