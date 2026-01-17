function out = four_node_graph_colormap(data_matrix,data_lim,sign_matrix,name_nodes)

    FontSize = 11;
    delta = 0.1;
    
    cmap = parula;
    data_matrix_discr = discretization(data_matrix,data_lim,size(cmap,1));
    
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
    if sign_matrix(1,2) ~= 0
        a1 = annotation('arrow',[centers(1,1)+radii(1)+0.02 centers(2,1)-radii(1)-0.02],[centers(1,2)+0.02 centers(2,2)+0.02]);
        a1.Parent = gca;
        a1.Color = cmap(data_matrix_discr(1,2),:);
        a1.Units = 'points';
        a1.LineWidth = sign_matrix(1,2);
        if sign_matrix(1,2) == 1
            a1.LineStyle = '--';
        end  
        a1.HeadWidth  = sign_matrix(1,2)*3;
    end
    
    %%% 2 -> 1
    if sign_matrix(2,1) ~= 0
        a2 = annotation('arrow',[centers(2,1)-radii(1)-0.02 centers(1,1)+radii(1)+0.02],[centers(2,2)-0.02 centers(1,2)-0.02]);
        a2.Parent = gca;
        a2.Color = cmap(data_matrix_discr(2,1),:);
        a2.Units = 'points';
        a2.LineWidth = sign_matrix(2,1);
        if sign_matrix(2,1) == 1
            a2.LineStyle = '--';
        end  
        a2.HeadWidth  = sign_matrix(2,1)*3;
    end
    
    %%% 1 -> 3
    if sign_matrix(1,3) ~= 0
        a3 = annotation('arrow',[centers(1,1)+delta centers(3,1)-delta],[centers(1,2)+delta+0.03 centers(3,2)-delta+0.03]);
        a3.Parent = gca;
        a3.Color = cmap(data_matrix_discr(1,3),:);
        a3.Units = 'points';
        a3.LineWidth = sign_matrix(1,3);
        if sign_matrix(1,3) == 1
            a3.LineStyle = '--';
        end  
        a3.HeadWidth  = sign_matrix(1,3)*3;
    end
    
    %%% 3 -> 1
    if sign_matrix(3,1) ~= 0
        a4 = annotation('arrow',[centers(3,1)-delta centers(1,1)+delta],[centers(3,2)-delta-0.03 centers(1,2)+delta-0.03]);
        a4.Parent = gca;
        a4.Color = cmap(data_matrix_discr(3,1),:);
        a4.Units = 'points';
        a4.LineWidth = sign_matrix(3,1);
        if sign_matrix(3,1) == 1
            a4.LineStyle = '--';
        end  
        a4.HeadWidth  = sign_matrix(3,1)*3;
    end
    
    %%% 1 -> 4
    if sign_matrix(1,4) ~= 0
        a5 = annotation('arrow',[centers(1,1)-0.02 centers(4,1)-0.02],[centers(1,2)+radii(1)+0.03 centers(4,2)-radii(4)-0.03]);
        a5.Parent = gca;
        a5.Color = cmap(data_matrix_discr(1,4),:);
        a5.Units = 'points';
        a5.LineWidth = sign_matrix(1,4);
        if sign_matrix(1,4) == 1
            a5.LineStyle = '--';
        end  
        a5.HeadWidth  = sign_matrix(1,4)*3;
    end
    
    %%% 4 -> 1
    if sign_matrix(4,1) ~= 0
        a6 = annotation('arrow',[centers(4,1)+0.02 centers(1,1)+0.02],[centers(4,2)-radii(4)-0.03 centers(1,2)+radii(1)+0.03]);
        a6.Parent = gca;
        a6.Color = cmap(data_matrix_discr(4,1),:);
        a6.Units = 'points';
        a6.LineWidth = sign_matrix(4,1);
        if sign_matrix(4,1) == 1
            a6.LineStyle = '--';
        end  
        a6.HeadWidth  = sign_matrix(4,1)*3;
    end
    
    %%% 2 -> 3
    if sign_matrix(2,3) ~= 0
        a7 = annotation('arrow',[centers(2,1)-0.02 centers(3,1)-0.02],[centers(2,2)+radii(1)+0.03 centers(3,2)-radii(3)-0.03]);
        a7.Parent = gca;
        a7.Color = cmap(data_matrix_discr(2,3),:);
        a7.Units = 'points';
        a7.LineWidth = sign_matrix(2,3);
        if sign_matrix(2,3) == 1
            a7.LineStyle = '--';
        end  
        a7.HeadWidth  = sign_matrix(2,3)*3;
    end
    
    %%% 3 -> 2
    if sign_matrix(3,2) ~= 0
        a8 = annotation('arrow',[centers(3,1)+0.02 centers(2,1)+0.02],[centers(3,2)-radii(3)-0.03 centers(2,2)+radii(1)+0.03]);
        a8.Parent = gca;
        a8.Color = cmap(data_matrix_discr(3,2),:);
        a8.Units = 'points';
        a8.LineWidth = sign_matrix(3,2);
        if sign_matrix(3,2) == 1
            a8.LineStyle = '--';
        end  
        a8.HeadWidth  = sign_matrix(3,2)*3;
    end
    
    %%% 2 -> 4
    if sign_matrix(2,4) ~= 0
        a9 = annotation('arrow',[centers(2,1)-delta centers(4,1)+delta],[centers(2,2)+delta-0.03 centers(4,2)-delta-0.03]);
        a9.Parent = gca;
        a9.Color = cmap(data_matrix_discr(2,4),:);
        a9.Units = 'points';
        a9.LineWidth = sign_matrix(2,4);
        if sign_matrix(2,4) == 1
            a9.LineStyle = '--';
        end  
        a9.HeadWidth  = sign_matrix(2,4)*3;
    end
    
    %%% 4 -> 2
    if sign_matrix(4,2) ~= 0
        a10 = annotation('arrow',[centers(4,1)+delta centers(2,1)-delta],[centers(4,2)-delta+0.03 centers(2,2)+delta+0.03]);
        a10.Parent = gca;
        a10.Color = cmap(data_matrix_discr(4,2),:);
        a10.Units = 'points';
        a10.LineWidth = sign_matrix(4,2);
        if sign_matrix(4,2) == 1
            a10.LineStyle = '--';
        end  
        a10.HeadWidth  = sign_matrix(4,2)*3;
    end
    
    %%% 3 -> 4
    if sign_matrix(3,4) ~= 0
        a11 = annotation('arrow',[centers(3,1)-radii(1)-0.02 centers(4,1)+radii(1)+0.02],[centers(3,2)-0.02 centers(4,2)-0.02]);
        a11.Parent = gca;
        a11.Color = cmap(data_matrix_discr(3,4),:);
        a11.Units = 'points';
        a11.LineWidth = sign_matrix(3,4);
        if sign_matrix(3,4) == 1
            a11.LineStyle = '--';
        end  
        a11.HeadWidth  = sign_matrix(3,4)*3;
    end
    
    %%% 4 -> 3
    if sign_matrix(4,3) ~= 0
        a12 = annotation('arrow',[centers(4,1)+radii(1)+0.02 centers(3,1)-radii(1)-0.02],[centers(4,2)+0.02 centers(3,2)+0.02]);
        a12.Parent = gca;
        a12.Color = cmap(data_matrix_discr(4,3),:);
        a12.Units = 'points';
        a12.LineWidth = sign_matrix(4,3);
        if sign_matrix(4,3) == 1
            a12.LineStyle = '--';
        end  
        a12.HeadWidth  = sign_matrix(4,3)*3;
    end
    
    axis off
    refx = [1,64,128,192,256]/256;
    deltax = diff(data_lim)/(length(refx)-1);
    labx{1} = num2str(data_lim(1)); 
    labx{2} = num2str(data_lim(1)+deltax);
    labx{3} = num2str(data_lim(1)+2*deltax);
    labx{4} = num2str(data_lim(1)+3*deltax);
    labx{5} = num2str(data_lim(2));
    
    colormap('parula');
    colorbar('Ticks',refx,'TickLabels',labx);
    
end