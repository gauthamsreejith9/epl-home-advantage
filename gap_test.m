T = readtable('epl_matches.csv', 'TextType', 'string');

pre   = T.match_date < datetime(2020,6,1);
post  = T.match_date > datetime(2021,5,23);
covid = ~pre & ~post;
recent = T.match_date >= datetime(2013,7,1);   % for shots on target

names = ["Yellows", "Fouls", "Shots", "On target"];
gaps  = [T.home_yellows - T.away_yellows, ...
    T.home_fouls - T.away_fouls, ...
    T.home_shots - T.away_shots, ...
    T.home_shots_target - T.away_shots_target];

for i = 1:4
    use = true(height(T), 1);
    if i == 4, use = recent; end

    a = gaps(pre & use, i);
    for j = 1:2
        if j == 1
            b = gaps(covid, i);  label = "Covid";
        else
            b = gaps(post, i);   label = "After";
        end
        se = sqrt(var(a)/numel(a) + var(b)/numel(b));
        z  = (mean(b) - mean(a)) / se;
        p  = erfc(abs(z)/sqrt(2));
        fprintf('%-10s Before %6.2f  %s %6.2f  p = %.4f\n', ...
            names(i), mean(a), label, mean(b), p)
    end
end