% Umut Özkurt
% Emircan Öztürk

function [x,y] = move_revised(population,isolation_policy,step_num)

x = [population.x];
y = [population.y];

max_x_cor = (24) / 2;
min_x_cor = -1*((24) / 2);
max_y_cor = (24) / 2;
min_y_cor = -1*((24) / 2);


if isolation_policy == false
    for i = 1:length(population)
       if population(i).is_dead == 0
            if population(i).x == max_x_cor && population(i).y == max_y_cor
                step = randi([0,step_num]);
                t = randi(3);
        
                if t == 1
                    x(i) = x(i) - step;
        
        
                elseif t == 2
                    y(i) = y(i) - step;
        
                elseif t == 3
                    x(i) = x(i) - step;
                    y(i) = y(i) - step;
                end
            elseif population(i).x == max_x_cor && population(i).y == min_y_cor
                t = randi(3);
                step = randi([0,step_num]);
               
        
                if t == 1
                    y(i) = y(i) + step;
        
                elseif t == 2
                    x(i) = x(i) - step;
        
                elseif t == 3
                    x(i) = x(i) - step;
                    y(i) = y(i) + step;
                end
        
            elseif population(i).x == min_x_cor && population(i).y == min_y_cor
                t = randi(3);
                step = randi([0,step_num]);
                if t == 1
                    y(i) = y(i) + step;
        
                elseif t == 2
                    x(i) = x(i) + step;
        
                elseif t == 3
                    x(i) = x(i) + step;
                    y(i) = y(i) + step;
                end
        
            elseif population(i).x == min_x_cor && population(i).y == max_y_cor
                t = randi(3);
                step = randi([0,step_num]);
                if t == 1
                    y(i) = y(i) - step;
        
                elseif t == 2
                    x(i) = x(i) + step;
        
                elseif t == 3
                    x(i) = x(i) + step;
                    y(i) = y(i) - step;
                end
        
            elseif population(i).x == max_x_cor 
                t = randi(5);
                step = randi([0,step_num]);
                
                 if t == 1
                    if y(i) - min_y_cor <= step
                        y(i) = min_y_cor ;
                    else
                        y(i) = y(i) - step;
                    end
                 elseif t == 2 
                    if max_y_cor -y(i) <= step
                        y(i) = max_y_cor ;
                    else
                        y(i) = y(i) + step;
                    end
                
                elseif t == 3
                    x(i) = x(i) - step;
        
                 elseif t == 4
                     if y(i) - min_y_cor <= step
                        x(i) = x(i) - (y(i) - min_y_cor);
                        y(i) = min_y_cor;
                     else
                         x(i) = x(i) - step;
                         y(i) = y(i) - step;
                     end
                 elseif t == 5  
                     if max_y_cor  - y(i) <= step
                        x(i) = x(i) - (max_y_cor  - y(i));
                        y(i) = max_y_cor;
                     else
                         x(i) = x(i) - step;
                         y(i) = y(i) + step;
                     end
                 end
            elseif population(i).x == min_x_cor 
                t = randi(5);
                step = randi([0,step_num]);
                
                 if t == 1
                    if y(i) - min_y_cor <= step
                        y(i) = min_y_cor ;
                    else
                        y(i) = y(i) - step;
                    end
                 elseif t == 2 
                    if max_y_cor -y(i) <= step
                        y(i) = max_y_cor ;
                    else
                        y(i) = y(i) + step;
                    end
                
                elseif t == 3
                    x(i) = x(i) + step;
        
                 elseif t == 4
                     if y(i) - min_y_cor <= step
                        x(i) = x(i) + (y(i) - min_y_cor);
                        y(i) = min_y_cor;
                     else
                         x(i) = x(i) + step;
                         y(i) = y(i) - step;
                     end
                 elseif t == 5  
                     if max_y_cor  - y(i) <= step
                        x(i) = x(i) + (max_y_cor  - y(i));
                        y(i) = max_y_cor;
                     else
                         x(i) = x(i) + step;
                         y(i) = y(i) + step;
                     end
                 end
        
            elseif population(i).y == min_y_cor
                
                t = randi(5);
                step = randi([0,step_num]);
                
                 if t == 1
                    if x(i) - min_x_cor <= step
                        x(i) = min_x_cor ;
                    else
                        x(i) = x(i) - step;
                    end
                 elseif t == 2 
                    if max_x_cor -x(i) <= step
                        x(i) = max_x_cor ;
                    else
                        x(i) = x(i) + step;
                    end
                
                 elseif t == 3
                    y(i) = y(i) + step;
        
                 elseif t == 4
                     if x(i) - min_x_cor <= step
                        y(i) = y(i) + (x(i) - min_x_cor);
                        x(i) = min_x_cor;
                     else
                         x(i) = x(i) - step;
                         y(i) = y(i) + step;
                     end
                 elseif t == 5  
                     if max_x_cor  - x(i) <= step
                        y(i) = y(i) + (max_x_cor  - x(i));
                        x(i) = max_x_cor;
                     else
                         x(i) = x(i) + step;
                         y(i) = y(i) + step;
                     end
                 end
        
        
        
        
            elseif population(i).y == max_y_cor
                
                t = randi(5);
                step = randi([0,step_num]);
                
                 if t == 1
                    if x(i) - min_x_cor <= step
                        x(i) = min_x_cor ;
                    else
                        x(i) = x(i) - step;
                    end
                 elseif t == 2 
                    if max_x_cor -x(i) <= step
                        x(i) = max_x_cor ;
                    else
                        x(i) = x(i) + step;
                    end
                
                 elseif t == 3
                    y(i) = y(i) - step;
        
                 elseif t == 4
                     if x(i) - min_x_cor <= step
                        y(i) = y(i) - (x(i) - min_x_cor);
                        x(i) = min_x_cor;
                     else
                         x(i) = x(i) - step;
                         y(i) = y(i) - step;
                     end
                 elseif t == 5  
                     if max_x_cor  - x(i) <= step
                        y(i) = y(i) - (max_x_cor  - x(i));
                        x(i) = max_x_cor;
                     else
                         x(i) = x(i) + step;
                         y(i) = y(i) - step;
                     end
                 end
            else
                t = randi(8);
                step = randi([0,step_num]);
                
                if t == 1
                    if max_x_cor - x(i) <= step
                        x(i) = max_x_cor;
                    else 
                        x(i) = x(i) + step;
                    end
                elseif t == 2
                    if max_x_cor - x(i) <= step || max_y_cor - y(i) <= step
                        allow = min(max_x_cor - x(i),max_y_cor - y(i));
                        x(i) = x(i) + allow;
                        y(i) = y(i) + allow;
                    else
                        x(i) = x(i) + step;
                        y(i) = y(i) + step;
                    end
                elseif t == 3
                    if max_y_cor - y(i) <= step
                        y(i) = max_y_cor;
                    else 
                        y(i) = y(i) + step;
                    end
                elseif t == 4
                    if x(i) - min_x_cor <= step || max_y_cor - y(i) <= step
                        allow = min(x(i) - min_x_cor ,max_y_cor - y(i));
                        x(i) = x(i) - allow;
                        y(i) = y(i) + allow;
                    else
                        x(i) = x(i) - step;
                        y(i) = y(i) + step;
                    end
                elseif t == 5
                    if x(i) - min_x_cor <= step
                        x(i) = min_x_cor;
                    else 
                        x(i) = x(i) - step;
                    end
                elseif t == 6
                    if x(i) - min_x_cor <= step || y(i) - min_y_cor <= step
                        allow = min(x(i) - min_x_cor, y(i) - min_y_cor);
                        x(i) = x(i) - allow;
                        y(i) = y(i) - allow;
                    else
                        x(i) = x(i) - step;
                        y(i) = y(i) - step;
                    end
                elseif t == 7
                    if y(i) - min_y_cor <= step
                        y(i) = min_y_cor;
                    else 
                        y(i) = y(i) - step;
                    end
        
                elseif t == 8
                    if max_x_cor - x(i) <= step || y(i) - min_y_cor <= step
                        allow = min(max_x_cor - x(i), y(i) - min_y_cor);
                        x(i) = x(i) + allow;
                        y(i) = y(i) - allow;
                    else
                        x(i) = x(i) + step;
                        y(i) = y(i) - step;
                    end
        
                end
            end
       end
    end
