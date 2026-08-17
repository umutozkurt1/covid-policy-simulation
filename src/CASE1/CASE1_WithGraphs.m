% Umut Özkurt
% Emircan Öztürk
clc
clear

%CASE 1
data_infected = zeros(4,400);
data_dead = zeros(4,400);
data_healed = zeros(4,400);
data_neverinfected = [];
x_axis = [];
y_axis =[];

le = 1;
p = linspace(0.25,1,4);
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
        data_infected(le,t) = length(people([people.is_infected] == 1));
        data_dead(le,t) = length(people([people.is_dead] == 1));
        data_healed(le,t) = length(people([people.is_healed] == 1));
        x_axis(le,t) = length(people([people.is_dead] == 1 & [people.is_infected] == 0 & [people.in_isolation] == 1));
        y_axis(le,t) = length(people([people.is_dead] == 1 & [people.is_infected] == 0 & [people.in_isolation] == 0));
        end
    data_neverinfected(le) = length(people([people.is_healed] == 0 & [people.is_dead] == 0 & [people.is_infected] == 0));
    le = le + 1;
end

figure()
hold on
labels = cell(1,4);

for i = 1:4
    plot(data_infected(i,:),'LineWidth', 1.5)
    labels{i} = sprintf('Qs Probability %.2f', p(i));
end
legend(labels, 'Location','best');
xlabel('Time step');
ylabel('Number of infected people per day');
title('Infected People vs. Q_s probability');
grid on;


figure; 
hold on;

labels = cell(1,4);
for i = 1:4
    plot(data_dead(i,:), 'LineWidth', 1.5);
    labels{i} = sprintf('Qs Probability %.2f', p(i));
end

legend(labels, 'Location','best');
xlabel('Time step');
ylabel('Number of People Dead');
title('Deaths vs. Q_s probability');
grid on;



figure()
hold on
labels = cell(1,4);
for i = 1:4
    plot(data_healed(i,:),'LineWidth', 1.5)
    labels{i} = sprintf('Qs Probability %.2f', p(i));
end


legend(labels, 'Location','best');
xlabel('Time step');
ylabel('Number of People Healed');
title('Healed People vs. Q_s probability');
grid on;





figure;
hold on;

nProb = numel(p);                 
labels = cell(1,nProb);
h      = gobjects(1,nProb);       

for i = 1:nProb
    
    h(i) = plot(1:25, ...
                data_neverinfected(i) * ones(1,25), ...
                'LineWidth', 1.5);
    
    labels{i} = sprintf('Qs Probability %.2f', p(i));
end


legend(h, labels, 'Location','best');
xlabel('Time step');
ylabel('Number of People Never Infected');
title('Never Infected vs. Q_s Probability');
grid on;




figure()
hold on


for i = 1:4
    plot(x_axis(i,:), 'DisplayName', sprintf('Qs %.2f – isolated deaths',    p(i)), 'LineWidth',1.5);
    plot(y_axis(i,:), 'DisplayName', sprintf('Qs %.2f – non-isolated deaths',p(i)), 'LineWidth',1.5);
end

legend('show', 'Location','best');
xlabel('Time step');
ylabel('Count');
title('Isolated vs. Non-isolated over time');
grid on;




