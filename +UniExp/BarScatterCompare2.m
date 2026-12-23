%[text] 用误差条形图和散点对两组采样数据进行比较，并显示差异显著性P值
%[text:tableOfContents]{"heading":"目录"}
%[text] ## 语法
%[text] ```matlabCodeExample
%[text] import UniExp.BarScatterCompare2
%[text] 
%[text] BarScatterCompare2(Data);
%[text] %对两组数据采样点作两个条形进行比较，显示误差条、样本点
%[text] 
%[text] BarScatterCompare2(___,CompareGroup);
%[text] %与上述任意语法组合使用，额外指定要多重比较计算P值的分组对
%[text] 
%[text] BarScatterCompare2(___,Ax);
%[text] %与上述任意语法组合使用，额外指定绘图目标坐标区
%[text] 
%[text] BarScatterCompare2(___,Flags);
%[text] %与上述任意语法组合使用，额外指定绘图功能旗帜
%[text] 
%[text] BarScatterCompare2(___,Name=Value);
%[text] %与上述任意语法组合使用，额外指定名称值参数
%[text] 
%[text] [___,Optional]=BarScatterCompare2(___);
%[text] %与上述任意语法组合使用，返回可选的多重比较和图形对象
%[text] 
%[text] [___,Bars]=BarScatterCompare2(___);
%[text] %与上述任意语法组合使用，返回条形对象
%[text] 
%[text] [___,ErrorBars]=BarScatterCompare2(___);
%[text] %与上述任意语法组合使用，返回误差条对象
%[text] ```
%[text] ## 输入参数
%[text] #### Data，分组采样数据，可以是：
%[text] 实数，可以是：
%[text] - (:,:)，第1维是对照分组，第2维是配对重复样本。如果有2个对照分组，将使用ttest；否则使用anova2
%[text] - (:,:,:)，第1维是平行分组（不作比较），第2维是对照分组（要做比较），第3维是跨两个分组维度的完全配对重复样本。将使用anovan \
%[text] MATLAB.DataTypes.NDTable，可以是：
%[text] - (:,:)，第1维是对照分组，第2维是配对重复样本。如果有2个对照分组，将使用ttest；否则使用anova2
%[text] - (:,:,:)，第1维是平行分组（不作比较），第2维是对照分组（要做比较），第3维是配对重复样本。将使用anovan \
%[text] table，每列可以是：
%[text] - (:,1)real，第1维是配对重复样本，第2维是对照分组。如果有2个对照分组，将使用ttest；否则使用anova2
%[text] - (:,:)real，列内第2维是配对重复样本。此时必须将表的DimensionNames明确为\["平行","对照"\]或\["对照","平行"\]。将使用anovan
%[text] - (:,1)cell，第1维是平行分组，第2维是对照分组，胞内是非配对重复样本。将使用anovan \
%[text] cell，可以是
%[text] - 向量，胞外是对照分组，胞内是非配对重复样本。如果有2个对照分组，将使用ttest2；否则使用anova1
%[text] - 矩阵，第1维是平行分组，第2维是对照分组，胞内是非配对重复样本。将使用anovan \
%[text] struct，字段名是对照分组，字段值是非配对重复样本。如果有2个对照分组，将使用ttest2；否则使用anova1
%[text] #### Ax(1,1)matlab.graphics.axis.Axes=gca
%[text] 绘图目标坐标区
%[text] #### ShowScatter(1,1)logical=true
%[text] 是否显示重复样本散点。对于配对重复样本，这些散点将被连接起来。
%[text] #### LineType(1,1)UniExp.Flags=UniExp.Flags.LineType\_Line
%[text] 仅在Data是配对重复样本且ShowScatter=true时有效，指定Optional.ScatterLines对象的类型，默认matlab.graphics.primitive.Line。如果指定为LineType\_Patch，将返回matlab.graphics.primitive.Patch。Patch能更灵活地设置每段Marker点/线的颜色样式，但图例与Line不同。
%[text] ### 名称值参数
%[text] #### CapSize(1,1)=0.5
%[text] 误差帽的宽度，相对于条形，例如设为1表示和条形等宽
%[text] #### CompareGroup table
%[text] 分组配对比较表，标识要将哪些分组配对计算P值，每行一对。默认不显示P值。包含以下列：
%[text] GroupPair，必需，为每个比较配对指定要比较的两个分组。根据Data类型不同：
%[text:table]{"ignoreHeader":true}
%[text] | <p align="center">Data类型</p> | <p align="center">GroupPair类型</p> |
%[text] | --- | --- |
%[text] | <p align="center">(:,:)实数</p><p align="center">cell向量</p> | <p align="center">(:,2)整数，要比较的对照分组序号</p> |
%[text] | <p align="center">(:,:,:)实数</p><p align="center">cell矩阵</p> | <p align="center">(:,2,2)整数，第2维是要比较的\[平行分组序号,对照分组序号\]，第3维是要比较的2个分组</p> |
%[text] | <p align="center">(:,:)NDTable</p><p align="center">table(:,1)real</p> | <p align="center">(:,2)整数或string，要比较的对照分组序号或名称</p> |
%[text] | <p align="center">(:,:,:)NDTable</p><p align="center">table(:,:)real</p><p align="center">table(:,1)cell</p> | <p align="center">(:,2,2)整数或string，第2维是要比较的\[平行分组序号或名称,对照分组序号或名称\]，第3维是要比较的2个分组</p><p align="center">或</p><p align="center">(:,2)table，列与Data的前两个维度对应，每列是(:,2)整数或string，指定要比较的该维度分组序号或名称</p> |
%[text] | <p align="center">struct</p> | <p align="center">(:,2)string，要比较的对照分组名称</p> |
%[text:table]
%[text] PLineOffset(:,1)，可选。为每个配对计算的P值将显示在图上，有时这些显示字符可能发生重叠。使用此参数，为每个比较配对指定一个向上偏移值，手动垫高特定配对的P值显示位置，避免与其它P值重叠。数值单位与Y轴一致。
%[text] #### ObjectIndependence table
%[text] 指定图中三种对象在三个维度上的独立性，每格一个logical，true表示独立，false表示合成一个对象。可选包含名为Bars、ErrorBars、ScatterLines的三行，可选包含名为Parallel、Compare、Sample的三列。存在以下约束：
%[text:table]{"ignoreHeader":true}
%[text] | <p align="center"></p> | <p align="center">Parallel</p> | <p align="center">Compare</p> | <p align="center">Sample</p> |
%[text] | --- | --- | --- | --- |
%[text] | <p align="center">Bars</p> | <p align="center">只能false</p> | <p align="center">存在平行维度时，只能true</p> | <p align="center">只能false</p> |
%[text] | <p align="center">ErrorBars</p> | <p align="center"></p> | <p align="center"></p> | <p align="center">只能false</p> |
%[text] | <p align="center">ScatterLines</p> | <p align="center">Data是real或NDTable类型时，只能false</p> | <p align="center">Data是配对的重复样本时，只能false</p> | Data是real、NDTable或table(:,1)real三种类型之一时，才能为true |
%[text:table]
%[text] 不满足约束的设置会被直接忽略，不会报错。独立性有利于作图后设置不同的格式，但性能会降低。
%[text] #### P值显示阈值参数，二选一，可以都不指定，不能都指定
%[text] AsteriskThreshold(1,1)，小于该阈值的P不会显示值，而是标记为星号\*
%[text] LowerthanThreshold(1,1)，小于该阈值的P不会显示值，而是标记为p\<阈值
%[text] ## 返回值
%[text] #### P(1,1)double
%[text] %[text:anchor:TMP_5bec] 所有组的总体P值
%[text] #### Bars matlab.graphics.chart.primitive.Bar
%[text] 绘制的条形对象。尺寸由BarMode决定，第1维平行分组，第2维对照分组
%[text] #### ErrorBars matlab.graphics.chart.primitive.ErrorBar
%[text] 误差条对象。尺寸由ErrorbarMode决定，第1维平行分组，第2维对照分组
%[text] #### Optional(1,1)struct
%[text] 可选输出，可选包含以下字段：
%[text] MultiCompare(:,2)table，仅在指定了CompareGroup时存在，对应CompareGroup，每行一个分组比较对，包含以下列：
%[text] - GroupPair，保留CompareGroup的同名列不变
%[text] - PValue，该分组对两两比较的P值
%[text] - PLine(:,1)matlab.graphics.primitive.Line，P值标注线
%[text] - PText(:,1)matlab.graphics.primitive.Text，P值标注文本 \
%[text] ScatterLines，散点和连接线图形对象。仅在ShowScatter=true时存在。尺寸由ScatterlineMode决定。如果Data是非配对重复样本，返回类型是matlab.graphics.chart.primitive.Scatter，第1维是对照分组；如果是配对重复样本，类型由LineType决定，第1维是重复样本。第2维总是平行分组。
%[text] Legend(1,1)matlab.graphics.illustration.Legend，指向一个自动添加的图例，仅在Data是(:,:,:)实数、(:,:,:)NDTable、table(:,:)real、table(:,1)cell或cell矩阵时存在
function [P,Bars,ErrorBars,Optional]=BarScatterCompare2(Data,varargin)
import UniExp.Flags

