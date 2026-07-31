function fig = Uncertain_times_figure(atlasFile, exportFile)
%UNCERTAIN_TIMES_FIGURE  Make a 16:9, three-panel summary figure for
% (Neuro)scientific communication as Participatory Sense-Making 
% in Radically Uncertain Times manuscript.
%
%   fig = Uncertain_times_figure(atlasFile, exportFile)
%
%   atlasFile  : path to the attached PNG. The script uses it as an icon
%                atlas and crops the hand-drawn illustrations directly.
%                If omitted, the script looks for the original filename in
%                the current folder.
%   exportFile : optional output filename, e.g. 'masterDrawing.png' or
%                'masterDrawing.pdf'. If omitted, no file is exported.
%
%   Example:
%       Uncertain_times_figure('masterDrawing.png','Figure1_PUS.png');
%
% Francisco J. Parada, Ph.D.
% francisco.parada@udp.cl
% May 2026



if nargin < 1 || isempty(atlasFile)
    atlasFile = 'masterDrawing.png';
end
if nargin < 2
    exportFile = '';
end

% -------------------------------------------------------------------------
% Read icon atlas, if available.
% -------------------------------------------------------------------------
atlas = [];
if exist(atlasFile,'file') == 2
    atlas = im2double(imread(atlasFile));
    if size(atlas,3) > 3
        atlas = atlas(:,:,1:3);
    end
else
    warning('Icon atlas not found: %s. Drawing text placeholders instead.', atlasFile);
end

% Pixel coordinates are calibrated to the attached 1692 x 930 PNG.
% Rectangles are [x y width height], with origin at the top-left of the PNG.
srcSize = [1692 930];
R.virus       = px2norm([  70 195 105  119], srcSize);
R.megaphone   = px2norm([  70 318 110  100], srcSize);
R.scales      = px2norm([  70 430 120  90], srcSize);
R.polar       = px2norm([  65 525 145  65], srcSize);
R.phone       = px2norm([  80 615 110  95], srcSize);
R.institution = px2norm([  50 720 155  95], srcSize);
R.bScientist  = px2norm([ 575 215 110 130], srcSize);
R.document    = px2norm([ 735 230 105 120], srcSize);
R.bPublic     = px2norm([ 895 235 135 110], srcSize);
R.cScientist  = px2norm([1305 110  95  77.5], srcSize);
R.cPublic     = px2norm([1110 344 110 90], srcSize);
R.cEnv        = px2norm([1484 350 125  82], srcSize);

% -------------------------------------------------------------------------
% Canvas.
% -------------------------------------------------------------------------
FONT = 'Times New Roman';
rng(7,'twister');

fig = figure('Color','w', ...
    'Units','pixels', ...
    'Position',[100 100 1600 900], ...
    'Renderer','opengl');

ax = axes('Parent',fig, ...
    'Units','normalized', ...
    'Position',[0 0 1 1], ...
    'XLim',[0 16], ...
    'YLim',[0 9], ...
    'YDir','reverse', ...
    'Visible','off');
hold(ax,'on');
pbaspect(ax,[16 9 1]);

black = [0.04 0.04 0.04];
cream = [0.985 0.955 0.875];
cream2 = [0.975 0.945 0.855];
grayInk = [0.45 0.42 0.36];

% -------------------------------------------------------------------------
% Titles.
% -------------------------------------------------------------------------
fontSize = 27.5;
text(ax,0.35,0.43,'A','FontName',FONT,'FontSize',fontSize ,'FontWeight','bold', ...
    'Color',black,'HorizontalAlignment','left','VerticalAlignment','middle');
text(ax,0.88,0.43,'Context','FontName',FONT,'FontSize',fontSize ,'FontWeight','bold', ...
    'Color',black,'HorizontalAlignment','left','VerticalAlignment','middle');

text(ax,5.45,0.43,'B','FontName',FONT,'FontSize',fontSize ,'FontWeight','bold', ...
    'Color',black,'HorizontalAlignment','left','VerticalAlignment','middle');
text(ax,5.95,0.43,'Insufficient model','FontName',FONT,'FontSize',fontSize ,'FontWeight','bold', ...
    'Color',black,'HorizontalAlignment','left','VerticalAlignment','middle');

