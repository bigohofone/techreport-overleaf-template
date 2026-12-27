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
% Source Serif 4 (text), Source Sans 3 (title, headings, emphasis) and Source Code Pro (code).
% Older TeX Live releases ship earlier versions as sourceserifpro and sourcesanspro.
\IfFileExists{sourceserif.sty}{\RequirePackage{sourceserif}}{\RequirePackage{sourceserifpro}}
\IfFileExists{sourcesans.sty}{\RequirePackage[proportional]{sourcesans}}{\RequirePackage[proportional]{sourcesanspro}}
\RequirePackage[scale=0.95]{sourcecodepro}      % Typewriter font sized to match the text font
\RequirePackage[tracking=smallcaps,patch=none]{microtype} % Finer spacing and justification
\RequirePackage[table]{xcolor}                  % Theme colors (same options as paper.tex to avoid a clash)
\RequirePackage{graphicx}                       % Logo in the title box
% All spacing is a multiple of one unit:
%   1 = within a block (paragraphs, lists, below headings, captions)
%   2 = between related items (title/authors, logos, equations, figures, subsections)
%   3 = between blocks (sections, floats/text, box padding and its parts)
%   10 / 12 = page margins, horizontal / vertical
\newlength{\spaceunit}
\setlength{\spaceunit}{6pt}
\RequirePackage[a4paper, hmargin=10\spaceunit, vmargin=12\spaceunit,
  headheight=2\spaceunit, headsep=2\spaceunit, footskip=5\spaceunit]{geometry} % Page size and margins