%参数解析
ShowScatter=false;
CompareGroup=missing;
Ax={};
LineType=Flags.LineType_Line;
options=struct(AsteriskThreshold=0,LowerthanThreshold=0,CapSize=0.5);
for V=1:numel(varargin)
	Arg=varargin{V};
	if isa(Arg,'matlab.graphics.axis.Axes')
		Ax={Arg};
	elseif islogical(Arg)
		ShowScatter=Arg;
	elseif isa(Arg,'UniExp.Flags')
		LineType=Arg;
	else
		for NV=V:2:numel(varargin)
			options.(varargin{NV})=varargin{NV+1};
		end
		break;
	end
end
if options.AsteriskThreshold&&options.LowerthanThreshold
	UniExp.Exception.Multiple_thresholds_specified.Throw;
end
if~isfield(options,'ObjectIndependence')
	options.ObjectIndependence=table;
end
options.ObjectIndependence{:,setdiff(["Parallel","Compare","Sample"],options.ObjectIndependence.Properties.VariableNames)}=false;
options.ObjectIndependence{setdiff(["Bars","ErrorBars","ScatterLines"],options.ObjectIndependence.Properties.RowNames),:}=false;

%求MeanSem
if istabular(Data)
	if isreal(Data{:,1})
		if iscolumn(Data{:,1})
			[Mean,Sem]=MATLAB.DataFun.MeanSem(Data{:,:},1);
		else
			[Mean,Sem]=varfun(@(C)MATLAB.DataFun.MeanSem(C,2),Data);
			CompareParallel=isequaln(Data.Properties.DimensionNames,["对照","平行"]);
			Mean=Mean{:,:};
			Sem=Sem{:,:};
			if CompareParallel
				Mean=Sem.';
				Sem=Sem.';
			end
		end
	else
		[Mean,Sem]=cellfun(@MATLAB.DataFun.MeanSem,Data{:,:});
	end
