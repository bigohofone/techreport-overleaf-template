% Technical report class for arXiv (pdfLaTeX).
%
% Derived from the UC Berkeley RAIL tech report template, itself an edited
% version of the Google DeepMind tech report template (obtained from tex
% sources of Google DeepMind arXiv papers).
%
% Licence: Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{template}
\RequirePackage{fix-cm} % Scalable Computer Modern math fonts (avoids size substitution warnings)
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions
\LoadClass{article}

% Theme-only packages. Content packages live in paper.tex so they can be
% copied to conference templates, which load their own fonts, layout and natbib.
\RequirePackage[T1]{fontenc}                    % 8-bit font encoding (hyphenation, copy-paste)
\RequirePackage[english]{babel}                 % English hyphenation rules
% Source Serif 4 (text) and Source Sans 3 (title, headings, emphasis).
% Older TeX Live releases ship earlier versions as sourceserifpro and sourcesanspro.
\IfFileExists{sourceserif.sty}{\RequirePackage{sourceserif}}{\RequirePackage{sourceserifpro}}
\IfFileExists{sourcesans.sty}{\RequirePackage[proportional]{sourcesans}}{\RequirePackage[proportional]{sourcesanspro}}
\RequirePackage[scaled=1.1]{zlmtt}              % Typewriter font sized to match the text font
\RequirePackage[tracking=smallcaps,patch=none]{microtype} % Finer spacing and justification
\RequirePackage[table]{xcolor}                  % Theme colors (same options as paper.tex to avoid a clash)
\RequirePackage{graphicx}                       % Logo in the title box
\RequirePackage[left=2.2cm, right=2.2cm, top=3cm, bottom=3cm,
  headheight=40pt, headsep=20pt, a4paper]{geometry} % Page size and margins
\RequirePackage{enumitem}                       % List spacing
\RequirePackage{fancyhdr}                       % Headers and footers
\RequirePackage[explicit]{titlesec}             % Section heading styles
\RequirePackage{caption}                        % Caption styling
\RequirePackage{tcolorbox}                      % Title and abstract box
\tcbuselibrary{skins}
\RequirePackage{authblk}                        % Authors and affiliations
\RequirePackage[authoryear, round]{natbib}      % Author-year citations (\citet, \citep)

% \emph is bold upright sans-serif in the theme color; nested \emph returns to normal text.
% \emforce marks the change even if only the color differs (e.g., inside bold).
% References keep serif italic.
\DeclareEmphSequence{\sffamily\bfseries\upshape\color{themecolor}\emforce,\rmfamily\mdseries\normalcolor}
\AddToHook{env/thebibliography/begin}{\DeclareEmphSequence{\itshape,\upshape}}
% Bold serif text (\textbf, \bfseries, \paragraph, authors) becomes sans-serif; \texttt is unaffected.
\AddToHook{bfseries}{\ifx\f@family\rmdef@ult\sffamily\bfseries\fi}