elseif isolation_policy == true
    for i = 1:length(population)
       if population(i).is_dead == 0 && population(i).in_isolation == 0
            if population(i).x == max_x_cor && population(i).y == max_y_cor
                step = randi([0,step_num]);
                t = randi(3);
        
                if t == 1
                    x(i) = x(i) - step;
        
        
                elseif t == 2
                    y(i) = y(i) - step;
        
                elseif t == 3
                    x(i) = x(i) - step;
                    y(i) = y(i) - step;
                end
            elseif population(i).x == max_x_cor && population(i).y == min_y_cor
                t = randi(3);
                step = randi([0,step_num]);
               
        
                if t == 1
                    y(i) = y(i) + step;
        
                elseif t == 2
                    x(i) = x(i) - step;
        
                elseif t == 3
                    x(i) = x(i) - step;
                    y(i) = y(i) + step;
                end
        
            elseif population(i).x == min_x_cor && population(i).y == min_y_cor
                t = randi(3);
                step = randi([0,step_num]);
                if t == 1
                    y(i) = y(i) + step;
        
                elseif t == 2
                    x(i) = x(i) + step;
        
                elseif t == 3
                    x(i) = x(i) + step;
                    y(i) = y(i) + step;
                end
        
            elseif population(i).x == min_x_cor && population(i).y == max_y_cor
                t = randi(3);
                step = randi([0,step_num]);
                if t == 1
                    y(i) = y(i) - step;
        
                elseif t == 2
                    x(i) = x(i) + step;
        
                elseif t == 3
                    x(i) = x(i) + step;
                    y(i) = y(i) - step;
                end
        
            elseif population(i).x == max_x_cor 
                t = randi(5);
                step = randi([0,step_num]);
                
                 if t == 1
                    if y(i) - min_y_cor <= step
                        y(i) = min_y_cor ;
                    else
                        y(i) = y(i) - step;
                    end
                 elseif t == 2 
                    if max_y_cor -y(i) <= step
                        y(i) = max_y_cor ;
                    else
                        y(i) = y(i) + step;
                    end
                
                elseif t == 3
                    x(i) = x(i) - step;
        
                 elseif t == 4
                     if y(i) - min_y_cor <= step
                        x(i) = x(i) - (y(i) - min_y_cor);
                        y(i) = min_y_cor;
                     else
                         x(i) = x(i) - step;
                         y(i) = y(i) - step;
                     end
                 elseif t == 5  
                     if max_y_cor  - y(i) <= step
                        x(i) = x(i) - (max_y_cor  - y(i));
                        y(i) = max_y_cor;
                     else
                         x(i) = x(i) - step;
                         y(i) = y(i) + step;
                     end
                 end
            elseif population(i).x == min_x_cor 
                t = randi(5);
                step = randi([0,step_num]);
                
                 if t == 1
                    if y(i) - min_y_cor <= step
                        y(i) = min_y_cor ;
                    else
                        y(i) = y(i) - step;
                    end
                 elseif t == 2 
                    if max_y_cor -y(i) <= step
                        y(i) = max_y_cor ;
                    else
                        y(i) = y(i) + step;
                    end
                
                elseif t == 3
                    x(i) = x(i) + step;
        
                 elseif t == 4
                     if y(i) - min_y_cor <= step
                        x(i) = x(i) + (y(i) - min_y_cor);
                        y(i) = min_y_cor;
                     else
                         x(i) = x(i) + step;
                         y(i) = y(i) - step;
                     end
                 elseif t == 5  
                     if max_y_cor  - y(i) <= step
                        x(i) = x(i) + (max_y_cor  - y(i));
                        y(i) = max_y_cor;
                     else
                         x(i) = x(i) + step;
                         y(i) = y(i) + step;
                     end
                 end
        
            elseif population(i).y == min_y_cor
                
                t = randi(5);
                step = randi([0,step_num]);
                
                 if t == 1
                    if x(i) - min_x_cor <= step
                        x(i) = min_x_cor ;
                    else
                        x(i) = x(i) - step;
                    end
                 elseif t == 2 
                    if max_x_cor -x(i) <= step
                        x(i) = max_x_cor ;
                    else
                        x(i) = x(i) + step;
                    end
                
                 elseif t == 3
                    y(i) = y(i) + step;
        
                 elseif t == 4
                     if x(i) - min_x_cor <= step
                        y(i) = y(i) + (x(i) - min_x_cor);
                        x(i) = min_x_cor;
                     else
                         x(i) = x(i) - step;
                         y(i) = y(i) + step;
                     end
                 elseif t == 5  
                     if max_x_cor  - x(i) <= step
                        y(i) = y(i) + (max_x_cor  - x(i));
                        x(i) = max_x_cor;
                     else
                         x(i) = x(i) + step;
                         y(i) = y(i) + step;
                     end
                 end
        
        
        
        
            elseif population(i).y == max_y_cor
                
                t = randi(5);
                step = randi([0,step_num]);
                
                 if t == 1
                    if x(i) - min_x_cor <= step
                        x(i) = min_x_cor ;
                    else
                        x(i) = x(i) - step;
                    end
                 elseif t == 2 
                    if max_x_cor -x(i) <= step
                        x(i) = max_x_cor ;
                    else
                        x(i) = x(i) + step;
                    end
                
                 elseif t == 3
                    y(i) = y(i) - step;
        
                 elseif t == 4
                     if x(i) - min_x_cor <= step
                        y(i) = y(i) - (x(i) - min_x_cor);
                        x(i) = min_x_cor;
                     else
                         x(i) = x(i) - step;
                         y(i) = y(i) - step;
                     end
                 elseif t == 5  
                     if max_x_cor  - x(i) <= step
                        y(i) = y(i) - (max_x_cor  - x(i));
                        x(i) = max_x_cor;
                     else
                         x(i) = x(i) + step;
                         y(i) = y(i) - step;
                     end
                 end
            else
                t = randi(8);
                step = randi([0,step_num]);
                
                if t == 1
                    if max_x_cor - x(i) <= step
                        x(i) = max_x_cor;
                    else 
                        x(i) = x(i) + step;
                    end
                elseif t == 2
                    if max_x_cor - x(i) <= step || max_y_cor - y(i) <= step
                        allow = min(max_x_cor - x(i),max_y_cor - y(i));
                        x(i) = x(i) + allow;
                        y(i) = y(i) + allow;
                    else
                        x(i) = x(i) + step;
                        y(i) = y(i) + step;
                    end
                elseif t == 3
                    if max_y_cor - y(i) <= step
                        y(i) = max_y_cor;
                    else 
                        y(i) = y(i) + step;
                    end
                elseif t == 4
                    if x(i) - min_x_cor <= step || max_y_cor - y(i) <= step
                        allow = min(x(i) - min_x_cor ,max_y_cor - y(i));
                        x(i) = x(i) - allow;
                        y(i) = y(i) + allow;
                    else
                        x(i) = x(i) - step;
                        y(i) = y(i) + step;
                    end
                elseif t == 5
                    if x(i) - min_x_cor <= step
                        x(i) = min_x_cor;
                    else 
                        x(i) = x(i) - step;
                    end
                elseif t == 6
                    if x(i) - min_x_cor <= step || y(i) - min_y_cor <= step
                        allow = min(x(i) - min_x_cor, y(i) - min_y_cor);
                        x(i) = x(i) - allow;
                        y(i) = y(i) - allow;
                    else
                        x(i) = x(i) - step;
                        y(i) = y(i) - step;
                    end
                elseif t == 7
                    if y(i) - min_y_cor <= step
                        y(i) = min_y_cor;
                    else 
                        y(i) = y(i) - step;
                    end
        
                elseif t == 8
                    if max_x_cor - x(i) <= step || y(i) - min_y_cor <= step
                        allow = min(max_x_cor - x(i), y(i) - min_y_cor);
                        x(i) = x(i) + allow;
                        y(i) = y(i) - allow;
                    else
                        x(i) = x(i) + step;
                        y(i) = y(i) - step;
                    end
        
                end
            end
       
       else
           continue
           
       end
    end
end