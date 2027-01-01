% Technical report class for arXiv (pdfLaTeX).
%
% Derived from the UC Berkeley RAIL tech report template, itself an edited
% version of the Google DeepMind tech report template (obtained from tex
% sources of Google DeepMind arXiv papers).
%
% Licence: Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{template}
\RequirePackage{fix-cm} % Scalable math fonts (avoids size substitution warnings)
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
\RequirePackage[a4paper, hmargin=10\spaceunit, vmargin=12\spaceunit, footskip=5\spaceunit]{geometry}
\RequirePackage{enumitem}                       % List spacing
\RequirePackage{fancyhdr}                       % Page number
\RequirePackage[bottom]{footmisc}               % Footnotes at the bottom of short pages
\RequirePackage[explicit]{titlesec}             % Section heading styles
\RequirePackage{caption}                        % Caption styling
\RequirePackage{tcolorbox}                      % Title and abstract box
\tcbuselibrary{skins}
\RequirePackage{authblk}                        % Authors and affiliations
\RequirePackage[authoryear, round]{natbib}      % Author-year citations (\citet, \citep)

% Leading is relative to the font size, including small text and table struts.
% Use one ratio here so explicit \fontsize calls cannot override the body rule.
\newcommand{\leadingratio}{1.5}
\AddToHook{cmd/set@fontsize/after}{%
  \edef\f@baselineskip{\fpeval{\leadingratio * \f@size}pt}%
  \def\f@linespread{1}\let\baselinestretch\f@linespread}
\normalsize

% \emph is bold upright sans-serif in the theme color; nested \emph returns to normal text.
% \emforce marks the change even if only the color differs (e.g., inside bold).
% References keep serif italic.
\DeclareEmphSequence{\sffamily\bfseries\upshape\color{themecolor}\emforce,\rmfamily\mdseries\normalcolor}
\AddToHook{env/thebibliography/begin}{\DeclareEmphSequence{\itshape,\upshape}}
% Keep serif bold inside table cells; elsewhere bold serif becomes sans-serif.
\newif\ifseriftablebold
\AddToHook{env/tabular/begin}{\seriftableboldtrue}
\AddToHook{env/tabular*/begin}{\seriftableboldtrue}
\AddToHook{env/tabularx/begin}{\seriftableboldtrue}
\AddToHook{env/tabulary/begin}{\seriftableboldtrue}
\AddToHook{env/longtable/begin}{\seriftableboldtrue}
\AddToHook{bfseries}{\ifseriftablebold\else
  \ifx\f@family\rmdef@ult\sffamily\bfseries\fi\fi}

