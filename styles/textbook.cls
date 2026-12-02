% ============================================================================
% textbook.cls — Open STEM Textbook Class (v1.0)
% ----------------------------------------------------------------------------
% Self-contained, publication-grade LaTeX class for writing STEM textbooks.
% Requires XeLaTeX or LuaLaTeX.
%
% Class options:
%   oneside (default) — fixed left margin for screen/tablet & single-side print
%   twoside           — mirrored margins for double-sided book printing
%   plots             — loads pgfplots + fillbetween + `textbookplot` style
% ============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{textbook}[2026/12/02 v1.0 Open STEM Textbook Class]

\newif\iftb@twoside
\newif\iftb@plots
\DeclareOption{oneside}{\tb@twosidefalse\PassOptionsToClass{oneside}{book}}
\DeclareOption{twoside}{\tb@twosidetrue\PassOptionsToClass{twoside,openright}{book}}
\DeclareOption{plots}{\tb@plotstrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ExecuteOptions{oneside}
\ProcessOptions\relax

\LoadClass[11pt]{book}

\RequirePackage{iftex}
\ifXeTeX\else\ifLuaTeX\else
  \PackageError{textbook}{Requires XeLaTeX or LuaLaTeX}{%
    Compile with XeLaTeX (run `make` or set Compiler = XeLaTeX in Overleaf).}
\fi\fi

% ----------------------------------------------------------------------------
% 1. Page Geometry (balanced Tufte-inspired margin column + safe 0.75in trim)
% ----------------------------------------------------------------------------
\iftb@twoside
  \RequirePackage[
    paperwidth=8.5in,
    paperheight=11in,
    twoside=true,
    inner=0.95in,
    outer=2.2in,
    top=0.75in,
    bottom=0.85in,
    headheight=22pt,
    headsep=16pt,
    footskip=28pt,
    includeheadfoot,
    marginparwidth=1.5in,
    marginparsep=16pt
  ]{geometry}
\else
  \RequirePackage[
    paperwidth=8.5in,
    paperheight=11in,
    twoside=false,
    left=2.2in,
    right=0.95in,
    top=0.75in,
    bottom=0.85in,
    headheight=22pt,
    headsep=16pt,
    footskip=28pt,
    includeheadfoot,
    marginparwidth=1.5in,
    marginparsep=16pt
  ]{geometry}
\fi

% ----------------------------------------------------------------------------
% 2. Canonical MIT Press / Princeton Color Palette (WCAG AA+ & print-safe)
% ----------------------------------------------------------------------------
\RequirePackage[dvipsnames,svgnames]{xcolor}
\definecolor{Primary}{HTML}{1B365D}    % Oxford Ink (12.1:1 AAA)
\definecolor{Secondary}{HTML}{9E3A1E}  % Sienna Ink (6.8:1 AA+)
\definecolor{Tertiary}{HTML}{2A6F5E}   % Deep Pine  (5.9:1 AA)
\definecolor{Charcoal}{HTML}{22272E}   % Editorial Charcoal (15.0:1 AAA)
\definecolor{MutedText}{HTML}{525C68}  % Slate Graphite (6.8:1 AA+)
\definecolor{SoftTint}{HTML}{EEF2F6}   % Paper Slate Wash
\definecolor{WarmTint}{HTML}{FAF5F0}   % Warm Paper Wash
\definecolor{PineTint}{HTML}{EFF6F4}   % Soft Pine Wash
\definecolor{RuleGray}{HTML}{C4CBD4}   % Cool Hairline
\colorlet{Link}{Primary}

% ----------------------------------------------------------------------------
% 3. Math & Unified OpenType Typography (STIX Two + Sans + JetBrains Mono)
% ----------------------------------------------------------------------------
\RequirePackage{amsmath}
\RequirePackage{mathtools}
\RequirePackage{amsthm}
\RequirePackage{fontspec}
\RequirePackage{unicode-math}

\IfFontExistsTF{STIXTwoText-Regular.otf}{%
  \setmainfont{STIXTwoText}[
    Extension=.otf,
    UprightFont=*-Regular,
    BoldFont=*-Bold,
    ItalicFont=*-Italic,
    BoldItalicFont=*-BoldItalic,
    Ligatures=TeX
  ]%
  \setmathfont{STIXTwoMath-Regular.otf}%
}{%
  \setmainfont{TeX Gyre Termes}[Ligatures=TeX]%
  \setmathfont{TeX Gyre Termes Math}%
}

\IfFontExistsTF{Helvetica Neue}{%
  \setsansfont{Helvetica Neue}[Scale=MatchLowercase,Ligatures=TeX]%
}{%
  \IfFontExistsTF{Helvetica}{%
    \setsansfont{Helvetica}[Scale=MatchLowercase,Ligatures=TeX]%
  }{%
    \setsansfont{TeX Gyre Heros}[Scale=MatchLowercase,Ligatures=TeX]%
  }%
}

\IfFontExistsTF{JetBrains Mono}{%
  \setmonofont{JetBrains Mono}[Scale=0.82, AutoFakeBold=1.4, AutoFakeSlant=0.18]%
}{%
  \setmonofont{TeX Gyre Cursor}[Scale=0.88]%
}

\RequirePackage{microtype}
\RequirePackage{setspace}
\setstretch{1.08}
\setlength{\emergencystretch}{1.5em}
\color{Charcoal}

% ----------------------------------------------------------------------------
% 4. Graphics, Tables, Units, Code, Bibliography, & Indexing
% ----------------------------------------------------------------------------
\RequirePackage{graphicx}
\graphicspath{{figures/}}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{siunitx}
\sisetup{
  detect-all,
  per-mode=symbol,
  range-phrase=--,
  range-units=single
}
\RequirePackage{enumitem}
\setlist{topsep=4pt, itemsep=2pt, parsep=0pt}
\RequirePackage{needspace}
\RequirePackage{marginnote}
\iftb@twoside\else\reversemarginpar\fi

\RequirePackage{tikz}
\usetikzlibrary{calc,positioning}

\iftb@plots
  \RequirePackage{pgfplots}
  \pgfplotsset{compat=1.18}
  \usepgfplotslibrary{fillbetween}
  \pgfplotsset{
    textbookplot/.style={
      width=0.84\textwidth,
      height=5.6cm,
      axis lines=left,
      axis line style={Charcoal, line width=0.7pt},
      tick style={MutedText, line width=0.5pt},
      tick align=outside,
      tick label style={font=\sffamily\footnotesize, color=Charcoal},
      label style={font=\sffamily\small\bfseries, color=Charcoal},
      grid=major,
      major grid style={RuleGray!55, line width=0.4pt, dashed},
      legend style={
        draw=none,
        fill=white,
        fill opacity=0.9,
        text opacity=1,
        font=\sffamily\footnotesize,
        cells={anchor=west},
        inner sep=4pt
      },
      cycle list={
        {Primary, line width=1.2pt},
        {Secondary, line width=1.2pt, dashed},
        {Tertiary, line width=1.2pt, dotted}
      }
    }
  }
\fi

% Code listings (clean editorial styling for CS / engineering textbooks)
\RequirePackage{listings}
\lstdefinestyle{textbookcode}{
  basicstyle=\ttfamily\small\color{Charcoal},
  keywordstyle=\bfseries\color{Primary},
  commentstyle=\itshape\color{MutedText},
  stringstyle=\color{Secondary},
  numberstyle=\sffamily\scriptsize\color{MutedText},
  numbers=left,
  numbersep=10pt,
  backgroundcolor=\color{SoftTint},
  frame=single,
  rulecolor=\color{RuleGray},
  framesep=6pt,
  xleftmargin=18pt,
  xrightmargin=4pt,
  aboveskip=10pt,
  belowskip=10pt,
  breaklines=true,
  tabsize=2,
  showstringspaces=false,
  columns=flexible
}
\lstset{style=textbookcode}

% Minimal tcolorbox (skins + breakable ONLY — fast compile)
\RequirePackage{tcolorbox}
\tcbuselibrary{skins,breakable}

% Bibliography (BibLaTeX + native BibTeX backend — fast & 100% cross-platform)
\RequirePackage[
  backend=bibtex,
  style=numeric-comp,
  sorting=nyt,
  giveninits=true,
  doi=false,
  isbn=false
]{biblatex}

% Index (handled cleanly by latexmk + makeindex without shell-escape)
\RequirePackage[noautomatic]{imakeidx}
\makeindex[title=Index, columns=2, intoc]

% ----------------------------------------------------------------------------
% 5. Captions, Headers, Part/Chapter/Section Titles, & TOC
% ----------------------------------------------------------------------------
\RequirePackage{caption}
\DeclareCaptionFont{tblabel}{\sffamily\bfseries\footnotesize\color{Primary}}
\DeclareCaptionFont{tbtext}{\rmfamily\footnotesize\color{Charcoal}}
\captionsetup{
  labelfont=tblabel,
  textfont=tbtext,
  labelsep=period,
  skip=6pt
}

\RequirePackage{titlesec}
\RequirePackage{tocloft}
\RequirePackage{fancyhdr}

% Running headers
\pagestyle{fancy}
\fancyhf{}
\iftb@twoside
  \fancyhead[LE]{\rmfamily\small\color{MutedText}\thepage}
  \fancyhead[RE]{\sffamily\bfseries\footnotesize\color{MutedText}\MakeUppercase{\leftmark}}
  \fancyhead[LO]{\sffamily\bfseries\footnotesize\color{MutedText}\MakeUppercase{\rightmark}}
  \fancyhead[RO]{\rmfamily\small\color{MutedText}\thepage}
\else
  \fancyhead[L]{\sffamily\bfseries\footnotesize\color{MutedText}\MakeUppercase{\leftmark}}
  \fancyhead[R]{\rmfamily\small\color{MutedText}\thepage}
\fi
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\headrule}{\hbox to\headwidth{\color{RuleGray}\leaders\hrule height \headrulewidth\hfill}}
\renewcommand{\chaptermark}[1]{\markboth{\if@mainmatter\@chapapp\ \thechapter\quad\fi #1}{}}
\renewcommand{\sectionmark}[1]{\markright{\thesection\quad #1}}

\fancypagestyle{plain}{%
  \fancyhf{}
  \renewcommand{\headrulewidth}{0pt}
  \fancyfoot[R]{\rmfamily\small\color{MutedText}\thepage}
}

% Part opener (clean full-page divider for multi-part textbooks)
\titleformat{\part}[display]
  {\thispagestyle{empty}\normalfont\raggedright}
  {\vspace*{1.6in}\sffamily\bfseries\small\color{Primary}\MakeUppercase{Part \thepart}}
  {10pt}
  {\sffamily\bfseries\fontsize{26}{32}\selectfont\color{Charcoal}}
  [\vspace{12pt}{\color{Primary}\rule{3cm}{2pt}}]

% Chapter opener (real \chapter — auto-TOC, bookmarks, \nameref, APPENDIX A)
\titleformat{\chapter}[display]
  {\normalfont\raggedright}
  {\sffamily\bfseries\footnotesize\color{Primary}\MakeUppercase{\@chapapp\ \thechapter}}
  {4pt}
  {\sffamily\bfseries\LARGE\color{Charcoal}}
  [\vspace{6pt}{\color{RuleGray}\hrule height 0.8pt}]

\titleformat{name=\chapter,numberless}[display]
  {\normalfont\raggedright}
  {}
  {0pt}
  {\sffamily\bfseries\LARGE\color{Charcoal}}
  [\vspace{6pt}{\color{RuleGray}\hrule height 0.8pt}]

\titlespacing*{\chapter}{0pt}{0pt}{20pt}

% Section & Subsection headings (zero descender collision, proper proximity)
\newcommand{\tb@secbadge}[1]{%
  \colorbox{SoftTint}{\strut\sffamily\bfseries\normalsize\color{Primary}\,#1\,}%
}

\titleformat{\section}[hang]
  {\Needspace*{7\baselineskip}\sffamily\bfseries\large\color{Charcoal}}
  {\tb@secbadge{\thesection}}
  {0.6em}
  {}
  [\vspace{4pt}{\color{RuleGray}\hrule height 0.6pt}]
\titlespacing*{\section}{0pt}{1.8\baselineskip}{0.65\baselineskip}

\titleformat{\subsection}[hang]
  {\Needspace*{5\baselineskip}\sffamily\bfseries\normalsize\color{Primary}}
  {\thesubsection}
  {0.6em}
  {}
\titlespacing*{\subsection}{0pt}{1.2\baselineskip}{0.4\baselineskip}

\titleformat{\subsubsection}[hang]
  {\Needspace*{4\baselineskip}\sffamily\bfseries\small\color{Charcoal}}
  {}
  {0pt}
  {}
\titlespacing*{\subsubsection}{0pt}{0.9\baselineskip}{0.25\baselineskip}

% Table of Contents styling
\renewcommand{\contentsname}{Contents}
\renewcommand{\cfttoctitlefont}{\sffamily\bfseries\LARGE\color{Charcoal}}
\renewcommand{\cftaftertoctitle}{\par\vspace{6pt}{\color{RuleGray}\hrule height 0.8pt}\vspace{8pt}}
\setlength{\cftbeforetoctitleskip}{0pt}
\setlength{\cftaftertoctitleskip}{12pt}
\setlength{\cftbeforepartskip}{14pt}
\renewcommand{\cftpartfont}{\sffamily\bfseries\normalsize\color{Primary}}
\renewcommand{\cftpartpagefont}{\sffamily\bfseries\normalsize\color{Primary}}
\setlength{\cftbeforechapskip}{7pt}
\renewcommand{\cftchapfont}{\sffamily\bfseries\normalsize\color{Charcoal}}
\renewcommand{\cftchappagefont}{\sffamily\bfseries\normalsize\color{Primary}}
\renewcommand{\cftchapleader}{\hfill}
\renewcommand{\cftchapdotsep}{\cftnodots}
\setlength{\cftbeforesecskip}{2pt}
\renewcommand{\cftsecfont}{\rmfamily\normalsize\color{Charcoal}}
\renewcommand{\cftsecpagefont}{\rmfamily\small\color{MutedText}}

% ----------------------------------------------------------------------------
% 6. Hyperref, Bookmarks, & Cleveref (ALWAYS LOADED LAST)
% ----------------------------------------------------------------------------
\RequirePackage[
  colorlinks=true,
  linkcolor=Link,
  urlcolor=Link,
  citecolor=Link,
  pdfborder={0 0 0}
]{hyperref}
\RequirePackage{bookmark}
\RequirePackage[nameinlink,noabbrev]{cleveref}

% ----------------------------------------------------------------------------
% 7. Unified Pedagogical & Mathematical Callout System
% ----------------------------------------------------------------------------
\tcbset{
  tbbox/.style={
    enhanced,
    breakable,
    arc=1.5pt,
    boxrule=0.4pt,
    colframe=RuleGray,
    left=10pt,
    right=10pt,
    top=8pt,
    bottom=8pt,
    before skip=10pt,
    after skip=10pt,
    fonttitle=\sffamily\bfseries\small,
    detach title,
    before upper={\tcbtitle\par\nobreak\smallskip\noindent}
  }
}

% Counters synchronized with chapter numbering
\newcounter{tbdef}[chapter]
\renewcommand{\thetbdef}{\thechapter.\arabic{tbdef}}
\newcounter{tbthm}[chapter]
\renewcommand{\thetbthm}{\thechapter.\arabic{tbthm}}
\newcounter{tbex}[chapter]
\renewcommand{\thetbex}{\thechapter.\arabic{tbex}}
\newcounter{tbexercise}[chapter]
\renewcommand{\thetbexercise}{\thechapter.\arabic{tbexercise}}

\crefname{tbdef}{Definition}{Definitions}
\crefname{tbthm}{Theorem}{Theorems}
\crefname{tbex}{Example}{Examples}
\crefname{tbexercise}{Exercise}{Exercises}

% Chapter Objectives / "In This Chapter" opener box
\NewDocumentEnvironment{chapteroverview}{O{In This Chapter}}{%
  \Needspace*{5\baselineskip}%
  \begin{tcolorbox}[
    tbbox,
    colback=SoftTint,
    borderline west={2.5pt}{0pt}{Primary},
    coltitle=Primary,
    title={\MakeUppercase{#1}}
  ]%
  \begin{itemize}[leftmargin=1.3em, itemsep=2pt, topsep=2pt]
}{%
  \end{itemize}%
  \end{tcolorbox}%
}

% Definition
\NewDocumentEnvironment{definition}{O{} O{}}{%
  \Needspace*{5\baselineskip}%
  \refstepcounter{tbdef}%
  \if\relax\detokenize{#2}\relax\else\label{#2}\fi
  \begin{tcolorbox}[
    tbbox,
    colback=SoftTint,
    borderline west={2.5pt}{0pt}{Primary},
    coltitle=Primary,
    title={DEFINITION~\thetbdef\if\relax\detokenize{#1}\relax\else\quad\normalfont\itshape\color{Charcoal}#1\fi}
  ]%
}{%
  \end{tcolorbox}%
}

% Theorem / Lemma / Proposition / Corollary (shared counter for clean book numbering)
\NewDocumentEnvironment{theorem}{O{} O{}}{%
  \Needspace*{5\baselineskip}%
  \refstepcounter{tbthm}%
  \if\relax\detokenize{#2}\relax\else\label{#2}\fi
  \begin{tcolorbox}[
    tbbox,
    colback=SoftTint,
    borderline west={2.5pt}{0pt}{Charcoal},
    coltitle=Charcoal,
    title={THEOREM~\thetbthm\if\relax\detokenize{#1}\relax\else\quad\normalfont\itshape\color{Charcoal}#1\fi}
  ]%
}{%
  \end{tcolorbox}%
}

\NewDocumentEnvironment{lemma}{O{} O{}}{%
  \Needspace*{5\baselineskip}%
  \refstepcounter{tbthm}%
  \if\relax\detokenize{#2}\relax\else\label{#2}\fi
  \begin{tcolorbox}[
    tbbox,
    colback=SoftTint,
    borderline west={2.5pt}{0pt}{Charcoal},
    coltitle=Charcoal,
    title={LEMMA~\thetbthm\if\relax\detokenize{#1}\relax\else\quad\normalfont\itshape\color{Charcoal}#1\fi}
  ]%
}{%
  \end{tcolorbox}%
}

\NewDocumentEnvironment{proposition}{O{} O{}}{%
  \Needspace*{5\baselineskip}%
  \refstepcounter{tbthm}%
  \if\relax\detokenize{#2}\relax\else\label{#2}\fi
  \begin{tcolorbox}[
    tbbox,
    colback=SoftTint,
    borderline west={2.5pt}{0pt}{Charcoal},
    coltitle=Charcoal,
    title={PROPOSITION~\thetbthm\if\relax\detokenize{#1}\relax\else\quad\normalfont\itshape\color{Charcoal}#1\fi}
  ]%
}{%
  \end{tcolorbox}%
}

\NewDocumentEnvironment{corollary}{O{} O{}}{%
  \Needspace*{5\baselineskip}%
  \refstepcounter{tbthm}%
  \if\relax\detokenize{#2}\relax\else\label{#2}\fi
  \begin{tcolorbox}[
    tbbox,
    colback=SoftTint,
    borderline west={2.5pt}{0pt}{MutedText},
    coltitle=Charcoal,
    title={COROLLARY~\thetbthm\if\relax\detokenize{#1}\relax\else\quad\normalfont\itshape\color{Charcoal}#1\fi}
  ]%
}{%
  \end{tcolorbox}%
}

% Clean proof styling with Oxford Ink QED square
\renewcommand{\qedsymbol}{\textcolor{Primary}{\rule{0.55em}{0.55em}}}
\renewenvironment{proof}[1][\proofname]{%
  \par\pushQED{\qed}\normalfont\topsep6\p@\@plus6\p@\relax
  \trivlist\item[\hskip\labelsep\sffamily\bfseries\small\color{Primary}#1.\enskip]\ignorespaces
}{%
  \popQED\endtrivlist\@endpefalse
}

% Worked Example + inline \solution marker
\NewDocumentEnvironment{example}{O{} O{}}{%
  \Needspace*{6\baselineskip}%
  \refstepcounter{tbex}%
  \if\relax\detokenize{#2}\relax\else\label{#2}\fi
  \begin{tcolorbox}[
    tbbox,
    colback=WarmTint,
    borderline west={2.5pt}{0pt}{Secondary},
    coltitle=Secondary,
    title={EXAMPLE~\thetbex\if\relax\detokenize{#1}\relax\else\quad\normalfont\itshape\color{Charcoal}#1\fi}
  ]%
}{%
  \end{tcolorbox}%
}

\newcommand{\solution}{%
  \par\medskip\noindent
  {\sffamily\bfseries\footnotesize\color{Secondary}SOLUTION}\hspace{0.7em}%
}

% Key Takeaway (Deep Pine) & Common Pitfall (Sienna) & Remark (Subtle Graphite)
\NewDocumentEnvironment{takeaway}{O{Key Takeaway}}{%
  \Needspace*{4\baselineskip}%
  \begin{tcolorbox}[
    tbbox,
    colback=PineTint,
    borderline west={2.5pt}{0pt}{Tertiary},
    coltitle=Tertiary,
    title={\MakeUppercase{#1}}
  ]%
}{%
  \end{tcolorbox}%
}

\NewDocumentEnvironment{pitfall}{O{Common Pitfall}}{%
  \Needspace*{4\baselineskip}%
  \begin{tcolorbox}[
    tbbox,
    colback=WarmTint,
    borderline west={2.5pt}{0pt}{Secondary},
    coltitle=Secondary,
    title={\MakeUppercase{#1}}
  ]%
}{%
  \end{tcolorbox}%
}

\NewDocumentEnvironment{remark}{O{Remark}}{%
  \Needspace*{4\baselineskip}%
  \begin{tcolorbox}[
    enhanced,
    breakable,
    colback=white,
    colframe=white,
    boxrule=0pt,
    arc=0pt,
    borderline west={1.8pt}{0pt}{MutedText},
    left=10pt,
    right=4pt,
    top=3pt,
    bottom=3pt,
    before skip=8pt,
    after skip=8pt
  ]%
  {\sffamily\bfseries\footnotesize\color{MutedText}\MakeUppercase{#1}}\hspace{0.6em}%
}{%
  \end{tcolorbox}%
}

% ----------------------------------------------------------------------------
% 8. End-of-Chapter Exercises
% ----------------------------------------------------------------------------
\NewDocumentEnvironment{exercises}{O{Exercises}}{%
  \section*{#1}%
  \addcontentsline{toc}{section}{#1}%
  \setcounter{tbexercise}{0}%
}{}

\NewDocumentEnvironment{exercise}{O{}}{%
  \Needspace*{4\baselineskip}%
  \refstepcounter{tbexercise}%
  \if\relax\detokenize{#1}\relax\else\label{#1}\fi
  \par\addvspace{0.7\baselineskip}\noindent
  {\sffamily\bfseries\small\color{Primary}\thetbexercise.}\hspace{0.6em}%
}{%
  \par\vspace{0.2\baselineskip}%
}

\newcommand{\hint}[1]{%
  \par\smallskip\noindent{\sffamily\bfseries\footnotesize\color{MutedText}Hint:}\hspace{0.4em}{\small\color{MutedText}#1}%
}

% ----------------------------------------------------------------------------
% 9. Tufte-Style Margin Assets (shared figure counter — zero duplicate numbers)
% ----------------------------------------------------------------------------
\NewDocumentCommand{\MarginFigure}{O{0pt} m m O{}}{%
  \refstepcounter{figure}%
  \if\relax\detokenize{#4}\relax\else\label{#4}\fi
  \marginnote{%
    \begin{minipage}{\marginparwidth}
      \centering
      #2\\[4pt]
      {\raggedright\sffamily\bfseries\footnotesize\color{Primary}Figure~\thefigure.\enskip}%
      {\rmfamily\footnotesize\color{Charcoal}#3\par}%
    \end{minipage}%
  }[#1]%
}

\NewDocumentCommand{\MarginNote}{O{0pt} m}{%
  \marginnote{\raggedright\rmfamily\footnotesize\color{MutedText}#2}[#1]%
}

% Bold term in text + index entry + crisp glossary cue in margin
\NewDocumentCommand{\MarginTerm}{O{0pt} m m}{%
  \textbf{\color{Charcoal}#2}\index{#2}%
  \marginnote{\raggedright{\sffamily\bfseries\footnotesize\color{Primary}#2}\par\vspace{1pt}{\rmfamily\footnotesize\color{MutedText}#3}}[#1]%
}

% ----------------------------------------------------------------------------
% 10. Semantic Math & Text Helpers
% ----------------------------------------------------------------------------
\newcommand{\vect}[1]{\mathbf{#1}}
\newcommand{\R}{\mathbb{R}}
\newcommand{\C}{\mathbb{C}}
\newcommand{\Z}{\mathbb{Z}}
\newcommand{\N}{\mathbb{N}}
\newcommand{\dd}{\,\mathrm{d}}
\newcommand{\keyword}[1]{\textbf{\color{Charcoal}#1}\index{#1}}
\newcommand{\code}[1]{\texttt{#1}}
\DeclareMathOperator{\Span}{span}
\DeclareMathOperator{\rank}{rank}

% Frontmatter unnumbered chapter that still appears in TOC & running header
\newcommand{\FrontChapter}[1]{%
  \chapter*{#1}%
  \addcontentsline{toc}{chapter}{#1}%
  \markboth{#1}{#1}%
}

\endinput
