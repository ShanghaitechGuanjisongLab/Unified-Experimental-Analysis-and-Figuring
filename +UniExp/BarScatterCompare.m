%[text] 用误差条形图和散点对两组采样数据进行比较，并显示差异显著性P值
%[text:tableOfContents]{"heading":"目录"}
%[text] ## 语法
%[text] ```matlabCodeExample
%[text] import UniExp.BarScatterCompare
%[text] 
%[text] BarScatterCompare(Data);
%[text] %对两组数据采样点作两个条形进行比较，显示误差条、样本点
%[text] 
%[text] BarScatterCompare(___,options.CompareGroups);
%[text] %与上述任意语法组合使用，额外指定要多重比较计算P值的分组对
%[text] 
%[text] BarScatterCompare(___,Ax);
%[text] %与上述任意语法组合使用，额外指定绘图目标坐标区
%[text] 
%[text] BarScatterCompare(___,Flag1,Flag2,Flag3…);
%[text] %与上述任意语法组合使用，额外指定绘图功能旗帜
%[text] 
%[text] BarScatterCompare(___,Name=Value);
%[text] %与上述任意语法组合使用，额外指定名称值参数
%[text] 
%[text] [___,Optional]=BarScatterCompare(___);
%[text] %与上述任意语法组合使用，返回可选的多重比较和图形对象
%[text] 
%[text] [___,Bars]=BarScatterCompare(___);
%[text] %与上述任意语法组合使用，返回条形对象
%[text] 
%[text] [___,ErrorBars]=BarScatterCompare(___);
%[text] %与上述任意语法组合使用，返回误差条对象
%[text] ```
%[text] ## 输入参数
%[text] #### Data，分组采样数据，可以是：
%[text] 实数/MATLAB.DataTypes.NDTable。如果使用NDTable，所有非单一维度的名称必须写满不能留空。可以是：
%[text] - (:,:)，第1维是配对重复样本，第2维是对照分组。如果有2个对照分组，将使用ttest；否则使用anova2
%[text] - (:,:,:)，第1维是跨两个分组维度的完全配对重复样本，第2维是对照分组（通常要做比较），第3维是平行分组（通常不作比较）。将使用anovan \
%[text] table，每列可以是：
%[text] - (:,1)real，第1维是配对重复样本，第2维是对照分组。如果有2个对照分组，将使用ttest；否则使用anova2
%[text] - (:,:)real，列内第2维是配对重复样本。此时必须将表的DimensionNames明确为\["平行","对照"\]或\["对照","平行"\]，表的第1维将被视为配对的，第2维不配对。不支持统计检验：CompareGroups不会包含PValue列，PText将绘制为空白占位符，后续可手动修改其文本。
%[text] - (:,1)cell，第1维是对照分组，第2维是平行分组，胞内是非配对重复样本(1,:)real。如果恰有2个对照分组、1个平行分组，将使用ttest2；否则将使用anovan \
%[text] cell，可以是
%[text] - 向量，胞外是对照分组，胞内是非配对重复样本(1,:)real。如果有2个对照分组，将使用ttest2；否则使用anova1
%[text] - 矩阵，第1维是对照分组，第2维是平行分组，胞内是非配对重复样本(1,:)real。将使用anovan \
%[text] struct，字段名是对照分组，字段值是非配对重复样本(1,:)real。如果有2个对照分组，将使用ttest2；否则使用anova1
%[text] 配对样本如果有缺失值可以用missing填充，不必因此降级为非配对语法。
%[text] #### Ax(1,1)matlab.graphics.axis.Axes=gca
%[text] 绘图目标坐标区
%[text] #### Flag1,Flag2,Flag3…(1,1)UniExp.Flags
%[text] 绘图功能旗帜，可选：
%[text] - ShowScatter，显示重复样本散点。对于配对重复样本，这些散点将被连接起来。
%[text] - LinkParallel，连接平行配对分组散点。仅当启用ShowScatter且Data存在平行分组时生效。 \
%[text] 以下两个旗帜只能二选一，仅在Data是配对重复样本且ShowScatter=true时有效，指定Optional.ScatterLines对象的类型，默认matlab.graphics.primitive.Line。Patch能更灵活地设置每段Marker点/线的颜色样式，但图例与Line不同：
%[text] - LineType\_Line，matlab.graphics.primitive.Line
%[text] - LineType\_Patch，matlab.graphics.primitive.Patch \
%[text] ### 名称值参数
%[text] #### CapSize(1,1)=0.5
%[text] 误差帽的宽度，相对于条形，例如设为1表示和条形等宽
%[text] #### options.CompareGroups table
%[text] 分组配对比较表，标识要将哪些分组配对计算P值，每行一对。默认不显示P值。包含以下列：
%[text] GroupPair，必需，为每个比较配对指定要比较的两个分组。根据Data类型不同：
%[text:table]{"ignoreHeader":true}
%[text] | <p align="center">Data类型</p> | <p align="center">GroupPair类型</p> |
%[text] | --- | --- |
%[text] | <p align="center">(:,:)实数</p><p align="center">cell向量</p> | <p align="center">(:,2)整数，要比较的对照分组序号</p> |
%[text] | <p align="center">(:,:,:)实数</p><p align="center">cell矩阵</p> | <p align="center">(:,2,2)整数，第2维是要比较的2个分组，第3维是要比较的\[对照分组序号,平行分组序号\]</p> |
%[text] | <p align="center">(:,:)NDTable</p><p align="center">table(:,1)real</p> | <p align="center">(:,2)整数或string，要比较的对照分组序号或名称</p> |
%[text] | <p align="center">(:,:,:)NDTable</p><p align="center">table(:,:)real</p><p align="center">table(:,1)cell</p> | <p align="center">(:,2,2)整数或string，第2维是要比较的2个分组，第3维是要比较的\[对照分组序号或名称,平行分组序号或名称\]</p><p align="center">或</p><p align="center">(:,2)table，两列分别对应对照分组和平行分组，每列是(:,2)整数或string，指定要比较的该维度分组序号或名称</p> |
%[text] | <p align="center">struct</p> | <p align="center">(:,2)string，要比较的对照分组名称</p> |
%[text:table]
%[text] PLineOffset(:,1)，可选。为每个配对计算的P值将显示在图上，有时这些显示字符可能发生重叠。使用此参数，为每个比较配对指定一个向上偏移值，手动垫高特定配对的P值显示位置，避免与其它P值重叠。数值单位与Y轴一致。
%[text] #### ObjectIndependence table
%[text] 指定图中三种对象在三个维度上的独立性，每格一个logical，true表示独立，false表示合成一个对象。可选包含名为Bars、ErrorBars、ScatterLines的三行，可选包含名为Sample、Parallel、Compare的三列。存在以下约束：
%[text:table]{"ignoreHeader":true}
%[text] |  | <p align="center">Sample</p> | <p align="center">Parallel</p> | <p align="center">Compare</p> |
%[text] | --- | --- | --- | --- |
%[text] | <p align="center">Bars</p> | <p align="center">只能false</p> | <p align="center">只能false</p> | <p align="center">存在平行维度时，只能true</p> |
%[text] | <p align="center">ErrorBars</p> | <p align="center">只能false</p> | <p align="center"></p> | <p align="center"></p> |
%[text] | <p align="center">ScatterLines</p> | Data是real、NDTable或table(:,1)real三种类型之一时，才能true | <p align="center">Data是real或NDTable类型且指定了LinkParallel旗帜时，只能false</p> | <p align="center">Data的对照分组存在配对关系时，只能false</p> |
%[text:table]
%[text] 不满足约束的设置会被直接忽略，不会报错。独立性有利于作图后设置不同的格式，但性能会降低。
%[text] #### PAnnotationRanges table
%[text] 为不同范围内的P值指定不同的标注方法，从小到大，一行一个范围，必须包含以下列：
%[text] - UpperBound(:,1)，本范围的上界（不含）以及下一行范围的下界（含）。但如果设为1，则1也在本范围内。
%[text] - Annotation(:,1)string，标注文本。设为missing的范围将显示"p="+MATLAB.SignificantFixedpoint(PValue,2)；设为""的范围将完全不绘制PLine和PText，CompareGroups的对应行将使用matlab.graphics.GraphicsPlaceholder对象占位。 \
%[text] 一个示例输入：
%[text:table]{"ignoreHeader":true}
%[text] | <p align="center">UpperBound</p> | <p align="center">Annotation</p> |
%[text] | --- | --- |
%[text] | <p align="center">0.001</p> | <p align="center">"p\<0.001"</p> |
%[text] | <p align="center">0.05</p> | <p align="center">"\*"</p> |
%[text] | <p align="center">0.1</p> | <p align="center">missing</p> |
%[text] | <p align="center">1</p> | <p align="center">"n.s."</p> |
%[text:table]
%[text] %[text:anchor:TMP_68ef] 默认所有范围均missing
%[text] ## 返回值
%[text] ### Bars(:,1)matlab.graphics.chart.primitive.Bar
%[text] 绘制的条形对象。
%[text] ### ErrorBars(:,:)matlab.graphics.chart.primitive.ErrorBar
%[text] 误差条对象。第1维对照分组，第2维平行分组
%[text] ### CapsizeRetune function\_handle
%[text] ErrorBars的误差帽宽度不会自动调整。如果其它自动布局变更使得误差帽宽度不再合适，调用此函数句柄可以重新调整，无输入无返回值。
%[text] ### Optional(1,1)struct
%[text] 可选输出，可选包含以下字段：
%[text] #### CompareGroups(:,2)table
%[text] 如果输入了CompareGroups，本输出与其行行对应；否则如果恰有2个对照分组，本输出每行对应一个平行分组的两个对照；否则不输出此字段。包含以下列：
%[text] - GroupPair，保留输入CompareGroups的同名列不变，或者两个对照分组
%[text] - PValue，该分组对两两比较的P值。Data如果是table(:,:)real，将不输出此列。
%[text] - PLine(:,1)matlab.graphics.primitive.Line，P值标注线，仅在输入了CompareGroups时存在
%[text] - PText(:,1)matlab.graphics.primitive.Text，P值标注文本，仅在输入了CompareGroups时存在。Data如果是table(:,:)real，此列将是空白占位符可供后续修改。 \
%[text] PLine和PText不会随后续布局调整自动优化位置，可使用MATLAB.Graphics.PLineRetune手动调整。
%[text] #### ScatterLines
%[text] 散点和连接线图形对象。仅在ShowScatter=true时存在。尺寸由ScatterlineMode决定。如果Data是非配对重复样本，返回类型是(:,:)matlab.graphics.chart.primitive.Scatter；如果是配对重复样本，类型由LineType决定。第1维对照分组，第2维平行分组，第3维重复样本。
%[text] #### Legend(1,1)matlab.graphics.illustration.Legend
%[text] 指向一个自动添加的图例，仅在Data是(:,:,:)NDTable、table(:,:)real或table(:,1)cell且有多于1个平行分组时才存在
function [Bars,ErrorBars,CapsizeRetune,Optional]=BarScatterCompare(Data,varargin)
import UniExp.Flags