\RequirePackage{enumitem}                       % List spacing
\RequirePackage{fancyhdr}                       % Headers and footers
\RequirePackage[bottom]{footmisc}               % Footnotes at the bottom of short pages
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
\AtBeginDocument{\providecommand{\href}[2]{#2}\providecommand{\url}[1]{#1}%
  \providecommand{\urlstyle}[1]{}\urlstyle{same}} % URLs in the text font

\setlength{\parindent}{0pt}
\setlength{\parskip}{\spaceunit}
\setlist{noitemsep, topsep=0pt, partopsep=0pt} % \parskip already adds one unit
\g@addto@macro\normalsize{%
  \setlength{\abovedisplayskip}{2\spaceunit}\setlength{\abovedisplayshortskip}{2\spaceunit}%
  \setlength{\belowdisplayskip}{2\spaceunit}\setlength{\belowdisplayshortskip}{2\spaceunit}}
\normalsize
\setlength{\floatsep}{2\spaceunit}
\setlength{\textfloatsep}{3\spaceunit}
\setlength{\intextsep}{2\spaceunit}

\newcommand{\email}[1]{\href{mailto:#1}{#1}}
\newtoks\correspondingauthor
\newtoks\reportnumber
% Links below the abstract, on one line: \links{\link{<name>}{<url>} ...}
% Write # and % in a URL as \# and \%.
\newtoks\links
\newcommand{\link}[2]{\href{#2}{\textbf{#1\icon{arrow_outward}}}\hspace{2\spaceunit}\ignorespaces}
% Google Material Symbols (Apache License 2.0), drawn in the text color and size.
% To add one, copy the path of its 20px, weight 700 SVG from fonts.google.com/icons.
\usetikzlibrary{svg.path}
\newcommand{\defineicon}[2]{\@namedef{icon@#1}{#2}}
\newcommand{\icon}[1]{%
  \tikz[baseline=0.2em, x=1em, y=1em]{%
    \useasboundingbox (0,0) rectangle (1,1);
    \pgfmathsetmacro\icon@scale{1em/960}%
    \edef\icon@draw{\noexpand\fill[xscale=\icon@scale, yscale=-\icon@scale]
      svg {\@nameuse{icon@#1}};}\icon@draw}}
\defineicon{arrow_outward}{m253-207-84-84 382-382H227v-118h526v526H635v-324L253-207Z}
% Logos at the bottom right of the title box: \logos{\logo{<height>}{<file>} ...}
\newtoks\logos
\logos{\logo{10pt}{assets/logo}}
% Centered on the text line; multiply blending hides white logo backgrounds.
% Each logo adds the gap to the next one; \titleboxfooter removes the last gap.
\newcommand{\logo}[2]{%
  \tikz[baseline={([yshift=-3pt]logo.center)}, blend mode=multiply]
    \node[inner sep=0pt, outer sep=0pt] (logo) {\includegraphics[height=#1]{#2}};%
  \hspace{2\spaceunit}\ignorespaces}

%% Authors
\setcounter{Maxaffil}{0}
\setlength{\affilsep}{\spaceunit}
\renewcommand\Authfont{\normalfont\bfseries\fontsize{10}{13}\selectfont}
\renewcommand\Affilfont{\normalfont\fontsize{8}{11}\selectfont}
\renewcommand\AB@affilsepx{, \protect\Affilfont}
\renewcommand\Authands{ and }
% Keep each name on one line.
\NewCommandCopy\AB@origauthor\author
\renewcommand{\author}[2][]{\AB@origauthor[#1]{\mbox{#2}}}

%% Header and footer
\newcommand{\footerfont}{\normalcolor\normalfont\fontsize{8}{10}\selectfont}

\fancypagestyle{firststyle}{%
  \fancyhf{}%
  \fancyfoot[R]{\footerfont\bfseries\the\reportnumber}%
}
\pagestyle{fancy}
\fancyhf{}
\fancyfoot[R]{\footerfont\thepage}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}

% Footnotes: two units above the rule, one below.
\setlength{\skip\footins}{3\spaceunit}
\renewcommand\footnoterule{%
  \kern-\dimexpr\spaceunit+0.5pt\relax
  \hrule width \columnwidth height 0.5pt
  \kern\spaceunit}

%% Title and abstract
% One borderless box holds everything: \maketitle only prepares the page, and the
% abstract environment draws the box, so a paper needs both.
% Translucent mid-gray with some theme color shows on both white and black pages.
\tcbset{titlebox/.style={
  enhanced, frame hidden, boxrule=0pt, sharp corners, colback=themecolor!80!gray, opacityback=0.08,
  coltext=., % keep the text color of the page (tcolorbox defaults to black)
  parbox=false, boxsep=0pt, left=3\spaceunit, right=3\spaceunit, top=3\spaceunit, bottom=3\spaceunit,
  before={\par\noindent},
  after={\par}}}
\newif\iftitlepending
\renewcommand{\maketitle}{%
  \thispagestyle{firststyle}%
  \global\@topnum\z@ % keep floats from going above the title (as in article.cls)
  \global\titlependingtrue
  % Author notes: a footnote without a number.
  \expandafter\ifx\expandafter\relax\the\correspondingauthor\relax\else
    \begingroup
      \let\@thefnmark\@empty
      \renewcommand\@makefntext[1]{\noindent##1}%
      \@footnotetext{\the\correspondingauthor}%
    \endgroup\fi
}
\AtEndDocument{\iftitlepending
  \ClassWarningNoLine{template}{Title not printed: add an abstract after \string\maketitle}\fi}
% Gap of #1 units before the next paragraph, counting the \parskip it adds.
\newcommand{\blockgap}[1]{\par\nointerlineskip\vskip\dimexpr#1\spaceunit-\parskip\relax}
\newcommand{\titleblock}{%
  {\raggedright\color{themecolor}\sffamily\bfseries\fontsize{20}{24}\selectfont\@title\par}%
  \blockgap{2}%
  {\raggedright\@author\par}%
  \blockgap{3}%
}

% End of the box: links, then logos on the right.
\newcommand{\titleboxfooter}{%
  \expandafter\ifx\expandafter\relax\the\links\relax\else
    \blockgap{3}{\raggedright\the\links\unskip\par}\fi
  \blockgap{3}\noindent\hfill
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
% \parskip adds one more unit before and after each heading.
\titlespacing*{\section}{0pt}{2\spaceunit}{0pt}
\titlespacing*{\subsection}{0pt}{\spaceunit}{0pt}
\titlespacing*{\subsubsection}{0pt}{\spaceunit}{0pt}
\titlespacing*{\paragraph}{0pt}{\spaceunit}{2\spaceunit}

%% Captions
\captionsetup{
  font=small,
  skip=\spaceunit,
  labelsep=colon,
  figurename=\textbf{Figure},
  tablename=\textbf{Table},
  singlelinecheck=off,
}