\definecolor{themecolor}{HTML}{303F9F} % Title, \emph and links (Material Indigo 700)
% hyperref is loaded in paper.tex; fall back to plain text if it is removed.
\PassOptionsToPackage{colorlinks=true, allcolors=themecolor}{hyperref}
\AtBeginDocument{\providecommand{\href}[2]{#2}}

\setlength{\parindent}{0pt}
\setlength{\parskip}{5.5pt}
\setlist[itemize]{noitemsep}
\setlist[enumerate]{noitemsep}

\newcommand{\email}[1]{\href{mailto:#1}{\texttt{#1}}}
\newtoks\correspondingauthor
\newtoks\paperurl
\newtoks\reportnumber
% Logos at the bottom right of the title box: \logos{\logo{<height>}{<file>} ...}
\newtoks\logos
\logos{\logo{10pt}{assets/logo}}
% Centered on the text line; multiply blending hides white logo backgrounds.
\newcommand{\logo}[2]{%
  \tikz[baseline={([yshift=-3pt]logo.center)}, blend mode=multiply]
    \node[inner sep=0pt, outer sep=0pt] (logo) {\includegraphics[height=#1]{#2}};}

%% Authors
\setcounter{Maxaffil}{0}
\setlength{\affilsep}{0.2em}
\renewcommand\Authfont{\normalfont\bfseries\fontsize{10}{13}\selectfont}
\renewcommand\Affilfont{\normalfont\fontsize{9}{13}\selectfont}
\renewcommand\AB@affilsepx{, \protect\Affilfont}
\renewcommand\Authands{ and }

%% Header and footer
\newcommand{\footerfont}{\normalcolor\normalfont\fontsize{8}{10}\selectfont}

\fancypagestyle{firststyle}{%
  \fancyhf{}%
  \fancyfoot[L]{\footerfont\itshape\the\correspondingauthor}%
  \fancyfoot[R]{\footerfont\bfseries\the\reportnumber}%
  \renewcommand{\footrulewidth}{1pt}%
}
\pagestyle{fancy}
\fancyhf{}
\fancyfoot[R]{\footerfont\thepage}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}

\renewcommand\footnoterule{\kern 15pt\hrule width 2in\kern 2.6pt\vspace{4pt}}

%% Title and abstract
% One borderless box holds everything: \maketitle only prepares the page, and the
% abstract environment draws the box, so a paper needs both.
% Translucent mid-gray with some theme color shows on both white and black pages.
\tcbset{titlebox/.style={
  enhanced, frame hidden, boxrule=0pt, sharp corners, colback=themecolor!80!gray, opacityback=0.08,
  coltext=., % keep the text color of the page (tcolorbox defaults to black)
  parbox=false, boxsep=0pt, left=18pt, right=18pt, top=18pt, bottom=18pt,
  before={\par\vspace*{-30pt}\noindent}, % the first page has no header, so start higher
  after={\par}}}
\newif\iftitlepending
\renewcommand{\maketitle}{%
  \thispagestyle{firststyle}%
  \global\@topnum\z@ % keep floats from going above the title (as in article.cls)
  \global\titlependingtrue
}
\AtEndDocument{\iftitlepending
  \ClassWarningNoLine{template}{Title not printed: add an abstract after \string\maketitle}\fi}
\newcommand{\titleblock}{%
  {\raggedright\color{themecolor}\sffamily\bfseries\fontsize{20}{24}\selectfont\@title\par}%
  \vskip11pt
  {\raggedright\@author\par}%
  \nointerlineskip\vskip12pt % plus \parskip
}

% Last line of the box: paper URL on the left, logos on the right.
\newcommand{\titleboxfooter}{%
  \par\vskip14pt\noindent
  \if\relax\the\paperurl\relax\else
    \href{\the\paperurl}{\color{themecolor}\fontsize{8}{10}\selectfont\itshape\the\paperurl}\fi
  \hfill
  \the\logos\unskip\par
}
\renewenvironment{abstract}
  {\begin{tcolorbox}[titlebox]%
    \iftitlepending\titleblock\global\titlependingfalse\fi
    \linespread{1.1}\selectfont\ignorespaces}
  {\titleboxfooter\end{tcolorbox}}

%% Sections
\newcommand{\headingfont}[2]{\sffamily\bfseries\fontsize{#1}{#2}\selectfont}
\titleformat{\section}{\headingfont{14}{17}}{\thesection.}{0.5em}{#1}
\titleformat{name=\section,numberless}{\headingfont{14}{17}}{}{0em}{#1}
\titleformat{\subsection}{\headingfont{12}{14.5}}{\thesubsection.}{0.5em}{#1}
\titleformat{\subsubsection}{\headingfont{10}{12}\itshape}{\thesubsubsection.}{0.5em}{#1}
\titlespacing*{\section}{0pc}{3ex plus4pt minus3pt}{5pt}
\titlespacing*{\subsection}{0pc}{2.5ex plus3pt minus2pt}{2pt}
\titlespacing*{\subsubsection}{0pc}{2ex plus2.5pt minus1.5pt}{2pt}

%% Captions
\captionsetup{
  font=small,
  labelsep=colon,
  figurename=\textbf{Figure},
  tablename=\textbf{Table},
  singlelinecheck=off,
}