text(ax,10.65,0.43,'C','FontName',FONT,'FontSize',fontSize ,'FontWeight','bold', ...
    'Color',black,'HorizontalAlignment','left','VerticalAlignment','middle');
text(ax,11.15,0.43,'Proposed model','FontName',FONT,'FontSize',fontSize ,'FontWeight','bold', ...
    'Color',black,'HorizontalAlignment','left','VerticalAlignment','middle');

% -------------------------------------------------------------------------
% Panel A: Context.
% -------------------------------------------------------------------------
boxA = [0.28 0.88 4.42 7.38];
drawPaperBox(ax,boxA(1),boxA(2),boxA(3),boxA(4),cream,black,1.9,0.08,70);

drawRibbon(ax,0.55,1.23,3.85,0.65,'Uncertain times',FONT,black,cream2);

iconX = 0.72; iconW = 0.88;
textX = 2.03;
rowsY = [2.18 3.08 4.00 4.92 5.84 6.76];
labels = {'pandemic aftermath','misinformation','inequality','polarization', ...
    'technological ecologies','institutional fragility'};
rects = {R.virus,R.megaphone,R.scales,R.polar,R.phone,R.institution};
heights = [0.82 0.70 0.78 0.72 0.72 0.76];
for k = 1:numel(labels)
    drawAtlasIcon(ax,atlas,rects{k},iconX,rowsY(k)-heights(k)/2,iconW,heights(k));
    text(ax,textX,rowsY(k),labels{k},'FontName',FONT,'FontSize',22, ...
        'Color',black,'HorizontalAlignment','left','VerticalAlignment','middle');
end

% -------------------------------------------------------------------------
% Panel B: Insufficient model.
% -------------------------------------------------------------------------
fontSize = 20;
drawAtlasIcon(ax,atlas,R.bScientist,5.55,2.08,1.05,1.18);
text(ax,6.03,3.47,sprintf('Scientist /\nScience'),'FontName',FONT, ...
    'FontSize',fontSize,'FontWeight','bold','HorizontalAlignment','center', ...
    'VerticalAlignment','middle','Color',black);

drawArrow(ax,[6.68 2.72],[7.10 2.72],black,2.0,0.12,0.10);
drawAtlasIcon(ax,atlas,R.document,7.22,2.30,0.86,0.92);
text(ax,7.65,3.47,'Information','FontName',FONT,'FontSize',fontSize, ...
    'FontWeight','bold','HorizontalAlignment','center','VerticalAlignment','middle', ...
    'Color',black);

drawArrow(ax,[8.13 2.72],[8.55 2.72],black,2.0,0.12,0.10);
drawAtlasIcon(ax,atlas,R.bPublic,8.62,2.22,1.32,1.00);
text(ax,9.25,3.47,'Public','FontName',FONT,'FontSize',fontSize,'FontWeight','bold', ...
    'HorizontalAlignment','center','VerticalAlignment','middle','Color',black);

drawJitterLine(ax,5.35,4.23,10.02,4.23,0.010,black,1.35);
text(ax,7.68,4.82,'Deficit / transmission model','FontName',FONT, ...
    'FontSize',fontSize+5,'FontWeight','bold','HorizontalAlignment','center', ...
    'VerticalAlignment','middle','Color',black);
text(ax,7.68,5.28,'one-way flow','FontName',FONT,'FontSize',fontSize, ...
    'FontAngle','italic','HorizontalAlignment','center','VerticalAlignment','middle', ...
    'Color',black);
text(ax,7.68,5.63,'public as recipient','FontName',FONT,'FontSize',fontSize, ...
    'FontAngle','italic','HorizontalAlignment','center','VerticalAlignment','middle', ...
    'Color',black);
text(ax,7.68,5.98,'understanding as information uptake','FontName',FONT,'FontSize',fontSize, ...
    'FontAngle','italic','HorizontalAlignment','center','VerticalAlignment','middle', ...
    'Color',black);
drawJitterLine(ax,5.35,6.45,10.02,6.45,0.010,black,1.35);