%参数解析
ShowScatter=false;
LinkParallel=false;
Ax={};
LineType=UniExp.Flags.LineType_Line;
options=struct(CapSize=0.5,CompareGroups=missing,PAnnotationRanges=table(1,string(missing),'VariableNames',["UpperBound","Annotation"]));
for V=1:numel(varargin)
	Arg=varargin{V};
	if isa(Arg,'matlab.graphics.axis.Axes')
		Ax={Arg};
	elseif isa(Arg,'UniExp.Flags')
		switch Arg
			case UniExp.Flags.ShowScatter
				ShowScatter=true;
			case UniExp.Flags.LinkParallel
				LinkParallel=true;
			otherwise
				LineType=Arg;
		end
	else
		for NV=V:2:numel(varargin)
			options.(varargin{NV})=varargin{NV+1};
		end
		break;
	end
end
if~isfield(options,'ObjectIndependence')
	options.ObjectIndependence=table;
end
options.ObjectIndependence{:,setdiff(["Parallel","Compare","Sample"],options.ObjectIndependence.Properties.VariableNames)}=false;
options.ObjectIndependence{setdiff(["Bars","ErrorBars","ScatterLines"],options.ObjectIndependence.Properties.RowNames),:}=false;

%求MeanSem
NumParallel=1;
MissingCompareGroups=isequaln(options.CompareGroups,missing);
ShouldDrawPLines=~(isempty(options.CompareGroups)||MissingCompareGroups);
ShouldGenerateComparePairs=MissingCompareGroups&&nargout>2;
XNames=[];
if istabular(Data)
	if isreal(Data{:,1})
		if iscolumn(Data{:,1})
			[Mean,Sem]=MATLAB.DataFun.MeanSem(Data{:,:},1);
			[NumSamples,NumCompare]=size(Data);
			Mean=Mean.';
			Sem=Sem.';
			XNames=Data.Properties.VariableNames;
			if NumCompare==2&&ShouldGenerateComparePairs
				options.CompareGroups=table(XNames,'VariableNames',"GroupPair");
			end
		else
			[Mean,Sem]=MATLAB.DataTypes.VarFun(@(C)MATLAB.DataFun.MeanSem(C,2),Data);
			CompareParallel=isequaln(Data.Properties.DimensionNames,["对照","平行"]);
			Mean=Mean{:,:};
			Sem=Sem{:,:};
			if CompareParallel
				[NumCompare,NumParallel]=size(Data);
				XNames=Data.Properties.VariableNames;
				if NumCompare==2&&ShouldGenerateComparePairs
					[Compare,Parallel]=meshgrid(GetRowNamesOrIndex(Data),XNames);
					options.CompareGroups=table(table(Compare,Parallel),'VariableNames',"GroupPair");
				end
			else
				Mean=Mean.';
				Sem=Sem.';
				[NumParallel,NumCompare]=size(Data);
				XNames=Data.Properties.RowNames;
				if NumCompare==2&&ShouldGenerateComparePairs
					[Compare,Parallel]=meshgrid(Data.Properties.VariableNames,GetRowNamesOrIndex(Data));
					options.CompareGroups=table(table(Compare,Parallel),'VariableNames',"GroupPair");
				end
			end
			NumSamples=varfun(@width,Data,OutputFormat='uniform');
		end
	else
		[Mean,Sem]=cellfun(@MATLAB.DataFun.MeanSem,Data{:,:});
		[NumCompare,NumParallel]=size(Data);
		if NumCompare==2&&ShouldGenerateComparePairs
			[Compare,Parallel]=meshgrid(GetRowNamesOrIndex(Data),Data.Properties.VariableNames);
			options.CompareGroups=table(table(Compare,Parallel),'VariableNames',"GroupPair");
		end
		DataCell=Data{:,:};
		NumSamples=cellfun(@numel,DataCell);
		if NumParallel>1
			XNames=Data.Properties.VariableNames;
		else
			XNames=Data.Properties.RowNames;
		end
	end
