% Presentation for the Clopen-Source Proposal. Compile draft.tex with XeLaTeX or Tectonic.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{clopenproposal}[2026/12/14 Clopen-Source proposal]
\LoadClass[10pt,letterpaper,oneside]{article}

\RequirePackage[T1]{fontenc}
\RequirePackage{newtxtext,newtxmath}
\ifdefined\XeTeXtracingfonts\XeTeXtracingfonts=0\fi
\RequirePackage[textwidth=5.5in,textheight=9in,top=1in,headheight=13pt,headsep=16pt,footskip=24pt]{geometry}
\RequirePackage[table]{xcolor}
\RequirePackage{tikz,graphicx,microtype,multicol,fancyhdr,titlesec,xurl}
\RequirePackage{tcolorbox,booktabs,tabularx,caption}
\RequirePackage{enumitem}
\usetikzlibrary{arrows.meta}
\tcbuselibrary{skins,breakable}
\RequirePackage[unicode,colorlinks=true,bookmarksnumbered=true]{hyperref}

\definecolor{SlateBlue}{HTML}{485D78}
\definecolor{LightSlateBlue}{HTML}{617F9F}
\definecolor{Burgundy}{HTML}{762C43}
\definecolor{Ink}{HTML}{273345}
\colorlet{Accent}{Burgundy}
\colorlet{Muted}{SlateBlue}
\colorlet{Pale}{SlateBlue!5!white}

\renewcommand{\normalsize}{%
    \@setfontsize\normalsize{10}{11}%
    \abovedisplayskip=7pt plus 2pt minus 2pt
    \belowdisplayskip=\abovedisplayskip
    \abovedisplayshortskip=0pt plus 2pt
    \belowdisplayshortskip=4pt plus 2pt minus 2pt}
\renewcommand{\small}{\@setfontsize\small{9}{10}}
\normalsize
\setlength{\parindent}{1.5em}
\setlength{\parskip}{0pt}
\setlength{\emergencystretch}{2em}
\clubpenalty=10000
\widowpenalty=10000
\displaywidowpenalty=10000
\raggedbottom
\setcounter{secnumdepth}{3}
\setcounter{tocdepth}{2}

\titleformat{\section}{\raggedright\fontsize{12}{14}\selectfont\bfseries\color{SlateBlue}}{\thesection.}{0.65em}{}
\titleformat{\subsection}{\raggedright\normalsize\bfseries\color{SlateBlue}}{\thesubsection}{0.65em}{}
\titleformat{\subsubsection}{\raggedright\normalsize\bfseries\color{SlateBlue}}{\thesubsubsection}{0.65em}{}
\titlespacing*{\section}{0pt}{16pt plus 2pt minus 2pt}{6pt}
\titlespacing*{\subsection}{0pt}{11pt plus 2pt minus 1pt}{4pt}
\titlespacing*{\subsubsection}{0pt}{9pt plus 1pt minus 1pt}{3pt}

\newcommand{\clopen@boxframe}{%
    \draw[SlateBlue,line width=0.7pt,rounded corners=4pt]
        (frame.south west) rectangle (frame.north east);}
\tcbset{proposalbox/.style={%
    enhanced,arc=4pt,outer arc=4pt,
    colback=Pale,colframe=SlateBlue,colbacktitle=SlateBlue!12!white,
    coltitle=SlateBlue,coltext=Ink,fonttitle=\bfseries,
    boxrule=0.7pt,bottomrule=0.7pt,boxsep=0pt,left=10pt,right=10pt,top=6pt,bottom=8pt,
    toptitle=5pt,bottomtitle=5pt,before skip=8pt,after skip=8pt,
    overlay unbroken={\clopen@boxframe},overlay first={\clopen@boxframe},
    overlay middle={\clopen@boxframe},overlay last={\clopen@boxframe},
    before upper={\setlength{\parindent}{1.5em}\setlength{\parskip}{0pt}}}}