elseif iscell(Data)
	[Mean,Sem]=cellfun(@MATLAB.DataFun.MeanSem,Data);
elseif isstruct(Data)
	[Mean,Sem]=structfun(@MATLAB.DataFun.MeanSem,Data);
elseif isreal(Data)
	[Mean,Sem]=MATALB.DataFun.MeanSem(Data,ndims(Data));
else
	[Mean,Sem]=MATALB.DataFun.MeanSem(Data.Data,ndims(Data));
end

%画bar
if isvector(Mean)&&options.ObjectIndependence.Compare("Bars")
	Bars=arrayfun(@(M)bar(Ax{:},M),Mean);
else
	Bars=bar(Ax{:},Mean);
end
if isempty(Ax)
	Ax=gca;
else
	Ax=Ax{1};
end
Ax.TickLabelInterpreter='none';
XTickGroups=1:NumGroups;
if HasGroupNames
	xticks(Ax,XTickGroups);
	xticklabels(Ax,GroupNames);
end
HoldState=ishold(Ax);
HoldState=onCleanup(@()hold(Ax,HoldState));
hold(Ax,'on');
Xs=reshape([Bars.XEndPoints],size(Mean));

%画errorbar
AxUnits=Ax.Units;
Ax.Units='points';
%使坐标轴的单位和errorbar的CapSize一样都是points
CommonArguments={'LineStyle','none','CapSize',Ax.Position(3)*Bars(1).BarWidth*Bars(1).GroupWidth*CapSize/(diff(xlim)*numel(Bars))};
Negative=Sem;
Negative(Mean>0)=NaN;
Positive=Sem;
Positive(Mean<0)=NaN;
ObjectIndependence=options.ObjectIndependence("ErrorBars",:);
if ObjectIndependence.Parallel
	if ObjectIndependence.Compare
		ErrorBars=arrayfun(@(X,M,N,P)errorbar(Ax,X,M,N,P,CommonArguments{:}),Xs,Mean,Negative,Positive);
	else
		ErrorBars=errorbar(Ax,Xs.',Mean.',Negative.',Positive.',CommonArguments{:});
	end
