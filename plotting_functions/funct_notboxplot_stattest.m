function [out] = funct_notboxplot_stattest(series,ticks,color)

    DimensioneFont_Ast = 14;
    Dimensione_Font = 11;
    Font = 'times';
    
    alpha_value = 0.05;
    
    [numsubj, numcond] = size(series);
    
    pos = [0.5 1];
    
    for i = 1:numcond
        hold on;
        boxchart(pos(i)*ones(numsubj,1),series(:,i),'BoxWidth',0.15,...
            'BoxFaceColor','k','BoxFaceAlpha',0,'JitterOutliers','off','MarkerStyle','none');
        plot(pos(i),mean(series(:,i)),'o','Color','k','MarkerSize',3);
        scatter(pos(i)*ones(numsubj,1), series(:,i),10,'filled',...
            'jitter','on','JitterAmount',0.1,'MarkerEdgeColor',color,'MarkerFaceColor',color,'MarkerFaceAlpha',0.7);
    end
    
    xlim([0.25 1.25]);
    xticks(pos);
    xticklabels(ticks);
    yl = ylim;
    deltay = (yl(2)-yl(1))/10;
    ylim([yl(1)-0.5*deltay yl(2)+1.5*deltay])
    
    set(gca,'fontname',Font,'fontsize',Dimensione_Font);
    
    %% Statistical test between REST and HUT
   
    p = signrank(series(:,1),series(:,2));
    if p < alpha_value
        text((pos(1)+pos(2))/2,max(series,[],'all')+deltay,'*','FontName',Font,'FontSize',DimensioneFont_Ast,'color','k','HorizontalAlignment','center','VerticalAlignment','top')
    end   
    
end