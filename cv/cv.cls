% Shared design of all CV language versions. Keep it free of translatable text.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cv}[2026/12/28 Curriculum vitae]

% singlecolumn option: ignores the column splits, for job portals that parse the PDF text
\newif\ifsinglecolumn
\DeclareOption{singlecolumn}{\singlecolumntrue}
\ProcessOptions\relax

\LoadClass[10pt,a4paper]{article}

% Encoding and fonts (glyphtounicode keeps the PDF text searchable)
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage{textcomp}
\RequirePackage[scaled=0.92]{helvet}
\renewcommand{\familydefault}{\sfdefault}
\input{glyphtounicode}
\pdfgentounicode=1

% Layout
\RequirePackage[hmargin=1.8cm,vmargin=1.4cm]{geometry}
\RequirePackage{microtype}
\RequirePackage[document]{ragged2e}
\setlength{\RaggedRightRightskip}{0pt plus 8em}
\RequirePackage{enumitem}
\RequirePackage{titlesec}
\RequirePackage{needspace}
\RequirePackage{multicol}
\RequirePackage{array}
\RequirePackage{xcolor}
\RequirePackage[hidelinks]{hyperref}

\definecolor{accent}{HTML}{1F4E79}
\definecolor{muted}{HTML}{5F6B76}

\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\linespread{1.08}
\hyphenpenalty=10000
\exhyphenpenalty=10000

% Keep a section title together with the start of its content
\AddToHook{cmd/section/before}{\par\Needspace{12\baselineskip}}
\AddToHook{cmd/subsection/before}{\par\Needspace{6\baselineskip}}
\AddToHook{cmd/subsubsection/before}{\par\Needspace{5\baselineskip}}
\setcounter{secnumdepth}{0}
\titleformat{\section}{\Large\bfseries\color{accent}}{}{0pt}{}[{\color{accent}\titlerule[0.8pt]}]
\titlespacing*{\section}{0pt}{15pt}{8pt}
\titleformat{\subsection}{\large\bfseries\color{accent}}{}{0pt}{}
\titlespacing*{\subsection}{0pt}{12pt}{1pt}
\titleformat{\subsubsection}{\normalsize\bfseries}{}{0pt}{}
\titlespacing*{\subsubsection}{0pt}{8pt}{1pt}

\setlist[itemize]{leftmargin=1.2em, labelsep=0.45em, topsep=0pt, itemsep=0pt, parsep=0pt, partopsep=0pt}
% Filled dot in odd levels, hollow dot in even levels
\newcommand{\filleddot}{{\color{accent}\textbullet}}
\newcommand{\hollowdot}{{\color{accent}\raisebox{0.15ex}{\scriptsize$\circ$}}}
\setlist[itemize,1]{label=\filleddot}
\setlist[itemize,2]{label=\hollowdot}
\setlist[itemize,3]{label=\filleddot}
\setlist[itemize,4]{label=\hollowdot}

% columns environment: two columns, separated by \nextcolumn
\setlength{\columnsep}{1.8em}
\setlength{\multicolsep}{0pt}
\newenvironment{columns}
  {\begin{multicols}{2}\raggedcolumns\renewcommand{\Needspace}[1]{}}
  {\end{multicols}}
\newcommand{\nextcolumn}{\columnbreak}
\ifsinglecolumn
  \renewenvironment{columns}{\par}{\par}
  \renewcommand{\nextcolumn}{\par}
\fi

% \name{Full name}
\newcommand{\name}[1]{{\Huge\bfseries\color{accent}#1\par}\vspace{5pt}}

% fields environment: aligned list of \field{Label}{Value}, one per line
\newenvironment{fields}
  {\begin{tabular}[t]{@{}>{\color{muted}}l@{\hspace{1em}}l@{}}}
  {\end{tabular}\par}
\newcommand{\field}[2]{#1 & #2 \\}

% \link{URL}{Text}
\newcommand{\link}[2]{\href{#1}{\color{accent}#2}}

% \period{Period}: dates, in the line below a title
\newcommand{\period}[1]{{\color{muted}#1\par}\nobreak}

% \organization{Name}{URL (may be empty)}: subsection of a company or institution, which
% contains one or more \position
\newcommand{\organization}[2]{%
  \subsection[#1]{\if\relax\detokenize{#2}\relax#1\else\link{#2}{#1}\fi}}

% \position{Title}{Period}: role or degree inside an \organization
\newcommand{\position}[2]{\subsubsection{#1}\period{#2}}

% \heading{Label}: introduces an itemize
\newcommand{\heading}[1]{{\color{muted}#1:}\par\nobreak}

% prose environment: running text, with spacing between paragraphs
\newenvironment{prose}{\par\setlength{\parskip}{5pt}}{\par}