drawPaperBox(ax,5.40,7.02,4.38,0.72,cream2,black,1.6,0.06,20);
text(ax,7.59,7.38,'Useful, but insufficient','FontName',FONT,'FontSize',fontSize+5, ...
    'FontWeight','bold','HorizontalAlignment','center','VerticalAlignment','middle', ...
    'Color',black);

% -------------------------------------------------------------------------
% Panel C: Proposed model.
% -------------------------------------------------------------------------
% Triangle nodes.
topC   = [13.02 1.68];
leftC  = [11.48 4.15];
rightC = [14.45 4.15];
rNode = 0.78;
fontSize = 20;

drawDoubleArrow(ax,topC + [-0.54 0.62], leftC + [0.54 -0.58], black, 2.0, 0.13, 0.10);
drawDoubleArrow(ax,topC + [ 0.54 0.62], rightC + [-0.54 -0.58], black, 2.0, 0.13, 0.10);
drawDoubleArrow(ax,leftC + [0.80 0.18], rightC + [-0.80 0.18], black, 2.0, 0.13, 0.10);

% drawSenseMakingBursts(ax,[13.0 3.30],1.15,grayInk);
text(ax,13.00,3.25,sprintf('Participatory\nsense-making'),'FontName',FONT, ...
    'FontSize',fontSize+5,'FontWeight','bold','HorizontalAlignment','center', ...
    'VerticalAlignment','middle','Color',black);

drawNode(ax,topC,rNode,black);
drawAtlasIcon(ax,atlas,R.cScientist,12.65,1,0.75,0.75);
text(ax,topC(1),2.05,sprintf('Science /\nScientists'),'FontName',FONT,'FontSize',fontSize-2.5, ...
    'FontWeight','bold','HorizontalAlignment','center','VerticalAlignment','middle','Color',black);

drawNode(ax,leftC,rNode,black);
drawAtlasIcon(ax,atlas,R.cPublic,11.02,3.62,0.88,0.7);
text(ax,leftC(1),4.5,sprintf('Public /\nCommunities'),'FontName',FONT,'FontSize',fontSize-2.5, ...
    'FontWeight','bold','HorizontalAlignment','center','VerticalAlignment','middle','Color',black);

drawNode(ax,rightC,rNode,black);
drawAtlasIcon(ax,atlas,R.cEnv,13.93,3.58,1.05,0.58);
text(ax,rightC(1),4.45,sprintf('Environments /\nMedia /\nInstitutions'), ...
    'FontName',FONT,'FontSize',fontSize-2.5,'FontWeight','bold', ...
    'HorizontalAlignment','center','VerticalAlignment','middle','Color',black);

text(ax,13.0,5.2,'3E-Cognition','FontName',FONT,'FontSize',fontSize, ...
    'FontWeight','bold','HorizontalAlignment','center','VerticalAlignment','middle','Color',black);
drawBraceLikeLine(ax,10.88,5.44,15.10,5.44,black);
text(ax,10.95,5.76,'Embodied','FontName',FONT,'FontSize',fontSize-1, ...
    'HorizontalAlignment','left','VerticalAlignment','middle','Color',black);
text(ax,11.875,5.76,char(8226),'FontName',FONT,'FontSize',14, ...
    'HorizontalAlignment','center','VerticalAlignment','middle','Color',black);
text(ax,12.05,5.76,'Environmentally scaffolded','FontName',FONT,...
    'FontSize',fontSize-1, 'HorizontalAlignment','left','VerticalAlignment','middle','Color',black);
text(ax,14.34,5.76,char(8226),'FontName',FONT,'FontSize',14, ...
    'HorizontalAlignment','center','VerticalAlignment','middle','Color',black);
text(ax,14.5,5.76,'Enactive','FontName',FONT,'FontSize',fontSize-1, ...
    'HorizontalAlignment','left','VerticalAlignment','middle','Color',black);

drawArrow(ax,[13.0 5.95],[13.0 6.38],black,2.0,0.12,0.10);

outBox = [11.30 6.48 3.70 1.92];
drawPaperBox(ax,outBox(1),outBox(2),outBox(3),outBox(4),cream,black,1.5,0.05,34);
text(ax,13.15,6.7,'Possible outcomes','FontName',FONT,'FontSize',fontSize+2.5, ...
    'FontWeight','bold','HorizontalAlignment','center','VerticalAlignment','middle','Color',black);
