
function [needle_panda_data,needle_panda_data_ias,needle_data_ias,needle_train,panda_train] = data_process(needle_data,panda_data,ndemo)

    
    nJoint=9;
    nJoint_needle=3;
    nJoint_panda=6;

    %%%needle_train
    index_needle=[];
    needle_train=cell(ndemo,1);

    for i=1:size(needle_data,2)-1
    
        if needle_data(:,i)~=0&needle_data(:,i+1)==0
            index_needle=[index_needle;i];
        end
    
        if needle_data(:,i)==0&needle_data(:,i+1)~=0
            index_needle=[index_needle;i+1];
        end
    
    end

    for i=1:ndemo
        needle_train{i}=needle_data(:,index_needle(2*i-1):index_needle(2*i));
    end

    
    %%%%needle_data,using DTW
    needle_train_DTW=cell(ndemo,1);
    
    %%%find maximun
    a_needle=[];
    for i=1:ndemo
       b_needle=needle_train{i,1}(1,:);
       a_needle=[a_needle;size(b_needle,2)];
    end
    [index_max_needle,max_num_needle]=max(a_needle);
    
    c_needle=[];
    
    for i=1:ndemo
        
        if i~=max_num_needle 
            for j=1:nJoint_needle           
                    aa_needle=needle_train{i,1}(j,:)';
                    bb_needle=needle_train{max_num_needle,1}(j,:)';
            
                    %%%DTW
                    [aaw_needle,bbw_needle] = dtw(aa_needle,bb_needle);
                    
                    if size(aaw_needle,2)~=index_max_needle
                        
                            xorig_needle= linspace(1, index_max_needle, size(aaw_needle',1));
                            xresample_needle = linspace(1, index_max_needle,index_max_needle);
                            aaw_forced_needle= interp1(xorig_needle, aaw_needle', xresample_needle);
                            c_needle(j,:)=aaw_forced_needle;
                    else
            
                            c_needle(j,:)=aaw_needle;
                    end
            end
                       
        else
            c_needle=needle_train{i,1};
        end
        
        needle_train_DTW{i,1}=c_needle;
              
    end
       
    
    
        %%%panda_train
    index_panda=[];
    panda_train=cell(ndemo,1);

    for i=1:size(panda_data,2)-1
    
        if panda_data(:,i)~=0&panda_data(:,i+1)==0
            index_panda=[index_panda;i];
        end
    
        if panda_data(:,i)==0&panda_data(:,i+1)~=0
            index_panda=[index_panda;i+1];
        end
    
    end

    for i=1:ndemo
        panda_train{i}=panda_data(:,index_panda(2*i-1):index_panda(2*i));
    end
    
    
    
    
    %%%%panda_data,using DTW
    panda_train_DTW=cell(ndemo,1);
    
    %%%find maximun
    a_panda=[];
    for i=1:ndemo
       b_panda=panda_train{i,1}(1,:);
       a_panda=[a_panda;size(b_panda,2)];
    end
    [index_max_panda,max_num_panda]=max(a_panda);
    
    c_panda=[];
    
    for i=1:ndemo
        
        if i~=max_num_panda 
            for j=1:nJoint_panda           
                    aa_panda=panda_train{i,1}(j,:)';
                    bb_panda=panda_train{max_num_panda,1}(j,:)';
            
                    %%%DTW
                    [aaw_panda,bbw_panda] = dtw(aa_panda,bb_panda);
                    
                    if size(aaw_panda,2)~=index_max_panda
                        
                            xorig_panda= linspace(1, index_max_panda, size(aaw_panda',1));
                            xresample_panda = linspace(1, index_max_panda,index_max_panda);
                            aaw_forced_panda= interp1(xorig_panda, aaw_panda', xresample_panda);
                            c_panda(j,:)=aaw_forced_panda;
                    else
            
                            c_panda(j,:)=aaw_panda;
                    end
            end
                       
        else
            c_panda=panda_train{i,1};
        end
        
        panda_train_DTW{i,1}=c_panda;
              
    end
      
    

    %%%%%needle_data_ias
    for i=1:ndemo
        needle_data_ias{i,1}=needle_train_DTW{i}';
    
        xorig_needle1{i,1}     = linspace(1, 100, size(needle_data_ias{i,1},1));
        xresample1{i,1} = linspace(1, 100,100);
        needle_data_ias2{i,1}      = interp1(xorig_needle1{i,1}, needle_data_ias{i,1}, xresample1{i,1})';
    
    end


    for i=1:ndemo
        panda_data_ias{i,1}=panda_train_DTW{i}';
    
        xorig_panda2{i,1}     = linspace(1, 100, size(panda_data_ias{i,1},1));
        xresample2{i,1} = linspace(1, 100,100);
        panda_data_ias2{i,1}      = interp1(xorig_panda2{i,1}, panda_data_ias{i,1}, xresample2{i,1})';
    
    end

    for i=1:ndemo
        needle_panda_data_ias{i,1}=[needle_data_ias2{i,1}',panda_data_ias2{i,1}'];    
    end

    for i=1:ndemo   
        needle_x(i,:)=needle_data_ias2{i,1}(1,:)'; 
        needle_y(i,:)=needle_data_ias2{i,1}(2,:)'; 
        needle_z(i,:)=needle_data_ias2{i,1}(3,:)'; 

   
        panda_q1(i,:)=panda_data_ias2{i,1}(1,:)'; 
        panda_q2(i,:)=panda_data_ias2{i,1}(2,:)'; 
        panda_q3(i,:)=panda_data_ias2{i,1}(3,:)'; 
        panda_q4(i,:)=panda_data_ias2{i,1}(4,:)'; 
        panda_q5(i,:)=panda_data_ias2{i,1}(5,:)'; 
        panda_q6(i,:)=panda_data_ias2{i,1}(6,:)';
 
    end

    needle_panda_data=cell(9,1);
    needle_panda_data{1,1}=needle_x;needle_panda_data{2,1}=needle_y;needle_panda_data{3,1}=needle_z;
    needle_panda_data{4,1}=panda_q1;needle_panda_data{5,1}=panda_q2;needle_panda_data{6,1}=panda_q3;
    needle_panda_data{7,1}=panda_q4;needle_panda_data{8,1}=panda_q5;needle_panda_data{9,1}=panda_q6;


end
