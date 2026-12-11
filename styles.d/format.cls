
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{format}[2026/12/11 Classe personnalisee Quarto]

% --------------------------------------------------
% Classe de document
% --------------------------------------------------

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[10pt,twocolumn]{article}

% --------------------------------------------------
% Packages
% --------------------------------------------------

\RequirePackage{xcolor}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\RequirePackage{lastpage}

\RequirePackage[
  a4paper,
  top=2cm,
  bottom=2cm,
  left=1.5cm,
  right=1.5cm,
  headheight=24pt,
  headsep=0.5cm,
  footskip=1cm
]{geometry}

% --------------------------------------------------
% Couleurs
% --------------------------------------------------

\definecolor{couleurPrincipale}{HTML}{C75200}
\definecolor{couleurTexte}{HTML}{000000}
\definecolor{couleurBlanche}{HTML}{FFFFFF}

\AtBeginDocument{\color{couleurTexte}}

% --------------------------------------------------
% Mise en page générale
% --------------------------------------------------

\setlength{\columnsep}{0.7cm}

\setlength{\headheight}{24pt}
\setlength{\headsep}{20pt}
\setlength{\footskip}{35pt}

% --------------------------------------------------
% Numérotation hiérarchique des titres
% --------------------------------------------------

% I.
\renewcommand{\thesection}{\Roman{section}}

% I.A.
\renewcommand{\thesubsection}{%
  \thesection.\Alph{subsection}%
}

% I.A.1.
\renewcommand{\thesubsubsection}{%
  \thesubsection.\arabic{subsubsection}%
}

% I.A.1.b.
\renewcommand{\theparagraph}{%
  \thesubsubsection.\alph{paragraph}%
}

% Profondeur de numérotation
\setcounter{secnumdepth}{4}

% Profondeur de la table des matières
\setcounter{tocdepth}{4}

% --------------------------------------------------
% Titres des sections
% --------------------------------------------------

\titleformat{\section}
  {\normalfont\Large\bfseries\color{couleurPrincipale}}
  {\thesection.}{0.8em}{}

\titleformat{\subsection}
  {\normalfont\large\bfseries\color{couleurPrincipale}}
  {\thesubsection.}{0.8em}{}

\titleformat{\subsubsection}
  {\normalfont\normalsize\bfseries\color{couleurPrincipale}}
  {\thesubsubsection.}{0.8em}{}

\titleformat{\paragraph}[runin]
  {\normalfont\normalsize\bfseries\color{couleurPrincipale}}
  {\theparagraph.}{0.8em}{}

% Espacements des titres
\titlespacing*{\section}{0pt}{1.5em}{0.7em}
\titlespacing*{\subsection}{0pt}{1.2em}{0.5em}
\titlespacing*{\subsubsection}{0pt}{1em}{0.4em}
\titlespacing*{\paragraph}{0pt}{0.8em}{0.5em}

% --------------------------------------------------
% Page de titre compacte
% --------------------------------------------------

\makeatletter

\def\@maketitle{%
  \begin{center}
    \vspace*{-0.5em}

    \begin{minipage}{0.85\textwidth}
      \centering

      {\Large\bfseries\color{couleurPrincipale}
        \@title\par}

      \vspace{0.4em}

      {\small\@author\par}

      \vspace{0.2em}

      {\footnotesize\@date\par}
    \end{minipage}

    \vspace{0.5em}
  \end{center}
}

\makeatother

% --------------------------------------------------
% En-tête pleine largeur
% --------------------------------------------------

\newcommand{\formatHeader}{%
  \begin{tikzpicture}[remember picture, overlay]
    \fill[couleurPrincipale]
      (current page.north west)
      rectangle
      ([yshift=-24pt]current page.north east);

    \node[
      anchor=north west,
      text=couleurBlanche,
      inner sep=0pt
    ] at ([xshift=1.5cm, yshift=-6pt]current page.north west) {
      \textbf{Relations internationales de la France sous la Ve République de 1959 à 2017}
    };

    \node[
      anchor=north east,
      text=couleurBlanche,
      inner sep=0pt
    ] at ([xshift=-1.5cm, yshift=-6pt]current page.north east) {
      \textbf{M1 MIASHS - 2026/2027}
    };
  \end{tikzpicture}%
}

% --------------------------------------------------
% Pied de page pleine largeur
% --------------------------------------------------

\newcommand{\formatFooter}{%
  \begin{tikzpicture}[remember picture, overlay]
    \fill[couleurPrincipale]
      (current page.south west)
      rectangle
      ([yshift=24pt]current page.south east);

    \node[
      anchor=south west,
      text=couleurBlanche,
      inner sep=0pt
    ] at ([xshift=1.5cm, yshift=6pt]current page.south west) {
      \textbf{Alec De Bonet d'Oleon, Valentin BESNARD}
    };

    \node[
      anchor=south east,
      text=couleurBlanche,
      inner sep=0pt
    ] at ([xshift=-1.5cm, yshift=6pt]current page.south east) {
      \textbf{\thepage/\pageref*{LastPage}}
    };
  \end{tikzpicture}%
}

% --------------------------------------------------
% Configuration fancyhdr
% --------------------------------------------------

\pagestyle{fancy}
\fancyhf{}

\fancyhead[C]{\formatHeader}
\fancyfoot[C]{\formatFooter}

\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}

\fancypagestyle{plain}{
  \fancyhf{}

  \fancyhead[C]{\formatHeader}
  \fancyfoot[C]{\formatFooter}

  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
}