\definecolor{themecolor}{HTML}{303F9F} % Emphasis (Material Indigo 700)
\definecolor{linkblue}{HTML}{1976D2} % Links (Material Blue 700)
% hyperref is loaded in paper.tex; fall back to plain text if it is removed.
\PassOptionsToPackage{colorlinks=true, allcolors=linkblue}{hyperref}
\AtBeginDocument{\providecommand{\href}[2]{#2}\providecommand{\url}[1]{#1}%
  \providecommand{\nolinkurl}[1]{\texttt{#1}}%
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

%% Title block commands
\newcommand{\email}[1]{\href{mailto:#1}{#1}}
\newtoks\correspondingauthor
\newtoks\links % \links{\link{<name>}{<url>} ...}; write # and % in a URL as \# and \%
\newtoks\logos % \logos{\logo{<height>}{<file>} ...}
\newcommand{\ifnotempty}[2]{\expandafter\ifx\expandafter\relax\the#1\relax\else#2\fi}
% Title links are separate lines, with one space after the label.
\newcommand{\link}[2]{\par\noindent\textsf{\textbf{#1:}}\space
  \href{#2}{{\ttfamily\nolinkurl{#2}}}\par\ignorespaces}
% Centered on the text line; multiply blending hides white logo backgrounds.
\newcommand{\logo}[2]{%
  \tikz[baseline={([yshift=-3pt]logo.center)}, blend mode=multiply]
    \node[inner sep=0pt, outer sep=0pt] (logo) {\includegraphics[height=#1]{#2}};%
  \hspace{2\spaceunit}\ignorespaces}
% Google Material Symbols (Apache License 2.0), drawn in the text color and size.
% To add one, copy the path of its 20px, weight 700 SVG from fonts.google.com/icons.
\usetikzlibrary{svg.path}
\newcommand{\defineicon}[2]{\@namedef{icon@#1}{#2}}
\newcommand{\icon}[1]{%
  \tikz[baseline=0.2em]{%
    \useasboundingbox (0,0) rectangle (1em,1em);
    \expanded{\noexpand\fill[xscale=1em/960, yscale=-1em/960] svg {\@nameuse{icon@#1}};}}}
\defineicon{arrow_outward}{m253-207-84-84 382-382H227v-118h526v526H635v-324L253-207Z}

%% Authors
\setcounter{Maxaffil}{0}
\setlength{\affilsep}{\spaceunit}
\renewcommand\Authfont{\normalfont\bfseries\fontsize{9}{13.5}\selectfont}
\renewcommand\Affilfont{\normalfont\fontsize{9}{13.5}\selectfont}
\renewcommand\AB@affilsepx{, \protect\Affilfont}
\renewcommand\Authands{ and }
% Keep each name on one line.
\NewCommandCopy\AB@origauthor\author
\renewcommand{\author}[2][]{\AB@origauthor[#1]{\mbox{#2}}}

%% Page number (from page 2) and footnotes
\pagestyle{fancy}
\fancyhf{}
\fancyfoot[R]{\normalfont\fontsize{8}{12}\selectfont\thepage}
\renewcommand{\headrulewidth}{0pt}
% Two units above the footnote rule, one below.
\setlength{\skip\footins}{3\spaceunit}
\renewcommand\footnoterule{%
  \kern-\dimexpr\spaceunit+0.5pt\relax
  \hrule width \columnwidth height 0.5pt
  \kern\spaceunit}

%% Title and abstract
% One box holds everything: \maketitle only prepares the page, and the abstract
% environment draws the box, so a paper needs both.
\tcbset{titlebox/.style={
  enhanced, frame hidden, boxrule=0pt, sharp corners,
  colback=gray, opacityback=0.08, % translucent grey background
  coltext=., % keep the text color of the page (tcolorbox defaults to black)
  parbox=false, boxsep=0pt, left=3\spaceunit, right=3\spaceunit, top=3\spaceunit, bottom=3\spaceunit,
  before={\par\noindent}, after={\par}}}
\newif\iftitlepending
\renewcommand{\maketitle}{%
  \thispagestyle{empty}%
  \global\@topnum\z@ % keep floats from going above the title (as in article.cls)
  \global\titlependingtrue
  \ifnotempty\correspondingauthor{% a footnote without a number
    \begingroup
      \let\@thefnmark\@empty
      \renewcommand\@makefntext[1]{\noindent##1}%
      \@footnotetext{\the\correspondingauthor}%
    \endgroup}}
\AtEndDocument{\iftitlepending
  \ClassWarningNoLine{template}{Title not printed: add an abstract after \string\maketitle}\fi}
% Gap of #1 units before the next paragraph, counting the \parskip it adds.
\newcommand{\blockgap}[1]{\par\nointerlineskip\vskip\dimexpr#1\spaceunit-\parskip\relax}
\renewenvironment{abstract}
  {\begin{tcolorbox}[titlebox]%
    {\def\leadingratio{1.25}\raggedright\color{black!85}\sffamily\bfseries\fontsize{20}{25}\selectfont\@title\par}%
    \blockgap{2}{\raggedright\@author\par}\blockgap{3}%
    \global\titlependingfalse
    \selectfont\ignorespaces}
  {\ifnotempty\links{\blockgap{3}{\raggedright\fontsize{9}{13.5}\selectfont\the\links\unskip\par}}%
    \ifnotempty\logos{\blockgap{3}\noindent\hfill\the\logos\unskip\par}%
    \end{tcolorbox}}

%% Sections
\newcommand{\headingfont}[2]{\def\leadingratio{1.25}\sffamily\bfseries\fontsize{#1}{#2}\selectfont}
\titleformat{\section}{\headingfont{14}{17.5}}{\thesection.}{0.5em}{#1}
\titleformat{name=\section,numberless}{\headingfont{14}{17.5}}{}{0em}{#1}
\titleformat{\subsection}{\headingfont{12}{15}}{\thesubsection.}{0.5em}{#1}
\titleformat{\subsubsection}{\headingfont{10}{12.5}}{\thesubsubsection.}{0.5em}{#1}
\titleformat{\paragraph}[runin]{\headingfont{10}{12.5}}{\theparagraph}{1em}{#1}
\titleformat{\subparagraph}[runin]{\headingfont{10}{12.5}}{\thesubparagraph}{1em}{#1}
% \parskip adds one more unit before and after each heading.
\titlespacing*{\section}{0pt}{2\spaceunit}{0pt}
\titlespacing*{\subsection}{0pt}{\spaceunit}{0pt}
\titlespacing*{\subsubsection}{0pt}{\spaceunit}{0pt}
\titlespacing*{\paragraph}{0pt}{\spaceunit}{2\spaceunit}

%% Captions
\captionsetup{
  font=small,
  skip=\spaceunit,
  labelfont=bf,
  singlelinecheck=off,
}
