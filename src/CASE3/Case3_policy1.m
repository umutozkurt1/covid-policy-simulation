% Umut Özkurt
% Emircan Öztürk
clc
clear

%CASE 3 policy 1

coord = [];
for i = 1:200
    x = randi([-12,12]);
    y = randi([-12,12]);
    if size(coord,1) == 0
        coord = [coord;x,y];
    else
        while ismember([x,y],coord,"rows")
            x = randi([-12,12]);
            y = randi([-12,12]);
            
    
        end
        
        coord = [coord;x,y];
    
    end
    a = struct("x",x,"y",y);
    people(i) = [a];
end

for i = 1:200
    if i <= 60
        people(i).age = "<18";
    elseif i <= 180
        people(i).age = "18-65";
    else
        people(i).age = ">65";
    end
    people(i).is_dead = false;
    people(i).M = 0;
    people(i).is_healed = false;
    people(i).in_isolation = false;
    people(i).essential = false;
    people(i).mr_x = 25;
    people(i).mr_y = 25;
    qm = rand();
    if (people(i).age =="<18" || people(i).age =="18-65") && qm <0.6
        people(i).obey = 1;
    elseif people(i).age == ">65" && qm <0.8
        people(i).obey = 1;
    else
        people(i).obey = 0;
    end
end
l = randperm(120,6);
young = [];
for i = 1:200
    if people(i).age == "18-65"
        young = [i,young];
    end
end

for i = 1:6
    people(young(l(i))).essential = true;
end


k = randperm(200,10);
for i = 1:200
    if ismember(i,k)
        people(i).is_infected = true;
    else
        people(i).is_infected = false;
    end
end

initially_infected = [];
for i = 1:200
    
    if people(i).is_infected == 1
        initially_infected = [i,initially_infected];
    end
    
end

randomizer = randperm(10,5);

for i = randomizer
people(initially_infected(i)).in_isolation = true;


    
end


t = 0;
mr_start = 0;
mr_finished = 0;
mr_iter = 0;
after_mr_iter = 0;
while t<400
    rate = length(people([people.is_infected] == 1))/length(people([people.is_dead] == 0));
    if mr_finished == 0 && mr_start == 1 && rate<0.05
        mr_finished = 1;
        mr_start = 0;
        [people.mr_x] = deal(25);
        [people.mr_y] = deal(25);
    end
    
    if (rate <0.1 && mr_start == 0) || after_mr_iter>0 || (rate<0.05 && mr_start == 1)||(mr_finished == 1)

        if mr_finished == 1
            after_mr_iter = after_mr_iter + 1;

            if after_mr_iter == 10
                mr_finished = 0 ;
                after_mr_iter = 0;
            end
        end
        
    [x_new,y_new] = move_revised(people,true,3);
    x = num2cell(x_new);
    y = num2cell(y_new);  
    [people.x] = deal(x{:});
    [people.y] = deal(y{:});
    
    elseif (rate >= 0.1 && after_mr_iter == 0 && mr_iter <= 10) || (after_mr_iter == 0 && mr_start == 1 && rate >= 0.05 && mr_iter <= 10)
        people_restricted = people([people.age] == ">65");
        people_nonrestricted = people([people.age] ~= ">65");
        [x_nonrestricted,y_nonrestricted] = move_revised(people_nonrestricted,true,3);
        x_nonres = num2cell(x_nonrestricted);
        y_nonres = num2cell(y_nonrestricted);
        [people_nonrestricted.x] = deal(x_nonres{:});
        [people_nonrestricted.y] = deal(y_nonres{:});
        mr_start = 1;
        for i=1:length(people_restricted)
            if people_restricted(i).mr_x == 25
                people_restricted(i).mr_x = people_restricted(i).x;
                people_restricted(i).mr_y = people_restricted(i).y;
            end
        end
        for i=1:length(people_restricted)
            if people_restricted(i).obey == 1 && people_restricted(i).essential == 0
                possible_cells = [people_restricted(i).mr_x,people_restricted(i).mr_y];
                    if (people_restricted(i).mr_x + 1) <= 12 && (people_restricted(i).mr_y + 1) <= 12
                        possible_cells = [possible_cells;people_restricted(i).mr_x+1,people_restricted(i).mr_y+1];
                    end
                    if (people_restricted(i).mr_x + 1) <= 12
                        possible_cells = [possible_cells;people_restricted(i).mr_x+1,people_restricted(i).mr_y];
                    end
                    if (people_restricted(i).y + 1) <= 12
                        possible_cells = [possible_cells;people_restricted(i).mr_x,people_restricted(i).mr_y+1];
                    end
                    if (people_restricted(i).mr_x - 1) >= -12 && (people_restricted(i).mr_y + 1) <= 12
                        possible_cells = [possible_cells;people_restricted(i).mr_x-1,people_restricted(i).mr_y+1];
                    end
                    if (people_restricted(i).mr_x - 1) >= -12
                      possible_cells = [possible_cells;people_restricted(i).mr_x-1,people_restricted(i).mr_y];
                    end
                    if (people_restricted(i).mr_y - 1) >= -12
                        possible_cells = [possible_cells;people_restricted(i).mr_x,people_restricted(i).mr_y-1];
                    end
                    if (people_restricted(i).mr_x + 1) <= 12 && (people_restricted(i).mr_y - 1) >= -12
                        possible_cells = [possible_cells;people_restricted(i).mr_x+1,people_restricted(i).mr_y-1];
                    end
                    if (people_restricted(i).mr_x - 1) >= -12 && (people_restricted(i).mr_y - 1) >= -12
                        possible_cells = [possible_cells;people_restricted(i).mr_x-1,people_restricted(i).mr_y-1];
                    end
                    randomizer = randi(length(possible_cells));
                    
                    people_restricted(i).x = possible_cells(randomizer,1);
                    people_restricted(i).y = possible_cells(randomizer,2);
            else

                    [x_new,y_new] = move_revised(people_restricted(i),true,3);
                    x = num2cell(x_new);
                    y = num2cell(y_new);  
                    [people_restricted(i).x] = deal(x{:});
                    [people_restricted(i).y] = deal(y{:});

                
                
            end
        end
        people = [people_nonrestricted, people_restricted];
        mr_iter = mr_iter + 1;
        if mr_iter == 10
            mr_finished = 1;
            [people.mr_x] = deal(25);
            [people.mr_y] = deal(25);
            mr_start = 0;
            mr_iter = 0;

        end
    end
    infected_index  = [people.is_infected] == 1;
    new_M = num2cell([people(infected_index).M] + 1);
    [people(infected_index).M] = new_M{:};

    for i = 1:200
        if people(i).M == 15
            q = rand();
            if q < 0.05
                people(i).is_dead = 1;
                people(i).is_infected = 0;
                people(i).M = 0;
                
            else
                people(i).M = 0;
                people(i).is_healed = 1;
                people(i).is_infected = 0;
                people(i).in_isolation = 0;
            end
        end
    end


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
    
    
    t = t +1;
    data(t) = length(people([people.is_infected] == 1));
end

plot(data)