elseif iscell(Data)
	[Mean,Sem]=cellfun(@MATLAB.DataFun.MeanSem,Data);
	[NumCompare,NumParallel]=size(Data);
	if NumCompare==2&&ShouldGenerateComparePairs
		options.CompareGroups=GenerateParallel12CompareGroups(NumParallel);
	end
	NumSamples=cellfun(@numel,Data);
elseif isstruct(Data)
	[Mean,Sem]=structfun(@MATLAB.DataFun.MeanSem,Data);
	NumCompare=numel(Mean);
	XNames=fieldnames(Data);
	if NumCompare==2&&ShouldGenerateComparePairs
		options.CompareGroups=table(XNames.','VariableNames',"GroupPair");
	end
	NumSamples=structfun(@numel,Data);
else
	if isreal(Data)
		[Mean,Sem]=MATLAB.DataFun.MeanSem(Data,1);
	else
		[Mean,Sem]=MATLAB.DataFun.MeanSem(Data.Data,1);
		XNames=Data.Dimensions.IndexNames{ndims(Data)};
	end
	Mean=permute(Mean,[2,3,1]);
	Sem=permute(Sem,[2,3,1]);
	[NumSamples,NumCompare,NumParallel]=size(Data);
	if NumCompare==2&&ShouldGenerateComparePairs
		options.CompareGroups=GenerateParallel12CompareGroups(NumParallel);
	end
end
HasCompareGroups=~(isempty(options.CompareGroups)||isequaln(options.CompareGroups,missing));

%画bar
if isvector(Mean)&&options.ObjectIndependence.Compare("Bars")
	hold(Ax{:},'on');
	Bars=arrayfun(@(X,M)bar(Ax{:},X,M),reshape(1:numel(Mean),size(Mean)),Mean);
else
	Bars=bar(Ax{:},Mean.').';
	hold on;
end
if isempty(Ax)
	Ax=gca;
else
	Ax=Ax{1};
end
Ax.TickLabelInterpreter='none';
if~isempty(XNames)
	xticks(Ax,1:numel(XNames));
	xticklabels(Ax,XNames);
end
Xs=reshape(vertcat(Bars.XEndPoints),NumCompare,NumParallel);%Compare×Parallel

%画errorbar
Ax.Units='points';
Negative=Sem;
Positive=Sem;
Negative(Mean>0)=missing;
Positive(Mean<0)=missing;
ObjectIndependence=options.ObjectIndependence("ErrorBars",:);
if ObjectIndependence.Parallel
	if ObjectIndependence.Compare
		ErrorBars=arrayfun(@(X,M,N,P)errorbar(Ax,X,M,N,P,LineStyle='none'),Xs,Mean,Negative,Positive);
	else
		if isvector(Mean)
			ErrorBars=arrayfun(@(X,M,N,P)errorbar(Ax,X,M,N,P,LineStyle='none'),Xs,Mean,Negative,Positive);
		else
			ErrorBars=errorbar(Ax,Xs,Mean,Negative,Positive,LineStyle='none');
		end
	end
else
	if ObjectIndependence.Compare
		if isvector(Mean)
			ErrorBars=arrayfun(@(X,M,N,P)errorbar(Ax,X,M,N,P,LineStyle='none'),Xs,Mean,Negative,Positive);
		else
			ErrorBars=errorbar(Ax,Xs.',Mean.',Negative.',Positive.',LineStyle='none').';
		end
	else
		ErrorBars=errorbar(Ax,Xs(:),Mean(:),Negative(:),Positive(:),LineStyle='none');
	end
end
if NumParallel==1%不能用numel(Bars)，会有独立性问题
	XJitterWidth=Bars(1).BarWidth;
else
	XJitterWidth=Bars(1).BarWidth*Bars(1).GroupWidth/NumParallel;
end
CapsizeRetune=@()set(ErrorBars,CapSize=Ax.Position(3)*XJitterWidth*options.CapSize/diff(xlim(Ax)));
CapsizeRetune();

%画ScatterLines
Optional=struct;
if ShowScatter
	ObjectIndependence=options.ObjectIndependence("ScatterLines",:);
	switch LineType
		case UniExp.Flags.LineType_Line
			TypedLinePatch=@(Xs,Ys)line(Ax,Xs,Ys);
		case UniExp.Flags.LineType_Patch
			TypedLinePatch=@(Xs,Ys)patch(Ax,Xs,Ys,NaN);
	end
	if istabular(Data)
		if isreal(Data{:,1})
			if ShouldDrawPLines
				PLineAnchors=table;%Compare×Parallel，因为Compare一定存在，Parallel不一定存在
			end
			if iscolumn(Data{:,1})
				Ys=Data{:,:}.';%Compare×Sample
				if ObjectIndependence.Sample
					Optional.ScatterLines=permute(TypedLinePatch(Xs,Ys),[1,3,2]);%1×1×Sample
					if ShouldDrawPLines
						PLineAnchors.Index=(1:NumCompare).';
						[PLineAnchors.ValueMin,Index]=min(Ys,[],2);%Compare×1
						PLineAnchors.ObjectMin(:)=Optional.ScatterLines(Index);
						[PLineAnchors.ValueMax,Index]=max(Ys,[],2);%Compare×1
						PLineAnchors.ObjectMax(:)=Optional.ScatterLines(Index);
					end
				else
					Xs=repmat(Xs,1,NumSamples);%Compare×Sample
					Xs(end+1,:)=missing;
					Ys(end+1,:)=missing;
					Optional.ScatterLines=TypedLinePatch(Xs(:),Ys(:));
					if ShouldDrawPLines
						[Value,Index]=min(Ys,[],2,'linear');
						PLineAnchors.ValueMin=Value(1:end-1);
						PLineAnchors.IndexMin=Index(1:end-1);
						[Value,Index]=max(Ys,[],2,'linear');
						PLineAnchors.ValueMax=Value(1:end-1);
						PLineAnchors.IndexMax=Index(1:end-1);
						PLineAnchors.Object(:)=Optional.ScatterLines;
					end
				end
			elseif CompareParallel
				Xs(end+1,:)=missing;
				Ys=Data;
				Ys{end+1,:}=missing;
				if ObjectIndependence.Parallel
					for P=NumParallel:-1:1
						YP=Ys{:,P};%Compare×Sample
						XP=repmat(Xs(:,P),1,width(Ys));%Compare×Sample
						Optional.ScatterLines(P,1)=TypedLinePatch(XP(:),YP(:));
						if ShouldDrawPLines
							[PLineAnchors.ValueMin(:,P),PLineAnchors.IndexMin(:,P)]=min(YP,[],2,'linear');
							[PLineAnchors.ValueMax(:,P),PLineAnchors.IndexMax(:,P)]=max(YP,[],2,'linear');
							PLineAnchors.Object(:,P)=Optional.ScatterLines(P,1);
						end
					end
				else
					Xs=repelem(Xs,1,NumSamples);
					if ShouldDrawPLines
						[MinValue,MinIndex,MaxValue,MaxIndex]=TableBoundsSingleIndex(Ys);
					end
					Ys=Ys{:,:};
					Optional.ScatterLines=TypedLinePatch(Xs(:),Ys(:));
					if ShouldDrawPLines
						PLineAnchors.IndexMin=MinIndex{1:end-1,:};
						PLineAnchors.IndexMax=MaxIndex{1:end-1,:};
						PLineAnchors.ValueMin=MinValue{1:end-1,:};
						PLineAnchors.ValueMax=MaxValue{1:end-1,:};
						PLineAnchors.Object(:)=Optional.ScatterLines;
					end
				end
			else
				if ObjectIndependence.Compare
					if ObjectIndependence.Parallel
						Ys=table2cell(Data).';%Compare×Parallel
						Optional.ScatterLines=arrayfun(@(X,Y)swarmchart(Ax,X,Y{:},XJitterWidth=XJitterWidth),Xs,Ys);
						if ShouldDrawPLines
							[PLineAnchors.ValueMin,PLineAnchors.IndexMin]=cellfun(@min,Ys);
							[PLineAnchors.ValueMax,PLineAnchors.IndexMax]=cellfun(@max,Ys);
							PLineAnchors.Object=Optional.ScatterLines;
						end
					else
						for C=NumCompare:-1:1
							Ys=Data{:,C}.';%Sample×Parallel
							Xs=repmat(Xs(C,:),height(Ys),1);%Sample×Parallel
							Optional.ScatterLines(C,1)=swarmchart(Ax,Xs(:),Ys(:),XJitterWidth=XJitterWidth);
							if ShouldDrawPLines
								[PLineAnchors.ValueMin(C,:),PLineAnchors.IndexMin(C,:)]=min(Ys,[],1,'linear');
								[PLineAnchors.ValueMax(C,:),PLineAnchors.IndexMax(C,:)]=max(Ys,[],1,'linear');
								PLineAnchors.Object(C)=Optional.ScatterLines(C,1);
							end
						end
					end
				else
					if ObjectIndependence.Parallel
						Optional.ScatterLines=swarmchart(Ax,repelem(Xs,NumSamples,1),Data{:,:}.',XJitterWidth=XJitterWidth);
						if ShouldDrawPLines
							IndexBase=cumsum(NumSamples(1:end-1));
							[Value,Index]=MATLAB.DataTypes.VarFun(@(Y)min(Y,[],2),Data);
							Index{:,2:end}=Index{:,2:end}+IndexBase;
							PLineAnchors.IndexMin=Index{:,:}.';
							PLineAnchors.ValueMin=Value{:,:}.';
							[~,Index]=MATLAB.DataTypes.VarFun(@(Y)max(Y,[],2),Data);
							Index{:,2:end}=Index{:,2:end}+IndexBase;
							PLineAnchors.IndexMax=Index{:,:}.';
							PLineAnchors.ValueMax=Value{:,:}.';
							PLineAnchors.Object=repmat(Optional.ScatterLines,height(PLineAnchors),1);
						end
					else
						Xs=repelem(Xs.',1,NumSamples);
						Ys=Data{:,:};
						Optional.ScatterLines=swarmchart(Ax,Xs(:),Ys(:),XJitterWidth=XJitterWidth);
						if ShouldDrawPLines
							[MinValue,MinIndex,MaxValue,MaxIndex]=TableBoundsSingleIndex(Data);
							PLineAnchors.IndexMin=MinIndex{:,:}.';
							PLineAnchors.IndexMax=MaxIndex{:,:}.';
							PLineAnchors.ValueMin=MinValue{:,:}.';
							PLineAnchors.ValueMax=MaxValue{:,:}.';
							PLineAnchors.Object(:)=Optional.ScatterLines;
						end
					end
				end
			end
		else
			if ShouldDrawPLines
				[Optional.ScatterLines,PLineAnchors]=CellSwarm(Ax,Xs,DataCell,ObjectIndependence,NumSamples,XJitterWidth);
			else
				[Optional.ScatterLines]=CellSwarm(Ax,Xs,DataCell,ObjectIndependence,NumSamples,XJitterWidth);
			end
		end
	elseif iscell(Data)
		if ShouldDrawPLines
			[Optional.ScatterLines,PLineAnchors]=CellSwarm(Ax,Xs,Data,ObjectIndependence,NumSamples,XJitterWidth);
		else
			[Optional.ScatterLines]=CellSwarm(Ax,Xs,Data,ObjectIndependence,NumSamples,XJitterWidth);
		end
	elseif isstruct(Data)
		DataCell=struct2cell(Data);
		if ShouldDrawPLines
			[Optional.ScatterLines,PLineAnchors]=CellSwarm(Ax,Xs,DataCell,ObjectIndependence,NumSamples,XJitterWidth);
		else
			[Optional.ScatterLines]=CellSwarm(Ax,Xs,DataCell,ObjectIndependence,NumSamples,XJitterWidth);
		end
	else
		if isa(Data,'MATLAB.DataTypes.NDTable')
			Ys=Data.Data;
		else
			Ys=Data;
		end
		if ShouldDrawPLines
			PLineAnchors=table;
		end
		if LinkParallel
			if ObjectIndependence.Sample
				Optional.ScatterLines=reshape(TypedLinePatch(Xs(:),reshape(Ys,NumSamples,[]).'),1,1,[]);
				if ShouldDrawPLines
					PLineAnchors.Index=reshape(1:NumCompare*NumParallel,NumCompare,NumParallel);
					[Value,Index]=min(Ys,[],1);
					PLineAnchors.ObjectMin=reshape(Optional.ScatterLines(Index),NumCompare,NumParallel);
					PLineAnchors.ValueMin=reshape(Value,NumCompare,NumParallel);
					[Value,Index]=max(Ys,[],1);
					PLineAnchors.ObjectMax=reshape(Optional.ScatterLines(Index),NumCompare,NumParallel);
					PLineAnchors.ValueMax=reshape(Value,NumCompare,NumParallel);
				end
			else
				Xs=repmat([Xs(:);missing],1,NumSamples);
				Ys=reshape(permute(Ys,[2,3,1]),[],NumSamples);
				Ys(end+1,:)=missing;
				Optional.ScatterLines=TypedLinePatch(Xs(:),Ys(:));
				if ShouldDrawPLines
					[Value,Index]=min(Ys,[],2,'linear');
					PLineAnchors.IndexMin=reshape(Index(1:end-1),NumCompare,NumParallel);
					PLineAnchors.ValueMin=reshape(Value(1:end-1),NumCompare,NumParallel);
					[Value,Index]=max(Ys,[],2,'linear');
					PLineAnchors.IndexMax=reshape(Index(1:end-1),NumCompare,NumParallel);
					PLineAnchors.ValueMax=reshape(Value(1:end-1),NumCompare,NumParallel);
					PLineAnchors.Object(:)=Optional.ScatterLines;
				end
			end
		else
			CompareIndex=1:NumCompare;
			if ObjectIndependence.Sample
				if ObjectIndependence.Parallel
					Optional.ScatterLines=reshape(TypedLinePatch(repmat(Xs,1,NumSamples),reshape(permute(Ys,[2,3,1]),NumCompare,[])),1,NumParallel,NumSamples);
					if ShouldDrawPLines
						PLineAnchors.Index=repmat(CompareIndex.',1,NumParallel);
						[Value,Index]=min(Ys,[],1);
						PLineAnchors.ObjectMin=reshape(Optional.ScatterLines(reshape((Index-1)*NumParallel,NumCompare,NumParallel)+(1:NumParallel)),NumCompare,NumParallel);
						PLineAnchors.ValueMin=permute(Value,[2,3,1]);
						[Value,Index]=max(Ys,[],1);
						PLineAnchors.ObjectMax=reshape(Optional.ScatterLines(reshape((Index-1)*NumParallel,NumCompare,NumParallel)+(1:NumParallel)),NumCompare,NumParallel);
						PLineAnchors.ValueMax=permute(Value,[2,3,1]);
					end
				else
					Xs(end+1,:)=missing;
					Ys(:,end+1,:)=missing;
					Optional.ScatterLines=reshape(TypedLinePatch(Xs(:),Ys(:,:).'),1,1,[]);
					if ShouldDrawPLines
						PLineAnchors.Index=reshape(1:numel(Xs),size(Xs));
						PLineAnchors.Index(end,:)=[];
						[Value,Index]=min(Ys,[],1);
						PLineAnchors.ObjectMin=reshape(Optional.ScatterLines(Index(:,CompareIndex,:)),NumCompare,NumParallel);
						PLineAnchors.ValueMin=reshape(Value(:,CompareIndex,:),NumCompare,NumParallel);
						[Value,Index]=max(Ys,[],1);
						PLineAnchors.ObjectMax=reshape(Optional.ScatterLines(Index(:,CompareIndex,:)),NumCompare,NumParallel);
						PLineAnchors.ValueMax=reshape(Value(:,CompareIndex,:),NumCompare,NumParallel);
					end
				end
			else
				Xs(end+1,:)=missing;
				Ys(:,end+1,:)=missing;
				if ObjectIndependence.Parallel
					Optional.ScatterLines=TypedLinePatch(repmat(Xs,NumSamples,1),reshape(permute(Ys,[2,1,3]),[],NumParallel));
					if ShouldDrawPLines
						PLineAnchors.Object=repmat(Optional.ScatterLines,NumCompare,1);
						[Value,Index]=min(Ys,[],1);
						PLineAnchors.IndexMin=reshape((Index(:,CompareIndex,:)-1)*(NumCompare+1)+CompareIndex,NumCompare,NumParallel);
						PLineAnchors.ValueMin=reshape(Value(:,CompareIndex,:),NumCompare,NumParallel);
						[Value,Index]=max(Ys,[],1);
						PLineAnchors.IndexMax=reshape((Index(:,CompareIndex,:)-1)*(NumCompare+1)+CompareIndex,NumCompare,NumParallel);
						PLineAnchors.ValueMax=reshape(Value(:,CompareIndex,:),NumCompare,NumParallel);
					end
				else
					Ys=permute(Ys,[2,3,1]);
					Optional.ScatterLines=TypedLinePatch(repmat(Xs(:),NumSamples,1),Ys(:));
					if ShouldDrawPLines
						[Value,Index]=min(Ys,[],3,'linear');
						PLineAnchors.IndexMin=Index(CompareIndex,:);
						PLineAnchors.ValueMin=Value(CompareIndex,:);
						[Value,Index]=max(Ys,[],3,'linear');
						PLineAnchors.IndexMax=Index(CompareIndex,:);
						PLineAnchors.ValueMax=Value(CompareIndex,:);
						PLineAnchors.Object(:)=Optional.ScatterLines;
					end
				end
			end
		end
	end
elseif ShouldDrawPLines
	PLineAnchors=table;
	PLineAnchors.ValueMin=Mean-Negative;
	PLineAnchors.ValueMin(ismissing(PLineAnchors.ValueMin))=0;
	PLineAnchors.ValueMax=Mean+Positive;
	PLineAnchors.ValueMax(ismissing(PLineAnchors.ValueMax))=0;
	if isscalar(ErrorBars)
		PLineAnchors.Index=reshape(1:NumCompare*NumParallel,NumCompare,NumParallel);
		PLineAnchors.Object(:)=ErrorBars;
	elseif iscolumn(ErrorBars)
		PLineAnchors.Object=ErrorBars;
		PLineAnchors.Index=repmat(1:NumParallel,NumCompare,1);
	elseif isrow(ErrorBars)
		PLineAnchors.Object=repmat(ErrorBars,NumCompare,1);
		PLineAnchors.Index(:)=1:NumCompare;
	else
		PLineAnchors.Object=ErrorBars;
	end
end

LegendAvoid=Bars;
%算统计量、画P值线
warning off stats:multcompare:IgnoringRandomEffects
if HasCompareGroups
	if istabular(Data)
		if isreal(Data{:,1})
			if iscolumn(Data{:,1})
				if numel(Data)==2
					[~,options.CompareGroups.PValue(:)]=ttest(Data{:,1},Data{:,2});
					if ShouldDrawPLines
						Descriptors=GeneratePLineDescriptors(GroupPairNumeralize(options.CompareGroups.GroupPair,XNames),PLineAnchors);
					end
				else
					[~,~,MultiCompare]=anova2(Data{:,:},1,'off');
					MultiCompare=multcompare(MultiCompare,Display='off');
					GroupPair=GroupPairNumeralize(options.CompareGroups.GroupPair,XNames);
					[~,Index]=ismember(GroupPair,MultiCompare(:,1:2),'rows');
					options.CompareGroups.PValue=MultiCompare(Index,6);
					if ShouldDrawPLines
						Descriptors=GeneratePLineDescriptors(GroupPair,PLineAnchors);
					end
				end
			else
				%table(:,:)real不支持P值计算
				if CompareParallel
					[CompareNames,ParallelNames]=deal(GetRowNamesOrIndex(Data),Data.Properties.VariableNames);
				else
					[ParallelNames,CompareNames]=deal(GetRowNamesOrIndex(Data),Data.Properties.VariableNames);
				end
				if ShouldDrawPLines
					Descriptors=GeneratePLineDescriptors(GroupPairNumeralize(options.CompareGroups.GroupPair,CompareNames,ParallelNames),PLineAnchors);
				end
			end
		else
			if numel(Data)==2
				[~,options.CompareGroups.PValue(:)]=ttest2(DataCell{:});
				if ShouldDrawPLines
					Descriptors=GeneratePLineDescriptors(GroupPairNumeralize(options.CompareGroups.GroupPair,Data.Properties.RowNames,Data.Properties.VariableNames),PLineAnchors);
				end
			else
				ParallelNames=Data.Properties.VariableNames;%画Legend用
				[Parallel,Compare]=meshgrid(ParallelNames,GetRowNamesOrIndex(Data));
				options.CompareGroups.PValue=UniExp.TabularAnovaN([DataCell{:}],table(repelem(Compare(:),NumSamples),repelem(Parallel(:),NumSamples),'VariableNames',["Compare","Parallel"]),Comparison=GroupPairTabularize(options.CompareGroups.GroupPair,Data.Properties.RowNames,ParallelNames),Display=false).PValue;
				if ShouldDrawPLines
					Descriptors=GeneratePLineDescriptors(GroupPairNumeralize(options.CompareGroups.GroupPair,Data.Properties.RowNames,ParallelNames),PLineAnchors);
				end
			end
		end
	elseif iscell(Data)
		if numel(Data)==2
			[~,options.CompareGroups.PValue(:)]=ttest2(Data{:});
		else
			[Parallel,Compare]=meshgrid(1:NumParallel,1:NumCompare);
			options.CompareGroups.PValue=UniExp.TabularAnovaN([Data{:}],table(repelem(Compare(:),NumSamples(:)),repelem(Parallel(:),NumSamples(:)),'VariableNames',["Compare","Parallel"]),Comparison=GroupPairTabularize(options.CompareGroups.GroupPair),Display=false).PValue;
		end
		if ShouldDrawPLines
			Descriptors=GeneratePLineDescriptors(GroupPairNumeralize(options.CompareGroups.GroupPair),PLineAnchors);
		end
	elseif isstruct(Data)
		if numel(DataCell)==2
			[~,options.CompareGroups.PValue(:)]=ttest2(DataCell{:});
		else
			options.CompareGroups.PValue=UniExp.TabularAnovaN([DataCell{:}],table(repelem(XNames,NumSamples),'VariableNames',"Compare"),Comparison=GroupPairTabularize(options.CompareGroups.GroupPair,XNames),Display=false).PValue;
		end
		if ShouldDrawPLines
			Descriptors=GeneratePLineDescriptors(GroupPairNumeralize(options.CompareGroups.GroupPair,XNames),PLineAnchors);
		end
	else
		if isreal(Data)
			DataTensor=Data;
			CompareNames=1:NumCompare;
			ParallelNames=1:NumParallel;
			CPNames={};
		else
			DataTensor=Data.Data;
			CPNames=Data.Dimensions.IndexNames(2:3);
			[CompareNames,ParallelNames]=CPNames{:};
		end
		if NumCompare*NumParallel==2
			[~,options.CompareGroups.PValue(:)]=ttest(DataTensor(:,1),DataTensor(:,2));
		else
			[Sample,Compare,Parallel]=ndgrid(1:NumSamples,CompareNames,ParallelNames);
			options.CompareGroups.PValue=UniExp.TabularAnovaN(DataTensor(:),table(Sample(:),Compare(:),Parallel(:),'VariableNames',["Sample","Compare","Parallel"]),Random="Sample",Comparison=GroupPairTabularize(options.CompareGroups.GroupPair,CPNames{:}),Display=false,Model=array2table([0,1,0;0,0,1;0,1,1;1,0,0],VariableNames=["Sample","Compare","Parallel"])).PValue;
		end
		if ShouldDrawPLines
			Descriptors=GeneratePLineDescriptors(GroupPairNumeralize(options.CompareGroups.GroupPair,CPNames{:}),PLineAnchors);
		end
	end
	if ShouldDrawPLines
		HasColumns=ismember(["PValue","PLineOffset"],options.CompareGroups.Properties.VariableNames);
		if HasColumns(1)
			if options.PAnnotationRanges.UpperBound(end)==1
				options.PAnnotationRanges.UpperBound(end)=2;
			end
			options.CompareGroups.PValue(ismissing(options.CompareGroups.PValue))=1;
			Logical=options.CompareGroups.PValue<options.PAnnotationRanges.UpperBound.';
			Logical(:,end+1)=~Logical(:,end);
			Logical(:,2:end-1)=Logical(:,2:end-1)&~Logical(:,1:end-2);
			[~,Index]=max(Logical,[],2);
			Descriptors.Text=options.PAnnotationRanges.Annotation(Index);
			Logical=ismissing(Descriptors.Text);
			Descriptors.Text(Logical)="p="+MATLAB.SignificantFixedpoint(options.CompareGroups.PValue(Logical),2);
			Logical=Descriptors.Text~="";
			[Lines,Texts]=MATLAB.Graphics.PLine(Descriptors(Logical,:));

		else
			Descriptors.Text(:)=string(missing);%text函数不支持missing类型
			[Lines,Texts]=MATLAB.Graphics.PLine(Descriptors);
		end
		set(Texts,FontName='Arial');
		if HasColumns(2)
			PLineOffset=options.CompareGroups.PLineOffset;
			options.CompareGroups.PLineOffset=[];
			if HasColumns(1)
				PLineOffset=PLineOffset(Logical);
			end
			for C=1:height(options.CompareGroups)
				Lines(C).YData=Lines(C).YData+PLineOffset(C);
				Texts(C).Position(2)=Texts(C).Position(2)+PLineOffset(C);
			end
		end
		PLines=[Lines,Texts];
		if HasColumns(1)
			RealPLines=gobjects(height(Logical),2);
			RealPLines(Logical,:)=PLines;
			PLines=RealPLines;
		end
		options.CompareGroups{:,["PLine","PText"]}=PLines;
		LegendAvoid=[LegendAvoid(:);PLines(:)];
	end
end
Optional.CompareGroups=options.CompareGroups;
if exist('CompareNames','var')&&~isscalar(CompareNames)&&~isnumeric(CompareNames)
	Optional.Legend=legend(Bars,CompareNames,Location=MATLAB.Graphics.OptimizedLegendLocation(LegendAvoid));
end
end
function [MinValue,MinIndex,MaxValue,MaxIndex]=TableBoundsSingleIndex(Data)
IndexBase=varfun(@numel,Data,OutputFormat='uniform');
IndexBase=cumsum(IndexBase(1:end-1));
[MinValue,MinIndex]=MATLAB.DataTypes.VarFun(@(Y)min(Y,[],2,'linear'),Data);
MinIndex{:,2:end}=MinIndex{:,2:end}+IndexBase;
[MaxValue,MaxIndex]=MATLAB.DataTypes.VarFun(@(Y)max(Y,[],2,'linear'),Data);
MaxIndex{:,2:end}=MaxIndex{:,2:end}+IndexBase;
end
function [ScatterLines,PLineAnchors]=CellSwarm(Ax,Xs,Ys,ObjectIndependence,NumSamples,XJitterWidth)
HasCompareGroups=nargout>1;
if HasCompareGroups
	PLineAnchors=table;
	[PLineAnchors.ValueMin,PLineAnchors.IndexMin]=cellfun(@min,Ys);
	[PLineAnchors.ValueMax,PLineAnchors.IndexMax]=cellfun(@max,Ys);
end
if ObjectIndependence.Compare
	if ObjectIndependence.Parallel
		ScatterLines=arrayfun(@(X,Y)swarmchart(Ax,X,Y{:}),Xs,Ys,XJitterWidth=XJitterWidth);
		if HasCompareGroups
			PLineAnchors.Object=ScatterLines;
		end
	else
		for C=height(Ys):-1:1
			ScatterLines(C,1)=swarmchart(Ax,repelem(Xs(C,:),NumSamples(C,:)),[Ys{C,:}],XJitterWidth=XJitterWidth);
		end
		if HasCompareGroups
			IndexBase=cumsum(NumSamples(:,1:end-1),2);
			PLineAnchors.IndexMin(:,2:end)=PLineAnchors.IndexMin(:,2:end)+IndexBase;
			PLineAnchors.IndexMax(:,2:end)=PLineAnchors.IndexMax(:,2:end)+IndexBase;
			PLineAnchors.Object=ScatterLines;
		end
	end
else
	if ObjectIndependence.Parallel
		for P=width(Ys):-1:1
			ScatterLines(1,P)=swarmchart(Ax,repelem(Xs(:,P),NumSamples(:,P)),[Ys{:,P}],XJitterWidth=XJitterWidth);
		end
		if HasCompareGroups
			IndexBase=cumsum(NumSamples(1:end-1,:),1);
			PLineAnchors.IndexMin(2:end,:)=PLineAnchors.IndexMin(2:end,:)+IndexBase;
			PLineAnchors.IndexMax(2:end,:)=PLineAnchors.IndexMax(2:end,:)+IndexBase;
			PLineAnchors.Object=repmat(ScatterLines,height(PLineAnchors),1);
		end
	else
		ScatterLines=swarmchart(Ax,repelem(Xs(:),NumSamples(:)),[Ys{:}],XJitterWidth=XJitterWidth);
		if HasCompareGroups
			IndexBase=cumsum(NumSamples(1:end-1));
			PLineAnchors.IndexMin(2:end)=PLineAnchors.IndexMin(2:end)+IndexBase;
			PLineAnchors.IndexMax(2:end)=PLineAnchors.IndexMax(2:end)+IndexBase;
			PLineAnchors.Object(:)=ScatterLines;
		end
	end
end
end
function RowNI=GetRowNamesOrIndex(Table)
RowNI=Table.Properties.RowNames;
if isempty(RowNI)
	RowNI=1:height(Table);
end
end
function CompareGroups=GenerateParallel12CompareGroups(NumParallel)
if NumParallel==1
	CompareGroups=table(1:2,'VariableNames',"GroupPair");
else
	[Compare,Parallel]=meshgrid(1:2,1:NumParallel);
	CompareGroups=table(cat(3,Compare,Parallel),'VariableNames',"GroupPair");
end
end
function Descriptors=GeneratePLineDescriptors(NumericGroupPair,PLineAnchors)
Descriptors=table;
[NumGroups,NumDimensions]=size(NumericGroupPair,1,3);
UnstableColumns=["IndexMin","IndexMax","ObjectMin","ObjectMax"];
BackupColumns=["Index","Index","Object","Object"];
LackColumns=~ismember(["Index",UnstableColumns],PLineAnchors.Properties.VariableNames);
if LackColumns(1)
	PLineAnchors.Index(:)=1;
end
for C=1:4
	if LackColumns(C+1)
		PLineAnchors.(UnstableColumns(C))=PLineAnchors.(BackupColumns(C));
	end
end
switch NumDimensions
	case 1
		if~iscolumn(PLineAnchors.IndexMax)
			UniExp.Exception.Dimensions_of_GroupPair_and_Data_does_not_match.Throw("Data包含平行分组，而GroupPair没有指定平行分组标识");
		end
		for G=NumGroups:-1:1
			MinValue=min(PLineAnchors.ValueMin(NumericGroupPair(G,1:2)));
			MaxValue=max(PLineAnchors.ValueMax(NumericGroupPair(G,1:2)));
			if MinValue>=0||(MaxValue>0&&MaxValue<=abs(MinValue))
				Descriptors(G,["IndexA","ObjectA"])=PLineAnchors(NumericGroupPair(G,1),["IndexMax","ObjectMax"]);
				Descriptors(G,["IndexB","ObjectB"])=PLineAnchors(NumericGroupPair(G,2),["IndexMax","ObjectMax"]);
			else
				Descriptors(G,["IndexA","ObjectA"])=PLineAnchors(NumericGroupPair(G,1),["IndexMin","ObjectMin"]);
				Descriptors(G,["IndexB","ObjectB"])=PLineAnchors(NumericGroupPair(G,2),["IndexMin","ObjectMin"]);
			end
		end
	case 2
		ColumnWidths=varfun(@width,PLineAnchors(:,UnstableColumns),OutputFormat='uniform');
		NumParallel=max(ColumnWidths);
		for C=1:4
			if ColumnWidths(C)<NumParallel
				PLineAnchors.(UnstableColumns(C))=repmat(PLineAnchors.(UnstableColumns(C)),1,NumParallel);
			end
		end
		try
			for G=NumGroups:-1:1
				MinValue=min([PLineAnchors.ValueMin(NumericGroupPair(G,1,1),NumericGroupPair(G,1,2)),PLineAnchors.ValueMin(NumericGroupPair(G,2,1),NumericGroupPair(G,2,2))]);
				MaxValue=min([PLineAnchors.ValueMax(NumericGroupPair(G,1,1),NumericGroupPair(G,1,2)),PLineAnchors.ValueMax(NumericGroupPair(G,2,1),NumericGroupPair(G,2,2))]);
				if MinValue>=0||(MaxValue>0&&MaxValue<=abs(MinValue))
					Descriptors.IndexA(G)=PLineAnchors.IndexMax(NumericGroupPair(G,1,1),NumericGroupPair(G,1,2));
					Descriptors.ObjectA(G)=PLineAnchors.ObjectMax(NumericGroupPair(G,1,1),NumericGroupPair(G,1,2));
					Descriptors.IndexB(G)=PLineAnchors.IndexMax(NumericGroupPair(G,2,1),NumericGroupPair(G,2,2));
					Descriptors.ObjectB(G)=PLineAnchors.ObjectMax(NumericGroupPair(G,2,1),NumericGroupPair(G,2,2));
				else
					Descriptors.IndexA(G)=PLineAnchors.IndexMin(NumericGroupPair(G,1,1),NumericGroupPair(G,1,2));
					Descriptors.ObjectA(G)=PLineAnchors.ObjectMin(NumericGroupPair(G,1,1),NumericGroupPair(G,1,2));
					Descriptors.IndexB(G)=PLineAnchors.IndexMin(NumericGroupPair(G,2,1),NumericGroupPair(G,2,2));
					Descriptors.ObjectB(G)=PLineAnchors.ObjectMin(NumericGroupPair(G,2,1),NumericGroupPair(G,2,2));
				end
			end
		catch ME
			if ME.identifier=="MATLAB:badsubscript"
				MaxSpecified=max(NumericGroupPair(:,:,2),[],'all');
				MaxAllowed=size(PLineAnchors.ValueMin,2);
				if MaxSpecified>MaxAllowed
					UniExp.Exception.Dimensions_of_GroupPair_and_Data_does_not_match.Throw(sprintf('Data只有%u个平行分组，CompareGroups却指定要比较第%u个平行分组',MaxAllowed,MaxSpecified));
				end
				MaxSpecified=max(NumericGroupPair(:,:,1),[],'all');
				MaxAllowed=size(PLineAnchors.ValueMin,1);
				if MaxSpecified>MaxAllowed
					UniExp.Exception.Dimensions_of_GroupPair_and_Data_does_not_match.Throw(sprintf('Data只有%u个对照分组，CompareGroups却指定要比较第%u个对照分组',MaxAllowed,MaxSpecified));
				end
				ME.rethrow;
			end
		end
end
end
function Numeric=GroupPairNumeralize(GroupPair,CompareNames,ParallelNames)
if isstring(GroupPair)
	[~,Numeric]=ismember(GroupPair(:,:,1),CompareNames);
	if size(GroupPair,3)>1
		[~,Numeric(:,:,2)]=ismember(GroupPair(:,:,2),ParallelNames);
	end
elseif istabular(GroupPair)
	if isstring(GroupPair{:,1})
		[~,Numeric]=ismember(GroupPair{:,1},CompareNames);
	else
		Numeric=GroupPair{:,1};
	end
	if width(GroupPair)>1
		if isstring(GroupPair{:,2})
			[~,Numeric(:,:,2)]=ismember(GroupPair{:,2},ParallelNames);
		else
			Numeric(:,:,2)=GroupPair{:,2};
		end
	end
else
	Numeric=GroupPair;
end
end
function Tabular=GroupPairTabularize(GroupPair,CompareNames,ParallelNames)
if istabular(GroupPair)
	Tabular=GroupPair;
	if width(GroupPair)>1
		Tabular.Properties.VariableNames=["Compare","Parallel"];
	else
		Tabular.Properties.VariableNames="Compare";
	end
else
	if size(GroupPair,3)>1
		Tabular=table(GroupPair(:,:,1),GroupPair(:,:,2),'VariableNames',["Compare","Parallel"]);
	else
		Tabular=table(GroupPair,'VariableNames',"Compare");
	end
end
if nargin>1&&isreal(Tabular.Compare)
	Tabular.Compare=reshape(CompareNames(Tabular.Compare),size(Tabular.Compare));
end
if nargin>2&&isreal(Tabular.Parallel)
	Tabular.Parallel=reshape(ParallelNames(Tabular.Parallel),size(Tabular.Parallel));
end
end

%[appendix]{"version":"1.0"}
%---
