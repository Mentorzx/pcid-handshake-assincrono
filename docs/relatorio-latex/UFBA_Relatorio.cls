\NeedsTeXFormat{LaTeX2e}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  Classe para relatórios técnicos de disciplina - UFBA
%  Adaptada da classe CCEE_UFBA_Class (André P. N. Tahim e Cristiane
%  Paim, Colegiado de Eng. Elétrica da UFBA, 2021), baseada no abnTeX2.
%  Removidos os elementos de TCC (folha de aprovação, banca,
%  dedicatória, epígrafe, agradecimentos e texto de obtenção de grau).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\ProvidesClass{UFBA_Relatorio}[2026/12/01 Relatorio tecnico de disciplina - UFBA]
\LoadClass[
	12pt,
	oneside,       % leitura em tela; sem páginas em branco
	openany,
	a4paper,
	brazil,
]{abntex2}

% ---------------------------------------------------------------------
% Pacotes
% ---------------------------------------------------------------------
\RequirePackage{lmodern}
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage{indentfirst}
\RequirePackage[table,dvipsnames]{xcolor}
\RequirePackage{graphicx}
\RequirePackage{microtype}
\RequirePackage{amsmath,amssymb}
\RequirePackage{icomma}
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{multirow}
\RequirePackage{array}
\RequirePackage{float}
\RequirePackage{csquotes}
\RequirePackage{siunitx}
\sisetup{output-decimal-marker={,},group-separator={.},group-minimum-digits=4,
         detect-all}
\RequirePackage{tikz}
\usetikzlibrary{arrows.meta,positioning,calc,fit,backgrounds,automata,shapes.geometric}
\RequirePackage{listings}
\RequirePackage[brazilian,hyperpageref]{backref}
\RequirePackage[alf]{abntex2cite}

\graphicspath{{figuras/}}

