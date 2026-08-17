% Umut Özkurt
% Emircan Öztürk
clc
clear

%CASE 1



p = linspace(0,1,5);
for H=p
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
    a = struct("x",x, "y",y, ...
           "age", "", ...
           "is_dead", false, ...
           "M", 0, ...
           "is_healed", false, ...
           "in_isolation", false, ...
           "is_infected", false);
    people(i) = a;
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
    while t<400
    
    [x_new,y_new] = move_revised(people,true,3);
    x = num2cell(x_new);
    y = num2cell(y_new);  
    [people.x] = deal(x{:});
    [people.y] = deal(y{:});
    
    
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
                            if qs < H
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
figure()
plot(data)
end







