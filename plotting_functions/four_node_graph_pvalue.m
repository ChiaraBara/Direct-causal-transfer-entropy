function out = four_node_graph_pvalue(h_matrix,p_matrix,sign_matrix,p_lim,name_nodes)

    FontSize = 11;
    delta = 0.1;

    MMeas = p_lim(2);
    norm_p = p_matrix/MMeas;
    weight_p = round(abs(log(norm_p)));
    
    col_p = cell(size(sign_matrix));
    for i = 1:size(sign_matrix,1)
        for j = 1:size(sign_matrix,2)
            if sign_matrix(i,j) == 1
                col_p{i,j} = 'r';
            else
                col_p{i,j} = 'b';
            end   
        end
    end
    
    figure;
    % Fix the axis limits.
    xlim([0 1]);
    ylim([0 1]);

    centers = [0.2 0.2; 0.8 0.2; 0.8 0.8; 0.2 0.8];
    radii = [0.08; 0.08; 0.08; 0.08];
    axis square

    % Display the circles
    viscircles(centers,radii,'Color','k');
    text(centers(:,1),centers(:,2),name_nodes,'HorizontalAlignment','center','FontSize',FontSize);

    % Display arrows
    %%% 1 -> 2
    if h_matrix(1,2) == 1
        a1 = annotation('arrow',[centers(1,1)+radii(1)+0.02 centers(2,1)-radii(1)-0.02],[centers(1,2)+0.02 centers(2,2)+0.02]);
        a1.Parent = gca;
        a1.Color = col_p{1,2};
        a1.Units = 'points';
        a1.LineWidth = weight_p(1,2);
        a1.HeadWidth  = weight_p(1,2)*3;
    end
    
    %%% 2 -> 1
    if h_matrix(2,1) == 1
        a2 = annotation('arrow',[centers(2,1)-radii(1)-0.02 centers(1,1)+radii(1)+0.02],[centers(2,2)-0.02 centers(1,2)-0.02]);
        a2.Parent = gca;
        a2.Color = col_p{2,1};
        a2.Units = 'points';
        a2.LineWidth = weight_p(2,1);
        a2.HeadWidth  = weight_p(2,1)*3;
    end
    
    %%% 1 -> 3
    if h_matrix(1,3) == 1
        a3 = annotation('arrow',[centers(1,1)+delta centers(3,1)-delta],[centers(1,2)+delta+0.03 centers(3,2)-delta+0.03]);
        a3.Parent = gca;
        a3.Color = col_p{1,3};
        a3.Units = 'points';
        a3.LineWidth = weight_p(1,3);
        a3.HeadWidth  = weight_p(1,3)*3;
    end
    
    %%% 3 -> 1
    if h_matrix(3,1) == 1
        a4 = annotation('arrow',[centers(3,1)-delta centers(1,1)+delta],[centers(3,2)-delta-0.03 centers(1,2)+delta-0.03]);
        a4.Parent = gca;
        a4.Color = col_p{3,1};
        a4.Units = 'points';
        a4.LineWidth = weight_p(3,1);
        a4.HeadWidth  = weight_p(3,1)*3;
    end
    
    %%% 1 -> 4
    if h_matrix(1,4) == 1
        a5 = annotation('arrow',[centers(1,1)-0.02 centers(4,1)-0.02],[centers(1,2)+radii(1)+0.03 centers(4,2)-radii(4)-0.03]);
        a5.Parent = gca;
        a5.Color = col_p{1,4};
        a5.Units = 'points';
        a5.LineWidth = weight_p(1,4);
        a5.HeadWidth  = weight_p(1,4)*3;
    end
    
    %%% 4 -> 1
    if h_matrix(4,1) == 1
        a6 = annotation('arrow',[centers(4,1)+0.02 centers(1,1)+0.02],[centers(4,2)-radii(4)-0.03 centers(1,2)+radii(1)+0.03]);
        a6.Parent = gca;
        a6.Color = col_p{4,1};
        a6.Units = 'points';
        a6.LineWidth = weight_p(4,1);
        a6.HeadWidth  = weight_p(4,1)*3;
    end
    
    %%% 2 -> 3
    if h_matrix(2,3) == 1
        a7 = annotation('arrow',[centers(2,1)-0.02 centers(3,1)-0.02],[centers(2,2)+radii(1)+0.03 centers(3,2)-radii(3)-0.03]);
        a7.Parent = gca;
        a7.Color = col_p{2,3};
        a7.Units = 'points';
        a7.LineWidth = weight_p(2,3);
        a7.HeadWidth  = weight_p(2,3)*3;
    end
    
    %%% 3 -> 2
    if h_matrix(3,2) == 1
        a8 = annotation('arrow',[centers(3,1)+0.02 centers(2,1)+0.02],[centers(3,2)-radii(3)-0.03 centers(2,2)+radii(1)+0.03]);
        a8.Parent = gca;
        a8.Color = col_p{3,2};
        a8.Units = 'points';
        a8.LineWidth = weight_p(3,2);
        a8.HeadWidth  = weight_p(3,2)*3;
    end
    
    %%% 2 -> 4
    if h_matrix(2,4) == 1
        a9 = annotation('arrow',[centers(2,1)-delta centers(4,1)+delta],[centers(2,2)+delta-0.03 centers(4,2)-delta-0.03]);
        a9.Parent = gca;
        a9.Color = col_p{2,4};
        a9.Units = 'points';
        a9.LineWidth = weight_p(2,4);
        a9.HeadWidth  = weight_p(2,4)*3;
    end
        
    %%% 4 -> 2
    if h_matrix(4,2) == 1
        a10 = annotation('arrow',[centers(4,1)+delta centers(2,1)-delta],[centers(4,2)-delta+0.03 centers(2,2)+delta+0.03]);
        a10.Parent = gca;
        a10.Color = col_p{4,2};
        a10.Units = 'points';
        a10.LineWidth = weight_p(4,2);
        a10.HeadWidth  = weight_p(4,2)*3;
    end
    
    %%% 3 -> 4
    if h_matrix(3,4) == 1
        a11 = annotation('arrow',[centers(3,1)-radii(1)-0.02 centers(4,1)+radii(1)+0.02],[centers(3,2)-0.02 centers(4,2)-0.02]);
        a11.Parent = gca;
        a11.Color = col_p{3,4};
        a11.Units = 'points';
        a11.LineWidth = weight_p(3,4);
        a11.HeadWidth  = weight_p(3,4)*3;
    end
    
    %%% 4 -> 3
    if h_matrix(4,3) == 1
        a12 = annotation('arrow',[centers(4,1)+radii(1)+0.02 centers(3,1)-radii(1)-0.02],[centers(4,2)+0.02 centers(3,2)+0.02]);
        a12.Parent = gca;
        a12.Color = col_p{4,3};
        a12.Units = 'points';
        a12.LineWidth = weight_p(4,3);
        a12.HeadWidth  = weight_p(4,3)*3;
    end
    
    axis off
    
end