else
	if ObjectIndependence.Compare
		ErrorBars=errorbar(Ax,Xs,Mean,Negative,Positive,CommonArguments{:});
	else
		ErrorBars=errorbar(Ax,Xs(:),Mean(:),Negative(:),Positive(:),CommonArguments{:});
	end
end
Ax.Units=AxUnits;

%画ScatterLines
Optional=struct;
if ShowScatter

	if istabular(Data)
		if isreal(Data{:,1})
			PLineAnchors=table;
			if iscolumn(Data{:,1})
				Xs=repmat(Xs.',1,height(Data));
				Ys=Data{:,:}.';
			elseif CompareParallel
				Xs=repelem(Xs.',1,varfun(@width,Data,OutputFormat='uniform'));
				Ys=struct2cell(table2struct(Data));
			else
				Xs=repelem(Xs,1,varfun(@width,Data,OutputFormat='uniform'));
				[MinIndex,MaxIndex]=TableBoundsIndex(Data);
				PLineAnchors.IndexMin=MinIndex{:,:};
				PLineAnchors.IndexMax=MaxIndex{:,:};
				Ys=Data{:,:};
				Optional.ScatterLines=swarmchart(Ax,Xs(:),Ys(:),'.');
			end
		else
			[PLineAnchors,Optional.ScatterLines]=CellSingleSwarm(Ax,Xs,Data{:,:});
		end
	elseif iscell(Data)
		[PLineAnchors,Optional.ScatterLines]=CellSingleSwarm(Ax,Xs,Data);
	elseif isstruct(Data)
		[PLineAnchors,Optional.ScatterLines]=CellSingleSwarm(Ax,Xs,struct2cell(Data));
	elseif isreal(Data)

	else
		[Mean,Sem]=MATALB.DataFun.MeanSem(Data.Data,ndims(Data));
	end
	if istabular(Data)
		if isreal(Data{:,1})
			PLineAnchors=table;
			if iscolumn(Data{:,1})
				Xs=repmat(Xs.',1,height(Data));
				Xs(end+1,:)=missing;
				Ys=Data{:,:}.';
				Ys(end+1,:)=missing;
				[~,Index]=min(Ys,[],2,'linear');
				PLineAnchors.IndexMin=Index(1:end-1);
				[~,Index]=max(Ys,[],2,'linear');
				PLineAnchors.IndexMax=Index(1:end-1);
				Optional.ScatterLines=SingleScatterLine(Ax,Xs,Ys,options.LineType);
			elseif CompareParallel
				Xs=repelem(Xs.',1,varfun(@width,Data,OutputFormat='uniform'));
				Xs(end+1,:)=missing;
				Ys=Data;
				Ys{end+1,:}=missing;
				[MinIndex,MaxIndex]=TableBoundsIndex(Ys);
				PLineAnchors.IndexMin=MinIndex{1:end-1,:}.';
				PLineAnchors.IndexMax=MaxIndex{1:end-1,:}.';
				Optional.ScatterLines=SingleScatterLine(Ax,Xs,Ys,options.LineType);
			else
				Xs=repelem(Xs,1,varfun(@width,Data,OutputFormat='uniform'));
				[MinIndex,MaxIndex]=TableBoundsIndex(Data);
				PLineAnchors.IndexMin=MinIndex{:,:};
				PLineAnchors.IndexMax=MaxIndex{:,:};
				Ys=Data{:,:};
				Optional.ScatterLines=swarmchart(Ax,Xs(:),Ys(:),'.');
			end
		else
			[PLineAnchors,Optional.ScatterLines]=CellSingleSwarm(Ax,Xs,Data{:,:});
		end
	elseif iscell(Data)
		[PLineAnchors,Optional.ScatterLines]=CellSingleSwarm(Ax,Xs,Data);
	elseif isstruct(Data)
		[PLineAnchors,Optional.ScatterLines]=CellSingleSwarm(Ax,Xs,struct2cell(Data));
	elseif isreal(Data)

	else
		[Mean,Sem]=MATALB.DataFun.MeanSem(Data.Data,ndims(Data));
	end
	PLineAnchors.Object(:)=Option
else
	PLineAnchors=ErrorBars;
end

NoCompareGroups=isempty(CompareGroup);
if nargout||~NoCompareGroups
	switch DataType
		case Flags.Real
			if isduration(Data)
				Data=seconds(Data);
			end
			TTest=width(Data)==2;
			if TTest
				[~,P,~,Stats]=ttest(Data(:,1),Data(:,2));
			else
				[P,~,Stats]=anova1(Data,[],'off');
			end
		case Flags.Table
			TTest=width(Data)==2;
			if TTest
				if isduration(Data{:,1})
					Data{:,:}=seconds(Data{:,:});
				end
				[~,P,~,Stats]=ttest(Data{:,1},Data{:,2});
			else
				Data=Data{:,:}(:);
				if isduration(Data)
					Data=seconds(Data);
				end
				[P,~,Stats]=anova1(Data,repelem(GroupNames,1,NumRepeats),'off');
			end
		case Flags.Cell
			TTest=width(Data)==2;
			if TTest
				if isduration(Data{1})
					Data{1}=seconds(Data{1});
					Data{2}=seconds(Data{2});
				end
				[~,P,~,Stats]=ttest2(Data{1},Data{2});
			else
				Groups=arrayfun(@(Group,G)repmat(G,numel(Group{1}),1),Data,XTickGroups,UniformOutput=false);
				Data=vertcat(Data{:});
				if isduration(Data)
					Data=seconds(Data);
				end
				[P,~,Stats]=anova1(Data,vertcat(Groups{:}),'off');
			end
		case Flags.Struct
			Data=struct2cell(Data);
			TTest=numel(Data)==2;
			if TTest
				if isduration(Data{1})
					Data{1}=seconds(Data{1});
					Data{2}=seconds(Data{2});
				end
				[~,P,~,Stats]=ttest2(Data{1},Data{2});
			else
				Groups=arrayfun(@(Group,Name)repmat(Name,numel(Group{1}),1),Data,GroupNames,UniformOutput=false);
				try
					Data=vertcat(Data{:});
				catch ME
					if ME.identifier=="MATLAB:catenate:dimensionMismatch"
						UniExp.Exception.Struct_fields_not_column_vectors.Throw;
					else
						ME.rethrow;
					end
				end
				if isduration(Data)
					Data=seconds(Data);
				end
				[P,~,Stats]=anova1(Data,vertcat(Groups{:}),'off');
			end
		case Flags.Table2D
			SampleNumbers=cellfun(@numel,Data{:,:});
			Columns=repelem(Data.Properties.VariableNames,1,sum(SampleNumbers,1));
			NumColumns=width(Data);
			Rows=cell(1,NumColumns);
			for C=1:NumColumns
				Rows{C}=repelem(Data.Properties.RowNames,SampleNumbers(:,C));
			end
			Rows=vertcat(Rows{:});
			if NoCompareGroups
				P=UniExp.TabularAnovaN(vertcat(Data{:,:}{:}),table(Columns(:),Rows(:),'VariableNames',Data.Properties.DimensionNames),Display=false,Model='full');
			else
				[MultiCompare,P]=UniExp.TabularAnovaN(vertcat(Data{:,:}{:}),table(Rows(:),Columns(:),'VariableNames',Data.Properties.DimensionNames),Display=false,Model='full',Comparison=CompareGroup.GroupPair);
			end
	end
end
LegendAvoid=Bars;
if NoCompareGroups
	if nargout>1&&~Table2D
		if HasGroupNames
			MultiCompare=table('Size',[0,2],'VariableTypes',["string","double"],'VariableNames',["GroupPair","PValue"]);
		else
			MultiCompare=table('Size',[0,2],'VariableTypes',["uint8","double"],'VariableNames',["GroupPair","PValue"]);
		end
		MultiCompare.Properties.DimensionNames(1)="分组对";
	end
else
	if Table2D
		Descriptors=CompareGroup.GroupPair(:,Data.Properties.DimensionNames);
		[~,Index1]=ismember(Descriptors{:,1},Data.Properties.RowNames);
		[~,Index2]=ismember(Descriptors{:,2},Data.Properties.VariableNames);
		IndexAB=Index1+(Index2-1)*height(Data);
		Descriptors{:,["ObjectA","ObjectB"]}=ErrorBars.Object(IndexAB);
		Descriptors{:,["IndexA","IndexB"]}=ErrorBars.Index(IndexAB);
	elseif TTest
		MultiCompare=CompareGroup(:,"GroupPair");
		MultiCompare.PValue=P;
		Descriptors=table;
		Descriptors{:,["ObjectA","ObjectB"]}=ErrorBars.Object.';
		Descriptors{:,["IndexA","IndexB"]}=ErrorBars.Index.';
	else
		if HasGroupNames
			[MultiCompare,~,~,CompareGN]=multcompare(Stats,Display='off');
			if isreal(CompareGroup.GroupPair)
				NumericGroupPair=CompareGroup.GroupPair;
				GroupPair=GroupNames(NumericGroupPair);
			else
				GroupPair=CompareGroup.GroupPair;
				[~,NumericGroupPair]=ismember(GroupPair,GroupNames);
			end
			[~,GroupRow]=ismember(GroupPair,CompareGN);
			Unfound=GroupPair(~GroupRow);
			if~isempty(Unfound)
				UniExp.Exception.Group_name_not_found.Throw(Unfound);
			end
			[~,GroupRow]=ismember(sort(GroupRow,2),MultiCompare(:,1:2),'rows');
		else
			MultiCompare=multcompare(Stats,Display='off');
			GroupPair=CompareGroup.GroupPair;
			[~,GroupRow]=ismember(sort(GroupPair,2),MultiCompare(:,1:2),'rows');
			NumericGroupPair=GroupPair;
		end
		PValue=MultiCompare(GroupRow,6);
		MultiCompare=table(GroupPair,PValue);
		MultiCompare.Properties.DimensionNames(1)="分组对";
		Descriptors=table;
		Descriptors{:,["ObjectA","ObjectB"]}=[ErrorBars.Object(NumericGroupPair(:,1)),ErrorBars.Object(NumericGroupPair(:,2))];
		Descriptors{:,["IndexA","IndexB"]}=[ErrorBars.Index(NumericGroupPair(:,1)),ErrorBars.Index(NumericGroupPair(:,2))];
	end
	if AsteriskThreshold
		Logical=MultiCompare.PValue<AsteriskThreshold;
		Descriptors.Text(Logical)="＊";
		Logical=~Logical;
		Descriptors.Text(Logical)="p="+MATLAB.SignificantFixedpoint(MultiCompare.PValue(Logical),2);
	elseif LowerthanThreshold
		Logical=MultiCompare.PValue<LowerthanThreshold;
		Descriptors.Text(Logical)="p<"+MATLAB.SignificantFixedpoint(LowerthanThreshold,1);
		Logical=~Logical;
		Descriptors.Text(Logical)="p="+MATLAB.SignificantFixedpoint(MultiCompare.PValue(Logical),2);
	else
		Descriptors.Text="p="+MATLAB.SignificantFixedpoint(MultiCompare.PValue,2);
	end
	[Lines,Texts]=MATLAB.Graphics.PLine(Descriptors);
	HasPLineOffset=any(CompareGroup.Properties.VariableNames=="PLineOffset");
	for C=1:height(CompareGroup)
		if HasPLineOffset
			Lines(C).YData=Lines(C).YData+CompareGroup.PLineOffset(C);
			Texts(C).Position(2)=Texts(C).Position(2)+CompareGroup.PLineOffset(C);
		end
		%＊符号需要特殊字体才能正确显示
		Texts(C).FontName='Arial';
	end
	PLines=[Lines,Texts];
	MultiCompare{:,["PLine","PText"]}=PLines;
	Optional.MultiCompare=MultiCompare;
	LegendAvoid=[LegendAvoid(:);PLines(:)];
end
if Table2D
	Optional.Legend=legend(Bars,Data.Properties.VariableNames,Location=MATLAB.Graphics.OptimizedLegendLocation(LegendAvoid));
end
end
function [MinIndex,MaxIndex]=TableBoundsIndex(Data)
IndexBase=varfun(@numel,Data,OutputFormat='uniform');
IndexBase=cumsum(IndexBase(1:end-1));
[~,MinIndex]=varfun(@(Y)min(Y,[],2,'linear'),Data);
MinIndex{:,2:end}=MinIndex{:,2:end}+IndexBase;
[~,MaxIndex]=varfun(@(Y)max(Y,[],2,'linear'),Data);
MaxIndex{:,2:end}=MaxIndex{:,2:end}+IndexBase;
end
function ScatterLine=SingleScatterLine(Ax,Xs,Ys,LineType)
switch LineType
	case UniExp.Flags.LineType_Line
		ScatterLine=line(Ax,Xs(:),Ys(:),Marker='.');
	case UniExp.Flags.LineType_Patch
		ScatterLine=patch(Ax,Xs(:),Ys(:),NaN,Marker='.');
end
end
function [PLineAnchors,ScatterLine]=CellSingleSwarm(Ax,Xs,Ys)
PLineAnchors=table;
IndexBase=cellfun(@numel,Ys(:));
Xs=repelem(Xs(:),IndexBase);
IndexBase=cumsum(IndexBase(1:end-1));
[~,Index]=cellfun(@min,Ys);
Index(:)=Index(:)+IndexBase;
PLineAnchors.IndexMin=Index;
[~,Index]=cellfun(@max,Ys);
Index(:)=Index(:)+IndexBase;
PLineAnchors.IndexMax=Index;
ScatterLine=swarmchart(Ax,Xs(:),Ys(:),'.');
end

%[appendix]{"version":"1.0"}
%---