% ---------------------------------------------------------------------
% Dados específicos do relatório
% ---------------------------------------------------------------------
\providecommand{\imprimirdisciplina}{}
\newcommand{\disciplina}[1]{\renewcommand{\imprimirdisciplina}{#1}}
\providecommand{\imprimirprofessor}{}
\newcommand{\professor}[1]{\renewcommand{\imprimirprofessor}{#1}}
\providecommand{\imprimirdepartamento}{}
\newcommand{\departamento}[1]{\renewcommand{\imprimirdepartamento}{#1}}

% ---------------------------------------------------------------------
% Backref
% ---------------------------------------------------------------------
\renewcommand{\backrefpagesname}{Citado na(s) página(s):~}
\renewcommand{\backref}{}
\renewcommand*{\backrefalt}[4]{%
	\ifcase #1 Nenhuma citação no texto.%
	\or Citado na página #2.%
	\else Citado #1 vezes nas páginas #2.%
	\fi}

% ---------------------------------------------------------------------
% Capa
% ---------------------------------------------------------------------
\renewcommand{\imprimircapa}{%
	\begin{capa}%
		\center
		\noindent
		\begin{minipage}[b]{0.18\textwidth}
			\includegraphics[width=\linewidth]{brasaoUfba2}
		\end{minipage}%
		\begin{minipage}[b][2.3cm]{0.64\textwidth}
			\centering\bfseries
			{\ABNTEXchapterfont\large Universidade Federal da Bahia} \vfill
			{\ABNTEXchapterfont\large Escola Politécnica} \vfill
			{\ABNTEXchapterfont\normalsize\imprimirdepartamento}
		\end{minipage}%
		\begin{minipage}[b]{0.18\textwidth}
			\includegraphics[width=\linewidth]{brasao_escola_politecnica}
		\end{minipage}\\[1.2cm]
		{\ABNTEXchapterfont\large\imprimirdisciplina}
		\vfill
		\begin{center}
			\ABNTEXchapterfont\bfseries\LARGE\imprimirtitulo
		\end{center}
		\vspace{0.6cm}
		{\ABNTEXchapterfont\large\imprimirtipotrabalho}
		\vfill
		{\ABNTEXchapterfont\large\imprimirautor}
		\vfill
		{\ABNTEXchapterfont\large Professor: \imprimirprofessor}
		\vfill
		{\ABNTEXchapterfont\imprimirlocal}\\
		{\ABNTEXchapterfont\imprimirdata}
		\vspace*{0.6cm}
	\end{capa}
}

% ---------------------------------------------------------------------
% Folha de rosto
% ---------------------------------------------------------------------
\makeatletter
\renewcommand{\folhaderostocontent}{
	\begin{center}
		{\ABNTEXchapterfont\large\imprimirautor}
		\vspace*{\fill}
		\begin{center}
			\ABNTEXchapterfont\bfseries\Large\imprimirtitulo
		\end{center}
		\vspace*{\fill}
		\abntex@ifnotempty{\imprimirpreambulo}{%
			\hspace{.45\textwidth}
			\begin{minipage}{.5\textwidth}
				\SingleSpacing
				\imprimirpreambulo
			\end{minipage}%
			\vspace*{\fill}
		}%
		{\ABNTEXchapterfont\large Professor: \imprimirprofessor\par}
		\vspace*{\fill}
		{\ABNTEXchapterfont\imprimirlocal}\par
		{\ABNTEXchapterfont\imprimirdata}
		\vspace*{1cm}
	\end{center}
}
\makeatother

% ---------------------------------------------------------------------
% Aparência do PDF
% ---------------------------------------------------------------------
\definecolor{blue}{RGB}{41,5,195}
\makeatletter
\hypersetup{
	pdftitle={\@title},
	pdfauthor={\@author},
	pdfsubject={\imprimirpreambulo},
	pdfcreator={LaTeX com abnTeX2},
	pdfkeywords={ASIC}{CDC}{handshake}{OpenROAD}{Yosys}{relatório técnico},
	colorlinks=true,
	linkcolor=blue,
	citecolor=blue,
	filecolor=magenta,
	urlcolor=blue,
	bookmarksdepth=4
}
\makeatother

% ---------------------------------------------------------------------
% Espaçamentos e legendas
% ---------------------------------------------------------------------
\setlength{\parindent}{1.3cm}
\setlength{\parskip}{0.2cm}
\addto\captionsbrazil{%
	\renewcommand{\figurename}{Figura}%
	\renewcommand{\tablename}{Tabela}%
	\renewcommand{\lstlistingname}{Listagem}%
	\renewcommand{\lstlistlistingname}{Lista de listagens}%
}

% ---------------------------------------------------------------------
% Listagens SystemVerilog / Tcl
% ---------------------------------------------------------------------
\lstdefinelanguage{SystemVerilog}{
	morekeywords={module,endmodule,input,output,logic,wire,reg,always_ff,
		always_comb,assign,begin,end,if,else,case,endcase,default,typedef,enum,
		localparam,parameter,posedge,negedge,or,and,not,initial,forever,int,
		string,task,endtask,automatic,fork,join,repeat,wait,for,do,while,bit},
	sensitive=true,
	alsoletter={\$},
	morecomment=[l]{//},
	morecomment=[s]{/*}{*/},
	morestring=[b]",
}
\lstdefinestyle{codigo}{
	basicstyle=\ttfamily\scriptsize,
	keywordstyle=\color{blue!70!black}\bfseries,
	commentstyle=\color{green!45!black}\itshape,
	stringstyle=\color{red!65!black},
	numbers=left, numberstyle=\tiny\color{gray}, numbersep=6pt,
	backgroundcolor=\color{gray!5},
	frame=leftline, framerule=1.2pt, rulecolor=\color{gray!50},
	breaklines=true, columns=fullflexible, keepspaces=true,
	showstringspaces=false, tabsize=4, xleftmargin=14pt,
	inputencoding=utf8, extendedchars=true,
	literate={á}{{\'a}}1 {é}{{\'e}}1 {í}{{\'i}}1 {ó}{{\'o}}1 {ú}{{\'u}}1
		{â}{{\^a}}1 {ê}{{\^e}}1 {ô}{{\^o}}1 {ã}{{\~a}}1 {õ}{{\~o}}1
		{à}{{\`a}}1 {ç}{{\c c}}1 {Ç}{{\c C}}1 {É}{{\'E}}1 {Á}{{\'A}}1
		{→}{{$\rightarrow$}}1 {×}{{$\times$}}1
}
\lstset{style=codigo}

% ---------------------------------------------------------------------
% Atalhos
% ---------------------------------------------------------------------
% Nomes de sinais em fonte monoespaçada, com quebra permitida após "_" e "."
\DeclareRobustCommand{\sinal}[1]{\ifmmode\text{\ttfamily #1}\else
	{\ttfamily\begingroup\def\_{\textunderscore\allowbreak}#1\endgroup}\fi}
\setlength{\emergencystretch}{3em}

% Numeração e sumário até subseção (parágrafos não entram no sumário)
\setsecnumdepth{subsection}
\settocdepth{subsection}
\newcolumntype{L}{>{\raggedright\arraybackslash}X}
\newcolumntype{C}{>{\centering\arraybackslash}X}

\makeindex
