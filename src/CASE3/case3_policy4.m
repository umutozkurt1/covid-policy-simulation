% Umut Özkurt
% Emircan Öztürk
clc
clear

% CASE 3 policy 4

% --- initialize grid and population positions ---
coord = [];
for i = 1:200
    x = randi([-12,12]);
    y = randi([-12,12]);
    if isempty(coord)
        coord = [coord; x, y];
    else
        while ismember([x,y], coord, 'rows')
            x = randi([-12,12]);
            y = randi([-12,12]);
        end
        coord = [coord; x, y];
    end
    people(i) = struct('x', x, 'y', y);
end

% --- assign attributes ---
for i = 1:200
    if i <= 60
        people(i).age = '<18';
    elseif i <= 180
        people(i).age = '18-65';
    else
        people(i).age = '>65';
    end
    people(i).is_dead = false;
    people(i).M = 0;
    people(i).is_healed = false;
    people(i).in_isolation = false;
    people(i).essential = false;
    people(i).mr_x = 25;
    people(i).mr_y = 25;
    qm = rand();
    if (strcmp(people(i).age,'<18') || strcmp(people(i).age,'18-65')) && qm < 0.6
        people(i).obey = 1;
    elseif strcmp(people(i).age,'>65') && qm < 0.8
        people(i).obey = 1;
    else
        people(i).obey = 0;
    end
end

% designate 5% essential among age 18-65
l = randperm(120,6);
young = find(strcmp({people.age}, '18-65'));
for idx = 1:6
    people( young(l(idx)) ).essential = true;
end

% initial infections and isolation
k = randperm(200,10);
for i = 1:200
    people(i).is_infected = ismember(i, k);
end
initially_infected = find([people.is_infected]);
randomizer = randperm(length(initially_infected),5);
for idx = randomizer
    people(initially_infected(idx)).in_isolation = true;
end

% simulation variables
t = 0;
state = 'idle';
mr_iter = 0;
mr_len = 0;
data = zeros(1,400);