b = char(8226);
outcomes = sprintf('%s orientation under uncertainty\n%s trust-building\n%s critical thinking\n%s epistemic justice\n%s democratic participation\n%s cultural resilience', ...
    b,b,b,b,b,b);
text(ax,11.62,7.07,outcomes,'FontName',FONT,'FontSize',fontSize-2.5, ...
    'HorizontalAlignment','left','VerticalAlignment','top','Color',black);

% Export, if requested.
if ~isempty(exportFile)
    [~,~,ext] = fileparts(exportFile);
    if isempty(ext)
        exportFile = [exportFile '.png'];
    end
    exportgraphics(fig,exportFile,'Resolution',300);
end
end

% =========================================================================
% Local helper functions
% =========================================================================
function nr = px2norm(px, srcSize)
% Convert pixel crop rectangle [x y w h] to normalized coordinates.
nr = [px(1)/srcSize(1), px(2)/srcSize(2), px(3)/srcSize(1), px(4)/srcSize(2)];
end

function drawPaperBox(ax,x,y,w,h,faceCol,lineCol,lw,curve,nHatch)
% Filled rounded box with light stochastic hatching.
rectangle(ax,'Position',[x y w h], ...
    'Curvature',[curve curve], ...
    'FaceColor',faceCol, ...
    'EdgeColor','none');
drawHatching(ax,x,y,w,h,nHatch,[0.78 0.74 0.64]);
rectangle(ax,'Position',[x y w h], ...
    'Curvature',[curve curve], ...
    'FaceColor','none', ...
    'EdgeColor',lineCol, ...
    'LineWidth',lw);
% Slight offset line for a hand-drawn border effect.
rectangle(ax,'Position',[x+0.025 y+0.025 w-0.05 h-0.05], ...
    'Curvature',[curve curve], ...
    'FaceColor','none', ...
    'EdgeColor',[0.18 0.18 0.18], ...
    'LineWidth',0.5);
end

function drawHatching(ax,x,y,w,h,nHatch,col)
% Random short diagonal strokes clipped inside a rectangle.
if nHatch <= 0, return; end
for i = 1:nHatch
    xx = x + 0.06*w + rand*0.88*w;
    yy = y + 0.05*h + rand*0.90*h;
    len = 0.08 + 0.22*rand;
    dx = len;
    dy = -0.33*len;
    xx2 = min(max(xx+dx,x+0.03),x+w-0.03);
    yy2 = min(max(yy+dy,y+0.03),y+h-0.03);
    line(ax,[xx xx2],[yy yy2], ...
        'Color',col, ...
        'LineWidth',0.25, ...
        'Clipping','on');
end
end

function drawRibbon(ax,x,y,w,h,label,FONT,lineCol,faceCol)
% Banner-like label with folded ends.
patch(ax,[x x+w x+w-0.16 x+0.16], [y y y+h y+h], faceCol, ...
    'EdgeColor',lineCol,'LineWidth',1.3);
patch(ax,[x-0.18 x x+0.16 x], [y+0.12 y y+h y+h-0.12], faceCol*0.98, ...
    'EdgeColor',lineCol,'LineWidth',1.0);
patch(ax,[x+w x+w+0.18 x+w x+w-0.16], [y y+0.12 y+h-0.12 y+h], faceCol*0.98, ...
    'EdgeColor',lineCol,'LineWidth',1.0);
drawHatching(ax,x,y,w,h,22,[0.72 0.68 0.58]);
text(ax,x+w/2,y+h/2,label,'FontName',FONT,'FontSize',25, ...
    'FontWeight','bold','HorizontalAlignment','center','VerticalAlignment','middle', ...
    'Color',lineCol);
end

function drawAtlasIcon(ax,atlas,nrect,x,y,w,h)
% Place a cropped hand-drawn icon. White/cream background is made transparent.
if isempty(atlas)
    rectangle(ax,'Position',[x y w h],'Curvature',[0.08 0.08], ...
        'EdgeColor',[0.1 0.1 0.1],'LineStyle',':','FaceColor','none');
    text(ax,x+w/2,y+h/2,'icon','FontSize',9,'HorizontalAlignment','center');
    return;