\newtcolorbox{riskmodelbox}[1]{proposalbox,title={#1}}
\newtcolorbox{scenarioanalysis}[1]{%
    proposalbox,breakable,title={#1},title after break={#1 (Continued)},
    skin first=enhanced,skin middle=enhanced,skin last=enhanced,
    pad at break*=5pt,
    before upper={\setlength{\parindent}{1.5em}\setlength{\parskip}{0pt}%
        \@afterindentfalse\@afterheading}}
\newcommand{\riskdimension}[1]{%
    \par\addvspace{5pt}\noindent{\bfseries\color{SlateBlue}#1}\par\nobreak\vspace{3pt}
    \@afterindentfalse\@afterheading}
\newcommand{\scenarioheading}[1]{%
    \par\vspace*{5pt}\noindent{\bfseries\color{SlateBlue}#1}\par\nobreak\vspace{3pt}
    \@afterindentfalse\@afterheading}

\newcolumntype{E}{>{\raggedright\arraybackslash}X}
\NewDocumentEnvironment{riskexamples}{m m +b}{%
    \par\addvspace{8pt}\noindent
    \begin{minipage}{\linewidth}
        \centering\small
        \captionsetup{font=small,labelfont={bf,color=SlateBlue},textfont={color=SlateBlue},skip=6pt}
        \captionof{table}{#1}\label{#2}
        \setlength{\tabcolsep}{4pt}
        \renewcommand{\arraystretch}{1.16}
        \arrayrulecolor{SlateBlue}
        \begin{tabularx}{\linewidth}{@{}E >{\raggedright\arraybackslash}p{1.05in}
            >{\raggedright\arraybackslash}p{1.2in} >{\raggedright\arraybackslash}p{0.8in}@{}}
            \toprule
            \rowcolor{SlateBlue!10!white}
            \textbf{Example} & \textbf{Cause} & \textbf{Nature} & \textbf{Severity} \\
            \midrule
            #3
        \end{tabularx}
    \end{minipage}
    \par\addvspace{8pt}
}{}
\newcommand{\riskexample}[4]{#1 & #2 & #3 & #4 \\ \addlinespace[4pt]}
\newcommand{\lastriskexample}[4]{#1 & #2 & #3 & #4 \\ \bottomrule}

\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\small\color{Burgundy}\CoverTitle}
\fancyhead[R]{\small\color{Burgundy}\VersionShort}
\fancyfoot[C]{\small\color{Muted}\thepage}
\renewcommand{\headrulewidth}{0.3pt}
\let\clopen@headrule\headrule
\renewcommand{\headrule}{{\color{Burgundy}\clopen@headrule}}
\renewcommand{\footrulewidth}{0pt}
\fancypagestyle{plain}{%
    \fancyhf{}
    \fancyfoot[C]{\small\color{Muted}\thepage}
    \renewcommand{\headrulewidth}{0pt}}

\AtBeginDocument{%
    \color{Ink}
    \hypersetup{
        pdftitle={\LongTitle},
        pdfauthor={\Author},
        linkcolor=Accent,
        citecolor=SlateBlue,
        urlcolor=SlateBlue,
        filecolor=Accent,
        pageanchor=false}
    \renewcommand{\sectionautorefname}{Section}
    \renewcommand{\subsectionautorefname}{Section}
    \renewcommand{\tableautorefname}{Table}}

\newcommand{\proposalbodycolors}{%
    \colorlet{Accent}{SlateBlue}
    \hypersetup{linkcolor=LightSlateBlue,citecolor=LightSlateBlue,
        urlcolor=LightSlateBlue,filecolor=LightSlateBlue}}

\newcommand{\proposalmainmatter}{%
    \newgeometry{left=0.65in,right=0.65in,top=0.7in,bottom=0.7in,
        headheight=13pt,headsep=16pt,footskip=24pt}
    \setlength{\headwidth}{\textwidth}
    \setlength{\columnsep}{0.28in}
    \setlength{\multicolsep}{6pt}}
\newenvironment{proposalcolumns}{%
    \begin{multicols}{2}
    \raggedcolumns
}{%
    \end{multicols}
}

\newcommand{\titlepagegraphic}{%
    \begin{tikzpicture}[remember picture,overlay]
        \node[anchor=center,inner sep=0pt,outer sep=0pt] at (current page.center)
            {\includegraphics[width=\dimexpr\paperwidth+2bp\relax]{title-background.pdf}};
    \end{tikzpicture}%
}

\renewcommand{\maketitle}{%
    \begin{titlepage}
        \thispagestyle{empty}
        \titlepagegraphic
        \begin{tikzpicture}[remember picture,overlay]
            \node[anchor=north,align=center,text width=0.88\paperwidth,
                inner sep=0pt,text=white,font=\fontsize{32}{36}\selectfont\bfseries]
                (cover-title) at ([yshift=-0.78in]current page.north) {\CoverTitle};
            \node[anchor=north,align=center,text width=0.81\paperwidth,
                inner sep=0pt,text=white,font=\fontsize{19}{24}\selectfont]
                (cover-subtitle) at ([yshift=-0.20in]cover-title.south)
                {\CoverSubtitle\\\CoverSubtitleContinuation};
            \node[anchor=north,align=center,inner sep=0pt,text=white,
                font=\fontsize{10}{12}\selectfont]
                at ([yshift=-0.24in]cover-subtitle.south) {\VersionLong};
            \node[anchor=south,align=center,text width=0.4\paperwidth,
                inner sep=0pt,text=white,font=\fontsize{9}{12}\selectfont]
                (cover-author-detail) at ([yshift=0.55in]current page.south)
                {\hypersetup{urlcolor=white}\AuthorDetail};
            \node[anchor=south,align=center,inner sep=0pt,text=white,
                font=\fontsize{12}{16}\selectfont]
                at ([yshift=12pt]cover-author-detail.north)
                {\@author\\[5pt]{\fontsize{9}{11}\selectfont\@date}};
        \end{tikzpicture}
        \null
    \end{titlepage}
}

\newenvironment{briefingbody}{%
    \par\noindent
    \begin{minipage}{\linewidth}
    \setlength{\parindent}{1.5em}
    \setlength{\multicolsep}{0pt}
    \begin{multicols}{2}
    \brokenpenalty=10000
    \raggedcolumns
}{%
    \end{multicols}
    \end{minipage}
    \par
}

\newcommand{\briefingtitle}{%
    \noindent\begin{minipage}{\linewidth}
        \color{SlateBlue}
        \hrule height 3pt
        \vspace{6pt}
        {\raggedright\fontsize{18}{21}\selectfont\bfseries\LongTitle\par}
        \vspace{6pt}
        \hrule height 1pt
    \end{minipage}
    \par\nobreak\vspace{6pt}
    {\noindent\color{Burgundy}\Author\hfill
        \VersionLong\enspace\textbullet\enspace\@date\par}}

\newenvironment{graphicbriefing}{%
    \clearpage
    \newgeometry{left=0.55in,right=0.55in,top=0.48in,bottom=0.48in}
    \thispagestyle{empty}
    \phantomsection
    \pdfbookmark[0]{Graphic briefing}{graphic-briefing}
    \begingroup
    \fontsize{9}{10.5}\selectfont
    \setlength{\parskip}{0pt}
    \setlength{\columnsep}{0.28in}
    \setlength{\multicolsep}{0.7em}
    \briefingtitle
    \briefinggraphic
    \begin{briefingbody}
}{%
    \par
    \endgroup
    \clearpage
}

\newcommand{\briefinglead}[1]{%
    \par\addvspace{0.7em}\noindent{\bfseries\color{Accent}#1}\par\nobreak\vspace{3pt}
    \@afterindentfalse\@afterheading}
\newcommand{\briefingcolumnbreak}{\columnbreak}

\ifdefined\newfontfamily
    \newfontfamily\briefingfont[Path=assets/fonts/,Extension=.ttf,
        UprightFont=Vera,BoldFont=VeraBd,ItalicFont=VeraIt,BoldItalicFont=VeraBI]{Vera}
\else
    \newcommand{\briefingfont}{\sffamily}
\fi
\colorlet{BriefingNight}{SlateBlue!32!black}
\colorlet{BriefingBlue}{SlateBlue!64!white}
\colorlet{BriefingRose}{Burgundy!57!white}
\colorlet{BriefingMist}{SlateBlue!16!white}

\newcommand{\briefingstream}[2]{%
    \draw[#1,line width=8pt,opacity=0.08,shorten >=4.4pt] #2;
    \foreach \dy in {-1.2,-0.6,0.6,1.2}{%
        \begin{scope}[yshift=\dy pt]
            \draw[#1,line width=0.55pt,shorten >=4.4pt] #2;
        \end{scope}
    }%
    \draw[#1,line width=0.55pt,-{Stealth[length=5.2pt,width=5.2pt]}] #2;
}

\newcommand{\briefingdiagram}{%
    \begin{tikzpicture}[x=1pt,y=1pt,line cap=round,line join=round,
        every node/.style={anchor=center,inner sep=0pt,align=center,text=white,
            font=\briefingfont\fontsize{7.2}{9}\selectfont},
        major/.style={font=\briefingfont\bfseries\fontsize{9.2}{10.5}\selectfont},
        detail/.style={text=BriefingMist,font=\briefingfont\fontsize{7}{8.5}\selectfont},
        kicker/.style={font=\briefingfont\bfseries\fontsize{7}{8.5}\selectfont},
        flow/.style={-{Stealth[length=3.6pt,width=3.4pt]},line width=0.85pt},
        return/.style={flow,draw=BriefingRose,dash pattern=on 2.1pt off 2.3pt,
            rounded corners=4pt,line width=0.8pt}]
        \useasboundingbox (-0.5,27.5) rectangle (532.5,257);
        \begin{scope}
            \clip[rounded corners=6pt] (0,28) rectangle (532,257);
            \shade[left color=SlateBlue!35!black,right color=Burgundy!30!black]
                (0,28) rectangle (532,257);
            \shade[left color=SlateBlue!57!black,right color=Burgundy!65!black]
                (0,204) rectangle (532,257);
            \path[fill=white,opacity=0.035]
                (0,257) -- (360,257) .. controls (240,228) and (123,225) .. (0,234) -- cycle;
            \foreach \offset in {0,8,16}{
                \draw[BriefingBlue,opacity=0.055,line width=0.6pt]
                    (0,{65+\offset}) .. controls (120,{37+\offset}) and (195,{45+\offset})
                    .. (260,{35+\offset});
                \draw[BriefingRose,opacity=0.055,line width=0.6pt]
                    (532,{155+\offset}) .. controls (472,{179+\offset}) and (405,{161+\offset})
                    .. (365,{172+\offset});
            }
            \draw[white,opacity=0.15,line width=0.5pt] (16,204) -- (516,204);

            % The two sovereigns and their retained classified programs.
            \begin{scope}[shift={(23,232)},draw=BriefingBlue,line width=0.85pt]
                \draw (-8,-6)--(8,-6) (-9,-8)--(9,-8);
                \draw (-8,4)--(0,9)--(8,4)--cycle;
                \foreach \x in {-5,0,5}{\draw (\x,2)--(\x,-5);}
            \end{scope}
            \begin{scope}[shift={(509,232)},draw=BriefingRose,line width=0.85pt]
                \draw (-8,-6)--(8,-6) (-9,-8)--(9,-8);
                \draw (-8,4)--(0,9)--(8,4)--cycle;
                \foreach \x in {-5,0,5}{\draw (\x,2)--(\x,-5);}
            \end{scope}
            \node[major,anchor=west] at (42,236) {US Government};
            \node[detail,anchor=west,align=left] at (42,216)
                {Retains unilateral\\classified research};
            \node[major,anchor=east] at (490,236) {Chinese Government};
            \node[detail,anchor=east,align=right] at (490,216)
                {Retains unilateral\\classified research};
            \node[major] at (266,236) {Founding Agreement};
            \draw[BriefingBlue,flow] (154,236) -- (207,236);
            \draw[BriefingRose,flow] (378,236) -- (325,236);
            \begin{scope}[shift={(266,218)},draw=BriefingMist,line width=0.65pt]
                \draw[rounded corners=1pt] (-6,-5) rectangle (6,6);
                \draw[BriefingBlue] (-3,2)--(3,2);
                \draw[BriefingRose] (-3,-1)--(3,-1);
            \end{scope}
            \draw[BriefingMist,flow,shorten >=2.5pt] (266,210) -- (266,193);

            % Both boxes span x=153..379, centered at 266. The board has equal
            % 11-point gaps to the band at y=204 and the alliance at y=150.
            \path[rounded corners=5pt,fill=white,fill opacity=0.035,
                draw=BriefingMist,draw opacity=0.3,line width=0.55pt]
                (153,161) rectangle (379,193);
            \node[major,font=\briefingfont\bfseries\fontsize{10.2}{11.2}\selectfont]
                at (266,184) {Joint Governing Board};
            \node[detail,font=\briefingfont\fontsize{6.9}{8.4}\selectfont] at (266,169)
                {Government and commercial lab representatives};
            \draw[BriefingMist,flow,shorten >=2.5pt] (266,161) -- (266,150);

            % Research contributors have a single, distinct place in the composition.
            \node[kicker,anchor=west,text=BriefingBlue] at (16,133) {RESEARCH CONTRIBUTORS};
            \draw[BriefingBlue,line width=2pt] (20,107) -- (20,117);
            \draw[BriefingRose,line width=2pt] (20,77) -- (20,87);
            \node[anchor=base west,align=left,font=\briefingfont\bfseries\fontsize{8.1}{10}\selectfont]
                at (28,109) {US Labs};
            \node[anchor=base west,align=left,font=\briefingfont\bfseries\fontsize{8.1}{10}\selectfont]
                at (28,79) {Chinese Labs};

            % A luminous central institution, with a layered shared-research chip.
            \path[fill=black,opacity=0.25,rounded corners=7pt] (155,50) rectangle (381,147);
            \shade[rounded corners=7pt,left color=SlateBlue!58!BriefingNight,
                right color=Burgundy!47!BriefingNight] (153,54) rectangle (379,150);
            \begin{scope}
                \clip[rounded corners=7pt] (153,54) rectangle (379,150);
                \path[fill=white,opacity=0.065]
                    (153,150)--(379,150)--(379,129) .. controls (291,134) and (212,124) .. (153,138)--cycle;
            \end{scope}
            \draw[BriefingBlue,line width=0.8pt,rounded corners=7pt] (153,54) rectangle (379,150);
            \begin{scope}
                \clip (266,52) rectangle (381,152);
                \draw[BriefingRose,line width=0.8pt,rounded corners=7pt] (153,54) rectangle (379,150);
            \end{scope}
            \node[font=\briefingfont\bfseries\fontsize{10}{11.5}\selectfont] at (266,135)
                {Clopen-Source Research Alliance};
            \draw[white,opacity=0.24,line width=0.45pt] (164,121) -- (368,121);

            \begin{scope}[shift={(186,96)}]
                \foreach \depth/\ink in {-12/Burgundy,-6/SlateBlue,0/SlateBlue}{
                    \begin{scope}[shift={(0,\depth)}]
                        \path[fill=\ink!65!black,draw=BriefingMist!60!BriefingNight,line width=0.35pt]
                            (-25,0)--(0,-10)--(0,-14)--(-25,-4)--cycle;
                        \path[fill=\ink!44!black,draw=BriefingMist!60!BriefingNight,line width=0.35pt]
                            (0,-10)--(25,0)--(25,-4)--(0,-14)--cycle;
                        \shade[left color=\ink!72!white,right color=\ink!70!black]
                            (0,10)--(25,0)--(0,-10)--(-25,0)--cycle;
                        \draw[BriefingMist,line width=0.45pt]
                            (0,10)--(25,0)--(0,-10)--(-25,0)--cycle;
                    \end{scope}
                }
                \begin{scope}[x={(0.78pt,-0.32pt)},y={(-0.78pt,-0.32pt)}]
                    \path[fill=BriefingNight,draw=white,line width=0.5pt] (-8,-8) rectangle (8,8);
                    \foreach \v in {-6,-2,2,6}{
                        \draw[BriefingBlue,line width=0.5pt] (\v,-8)--(\v,-13)--({\v+2},-16)--({\v+2},-19);
                        \draw[BriefingRose,line width=0.5pt] (\v,8)--(\v,13)--({\v-2},16)--({\v-2},19);
                        \draw[BriefingBlue,line width=0.5pt] (-8,\v)--(-13,\v)--(-18,{\v+2});
                        \draw[BriefingRose,line width=0.5pt] (8,\v)--(13,\v)--(18,{\v-2});
                    }
                    \foreach \a in {-4,0,4}{\foreach \b in {-4,0,4}{
                        \fill[BriefingMist] (\a,\b) circle[radius=0.65pt];}}
                \end{scope}
            \end{scope}
            \node[anchor=west,font=\briefingfont\bfseries\fontsize{7.2}{9}\selectfont]
                at (220,109) {Unified commercial entity};
            \foreach \y in {97,85,63}{
                \draw[BriefingMist,line width=0.55pt]
                    (221,{\y+1.8})--(222.8,\y)--(221,{\y-1.8})--(219.2,\y)--cycle;
            }
            \node[detail,anchor=west] at (228,97) {Independent executive structure};
            \node[detail,anchor=west] at (228,85) {Authority over model training};
            \node[detail,anchor=west] at (228,75) {and deployment};
            \node[detail,anchor=west] at (228,63) {Owns and licenses basic-research IP};

            % Inputs aim at the wafer stack, stopping 2.5 points before the frame.
            \briefingstream{BriefingBlue}{(78,112) .. controls (112,112) and (132,105.1) .. (150.5,102)}
            \briefingstream{BriefingRose}{(102,82) .. controls (122,82) and (133,81.1) .. (150.5,86)}

            % Product channels are identified by icons and endpoints, not arrow labels.
            \node[kicker,anchor=west,text=BriefingBlue] at (404,133) {COMPETING PRODUCTS};
            \briefingstream{BriefingMist}{(379,108) .. controls (395,108) and (396,112) .. (406,112)}
            \briefingstream{BriefingMist}{(379,92) .. controls (395,92) and (396,82) .. (406,82)}
            \begin{scope}[shift={(421,112)},draw=BriefingBlue,line width=0.9pt]
                \path[fill=SlateBlue,opacity=0.3,rounded corners=1.2pt] (-8,-4) rectangle (8,6);
                \draw[rounded corners=1.2pt] (-8,-4) rectangle (8,6);
                \draw (0,-4)--(0,-8) (-5,-8)--(5,-8);
                \draw[white,opacity=0.3,line width=0.45pt] (-5,3)--(5,3);
            \end{scope}
            \begin{scope}[shift={(421,82)},draw=BriefingRose,line width=0.9pt]
                \path[fill=Burgundy,opacity=0.3,rounded corners=1.5pt] (-5,-9) rectangle (5,9);
                \draw[rounded corners=1.5pt] (-5,-9) rectangle (5,9);
                \draw (-2,6)--(2,6) (-1,-6)--(1,-6);
            \end{scope}
            \node[anchor=base west,font=\briefingfont\bfseries\fontsize{8.1}{10}\selectfont]
                at (435,109) {Hosted Services};
            \node[anchor=base west,font=\briefingfont\bfseries\fontsize{8.1}{10}\selectfont]
                at (435,79) {Applications};

            % Captions interrupt the return paths without opaque background patches.
            \draw[return,-] (520,112)--(520,40)--(472,40);
            \draw[return,shorten >=2.5pt] (356,40)--(304,40)--(304,54);
            \draw[BriefingRose,line width=0.8pt,dash pattern=on 2.1pt off 2.3pt]
                (514,112)--(520,112) (501,82)--(520,82);
            \draw[return,-] (226,54)--(226,40)--(176,40);
            \draw[return] (62,40)--(8,40)--(8,112)--(16,112);
            \draw[BriefingRose,flow,line width=0.8pt] (8,82)--(16,82);
            \node[detail,text=BriefingRose,font=\briefingfont\fontsize{7.1}{8.5}\selectfont]
                at (119,40) {Royalty shares to members};
            \node[detail,text=BriefingRose,font=\briefingfont\fontsize{7.1}{8.5}\selectfont]
                at (414,40) {Royalties on licensed sales};
        \end{scope}
        \draw[white,opacity=0.16,line width=0.6pt,rounded corners=6pt]
            (0.3,28.3) rectangle (531.7,256.7);
    \end{tikzpicture}%
}

\newcommand{\briefinggraphic}{%
    \par\addvspace{10pt}\noindent
    \begin{minipage}{\linewidth}
        \centering\resizebox{\linewidth}{!}{\briefingdiagram}
    \end{minipage}
    \par\nobreak\vspace{7.5pt plus 1fill}
}

\newenvironment{briefingnotes}{%
    \par\nobreak\vspace{12.5pt plus 1fill}
    \noindent{\color{Accent!40}\rule{\linewidth}{0.3pt}}\par
    \begingroup
    \fontsize{8}{9.5}\selectfont
    \color{Muted}
    \setlength{\parskip}{0pt}
    \setlength{\parindent}{0pt}
}{%
    \par\endgroup
}
\newcommand{\briefingnotelabel}[1]{\textbf{#1:}}

\newcommand{\proposalexecutivesummary}{%
    \clearpage
    \restoregeometry
    \proposalbodycolors
    \pagenumbering{arabic}
    \hypersetup{pageanchor=true}
    \pdfbookmark[0]{Executive summary}{executive-summary}
    \thispagestyle{plain}
    \section*{Executive Summary}
}
\newcommand{\executivesummarypagebreak}{\clearpage}

\newcommand{\proposalcontents}{%
    \clearpage
    \pdfbookmark[0]{Contents}{contents}
    \begingroup
        \setlength{\parskip}{0pt}
        \tableofcontents
    \endgroup
    \clearpage
}

\newenvironment{proposalbibliography}{%
    \clearpage
    \phantomsection
    \addcontentsline{toc}{section}{Bibliography}
    \renewcommand{\refname}{Bibliography}
    \let\clopen@thebibliography\thebibliography
    \renewcommand{\thebibliography}[1]{%
        \clopen@thebibliography{##1}%
        \small\raggedright
        \interlinepenalty=10000
        \urlstyle{same}
        \setlength{\itemsep}{0.55em}
        \setlength{\parskip}{0pt}}%
}{}

\endinput