while t < 400
    % compute current infection rate
    alive_idx = ~[people.is_dead];
    rate = sum([people.is_infected]) / sum(alive_idx);
    if  strcmp(state,'idle') && rate>0.2
         state = 'P1'; mr_iter = 0; mr_len = 10;
    end

    switch state
        case 'idle'

            % during idle, no mobility restriction
            [x,y] = move_revised(people, true,3);
            for i = 1:200; people(i).x = x(i); people(i).y = y(i); end
        
        case 'P1'   % Policy 1: restrict age >65
            % move nonrestricted
            nonres = ~strcmp({people.age}, '>65');
            [x_nr,y_nr] = move_revised(people(nonres), true,3);
            idx_nr = find(nonres);
            for j = 1:length(idx_nr)
                people(idx_nr(j)).x = x_nr(j);
                people(idx_nr(j)).y = y_nr(j);
            end
            % move restricted (>65) within home radius
            res_idx = find(strcmp({people.age}, '>65'));
            for j = res_idx
                if people(j).obey && ~people(j).essential
                    % simple neighbor stay-in-cell for up to one-step moves
                    people(j).x = people(j).mr_x;
                    people(j).y = people(j).mr_y;
                else
                    [x0,y0] = move_revised(people(j), true,3);
                    people(j).x = x0; people(j).y = y0;
                end
            end
            mr_iter = mr_iter + 1;
            if mr_iter >= mr_len
                if rate < 0.15
                    state = 'P1b'; mr_iter = 0; mr_len = 10;
                else
                    state = 'P2'; mr_iter = 0; mr_len = 10;
                end
            end
        
        case 'P1b'  % extended Policy 1
            % same as P1
            % (could refactor but repeated for clarity)
            nonres = ~strcmp({people.age}, '>65');
            [x_nr,y_nr] = move_revised(people(nonres), true,3);
            idx_nr = find(nonres);
            for j = 1:length(idx_nr)
                people(idx_nr(j)).x = x_nr(j);
                people(idx_nr(j)).y = y_nr(j);
            end
            res_idx = find(strcmp({people.age}, '>65'));
            for j = res_idx
                if people(j).obey && ~people(j).essential
                    people(j).x = people(j).mr_x;
                    people(j).y = people(j).mr_y;
                else
                    [x0,y0] = move_revised(people(j), true,3);
                    people(j).x = x0; people(j).y = y0;
                end
            end
            mr_iter = mr_iter + 1;
            if mr_iter >= mr_len
                state = 'gap1'; mr_iter = 0; mr_len = 10;
            end
        
        case 'gap1' % no mobility restriction
            [x,y] = move_revised(people, true,3);
            for i = 1:200; people(i).x = x(i); people(i).y = y(i); end
            mr_iter = mr_iter + 1;
            if mr_iter >= mr_len
                state = 'P2'; mr_iter = 0; mr_len = 10;
            end
        
        case 'P2'   % Policy 2: restrict age <18 and >65
            % move nonrestricted (18-65 essential and nonessential)
            nonres = strcmp({people.age}, '18-65');
            [x_nr,y_nr] = move_revised(people(nonres), true,3);
            idx_nr = find(nonres);
            for j = 1:length(idx_nr)
                people(idx_nr(j)).x = x_nr(j);
                people(idx_nr(j)).y = y_nr(j);
            end
            % restricted indices
            res_idx = find(~nonres);
            for j = res_idx
                if people(j).obey && ~people(j).essential
                    people(j).x = people(j).mr_x;
                    people(j).y = people(j).mr_y;
                else
                    [x0,y0] = move_revised(people(j), true,3);
                    people(j).x = x0; people(j).y = y0;
                end
            end
            mr_iter = mr_iter + 1;
            if mr_iter >= mr_len
                if rate < 0.15
                    state = 'gap2'; mr_iter = 0; mr_len = 10;
                else
                    state = 'P3'; mr_iter = 0; mr_len = 10;
                end
            end
        
        case 'gap2'
            [x,y] = move_revised(people, true,3);
            for i = 1:200; people(i).x = x(i); people(i).y = y(i); end
            mr_iter = mr_iter + 1;
            if mr_iter >= mr_len
                if rate > 0.2
                    state = 'P1'; mr_iter = 0; mr_len = 10;
                elseif rate >= 0.1
                    state = 'P2'; mr_iter = 0; mr_len = 10;
                else
                    state = 'idle'; mr_iter = 0; mr_len = 0;
                end
        
            end
        case 'P3'   % Policy 3: restrict entire population
            % everyone stays in their mr_x,mr_y or moves if not obey/isolation
            for j = 1:200
                if people(j).obey && ~people(j).essential
                    people(j).x = people(j).mr_x;
                    people(j).y = people(j).mr_y;
                else
                    [x0,y0] = move_revised(people(j), true,3);
                    people(j).x = x0; people(j).y = y0;
                end
            end
            mr_iter = mr_iter + 1;
            if mr_iter >= mr_len
                state = 'gap3'; mr_iter = 0; mr_len = 10;
            end
        
        case 'gap3'
            [x,y] = move_revised(people, true,3);
            for i = 1:200; people(i).x = x(i); people(i).y = y(i); end
            mr_iter = mr_iter + 1;
            if mr_iter >= mr_len
                % decide next cycle
                if rate > 0.2
                    state = 'P1'; mr_iter = 0; mr_len = 10;
                elseif rate >= 0.1
                    state = 'P2'; mr_iter = 0; mr_len = 10;
                else
                    state = 'idle'; mr_iter = 0; mr_len = 0;
                end
            end
    end
    
    % --- update infection, healing, and death ---
    infected_idx = find([people.is_infected]);
    for idx = infected_idx
        people(idx).M = people(idx).M + 1;
        if people(idx).M >= 15
            if rand() < 0.05
                people(idx).is_dead = true;
            else
                people(idx).is_healed = true;
            end
            people(idx).is_infected = false;
            people(idx).in_isolation = false;
            people(idx).M = 0;
        end
    end
    % transmission
      for i=1:200
        for j=1:200
            if people(i).x == people(j).x && people(i).y == people(j).y && people(i).is_infected == 1 && people(j).is_infected == 0 && people(j).is_dead == 0 && people(j).is_healed == 0
                r = rand();
                if r < 0.5
                    people(j).is_infected = 1;
                    if people(j).is_infected == 1
                        qs = rand();
                        if qs < 0.5
                            people(j).in_isolation = 1;
                        end
                    end
                end
            end
        end
     end
    
    t = t + 1;
    data(t) = sum([people.is_infected]);
end

plot(data)