end

[H,W,~] = size(atlas);
x1 = max(1, min(W, round(nrect(1)*W)));
y1 = max(1, min(H, round(nrect(2)*H)));
x2 = max(1, min(W, round((nrect(1)+nrect(3))*W)));
y2 = max(1, min(H, round((nrect(2)+nrect(4))*H)));
if x2 <= x1 || y2 <= y1
    return;
end
crop = atlas(y1:y2,x1:x2,:);

% Estimate alpha from darkness. This removes the white/cream paper around
% the black line art while preserving anti-aliased ink.
gray = mean(crop,3);
ink = 1 - gray;
alpha = (ink - 0.035) ./ 0.22;
alpha = min(max(alpha,0),1);
alpha = alpha .^ 0.85;

image(ax,'XData',[x x+w], 'YData',[y y+h], 'CData',crop, 'AlphaData',alpha);
end

function drawNode(ax,c,r,lineCol)
rectangle(ax,'Position',[c(1)-r c(2)-r 2*r 2*r], ...
    'Curvature',[1 1], ...
    'FaceColor',[1 1 1], ...
    'EdgeColor',lineCol, ...
    'LineWidth',1.5);
end

function drawArrow(ax,p1,p2,col,lw,headLen,headWidth)
% Single arrow with a triangular head.
u = p2 - p1;
L = hypot(u(1),u(2));
if L < eps, return; end
u = u ./ L;
p2line = p2 - headLen*u;
line(ax,[p1(1) p2line(1)],[p1(2) p2line(2)],'Color',col,'LineWidth',lw);
drawArrowHead(ax,p2,p1,col,headLen,headWidth);
end

function drawDoubleArrow(ax,p1,p2,col,lw,headLen,headWidth)
% Double-headed arrow.
line(ax,[p1(1) p2(1)],[p1(2) p2(2)],'Color',col,'LineWidth',lw);
drawArrowHead(ax,p2,p1,col,headLen,headWidth);
drawArrowHead(ax,p1,p2,col,headLen,headWidth);
end

function drawArrowHead(ax,tip,from,col,headLen,headWidth)
u = tip - from;
L = hypot(u(1),u(2));
if L < eps, return; end
u = u ./ L;
n = [-u(2) u(1)];
base = tip - headLen*u;
V = [tip; base + headWidth*n; base - headWidth*n];
patch(ax,V(:,1),V(:,2),col,'EdgeColor',col);
end

function drawJitterLine(ax,x1,y1,x2,y2,amp,col,lw)
% Slightly irregular line for hand-drawn feel.
n = 40;
t = linspace(0,1,n);
x = x1 + (x2-x1)*t;
y = y1 + (y2-y1)*t;
y = y + amp*randn(size(y));
line(ax,x,y,'Color',col,'LineWidth',lw);
end

function drawSenseMakingBursts(ax,c,r,col)
% Short radial strokes around the central phrase.
angles = linspace(0,2*pi,18);
angles = angles(1:end-1);
for k = 1:numel(angles)
    if abs(cos(angles(k))) < 0.20
        continue;
    end
    rr1 = 0.62*r + 0.08*rand;
    rr2 = 0.82*r + 0.10*rand;
    p1 = c + rr1*[cos(angles(k)) sin(angles(k))];
    p2 = c + rr2*[cos(angles(k)) sin(angles(k))];
    line(ax,[p1(1) p2(1)],[p1(2) p2(2)],'Color',col,'LineWidth',0.45);
end
end

function drawBraceLikeLine(ax,x1,y1,x2,y2,col)
% Approximate the simple brace used under the triangle.
mid = (x1+x2)/2;
line(ax,[x1 mid-0.18],[y1 y1],'Color',col,'LineWidth',1.0);
line(ax,[mid+0.18 x2],[y1 y1],'Color',col,'LineWidth',1.0);
line(ax,[x1 x1+0.10],[y1 y1+0.10],'Color',col,'LineWidth',1.0);
line(ax,[x2-0.10 x2],[y1+0.10 y1],'Color',col,'LineWidth',1.0);
line(ax,[mid-0.18 mid mid+0.18],[y1 y1+0.11 y1],'Color',col,'LineWidth',1.0);
end
