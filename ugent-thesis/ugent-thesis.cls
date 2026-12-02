% =====================================================================
% ugent-thesis.cls — UGent dissertation class (modular, owns geometry/graphicx/pdfpages/hyperref)
% =====================================================================

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ugent-thesis}[2025/12/13 v0.1 UGent dissertation class]

% Forward unknown options to base 'book' class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}

% ---- Toggles (defaults) ----
\newif\ifugent@cover        \ugent@covertrue
\newif\ifugent@coverGuideLines  \ugent@coverGuideLinestrue
\newif\ifugent@coverPrinterMargins  \ugent@coverPrinterMarginstrue
\newif\ifugent@titlepages   \ugent@titlepagestrue
\newif\ifugent@outerpages   \ugent@outerpagestrue

\DeclareOption{cover}{\ugent@covertrue}
\DeclareOption{nocover}{\ugent@coverfalse}
\DeclareOption{coverGuideLines}{\ugent@coverGuideLinestrue}
\DeclareOption{nocoverGuideLines}{\ugent@coverGuideLinesfalse}
\DeclareOption{coverPrinterMargins}{\ugent@coverPrinterMarginstrue}
\DeclareOption{nocoverPrinterMargins}{\ugent@coverPrinterMarginsfalse}
\DeclareOption{titlepages}{\ugent@titlepagestrue}
\DeclareOption{notitlepages}{\ugent@titlepagesfalse}
\DeclareOption{outerpages}{\ugent@outerpagestrue}
\DeclareOption{noouterpages}{\ugent@outerpagesfalse}

% Finish options, then load base class
\ProcessOptions\relax
\LoadClass[twoside]{book}

% ---- Packages owned by the class (load AFTER options) ----
\RequirePackage{etoolbox}
\RequirePackage{graphicx}
\RequirePackage{pdfpages}
\RequirePackage[hidelinks]{hyperref}
\RequirePackage[paperwidth=16cm,paperheight=24cm,twoside]{geometry} % Users can \PassOptionsToPackage{...}{geometry} in main if needed

% ---- Modular files ----
\RequirePackage{ugent-thesis-brand}        % defaults, branding hooks
\RequirePackage{ugent-thesis-frontmatter}  % front pages logic

% ---- Public setters (user-facing API) ----
\newcommand{\dutchtitle}[1]{\gdef\@dutchtitle{#1}}
\newcommand{\degree}[1]{\gdef\@degree{#1}}
\newcommand{\pubMonth}[1]{\gdef\@pubMonth{#1}}
\newcommand{\pubYear}[1]{\gdef\@pubYear{#1}}
\newcommand{\university}[1]{\gdef\@university{#1}}
\newcommand{\faculty}[1]{\gdef\@faculty{#1}}
\newcommand{\department}[1]{\gdef\@department{#1}}
\newcommand{\supervisorLabel}[1]{\gdef\@supervisorLabel{#1}}
\newcommand{\supervisors}[1]{\gdef\@supervisors{#1}}

\newcommand{\committeechair}[1]{\gdef\@committeechair{#1}}
\newcommand{\committeemembers}[1]{\gdef\@committeemembers{#1}}
\newcommand{\committeesupervisors}[1]{\gdef\@committeesupervisors{#1}}

\newcommand{\setisbn}[1]{\gdef\@isbn{#1}}
\newcommand{\setnur}[1]{\gdef\@nur{#1}}
\newcommand{\setlegaldepot}[1]{\gdef\@legaldepot{#1}}

\newcommand{\coverpdf}[1]{\gdef\@coverpdf{#1}}
\newcommand{\titlepagespdf}[1]{\gdef\@titlepagespdf{#1}}

\newcommand{\setFacultyLogo}[1]{\gdef\@facultylogo{#1}}
\newcommand{\setUGentLogo}[1]{\gdef\@ugentlogo{#1}}
\newcommand{\setUGentFont}[1]{\renewcommand{\ugentfont}{#1}}

\newcommand{\coverBackText}[1]{\gdef\@coverBackText{#1}}
\newcommand{\coverAbstractImage}[1]{\gdef\@coverAbstractImage{#1}}

% ---- \maketitle orchestration ----
\renewcommand{\maketitle}{%
  \ifugent@outerpages
    \UGentMakeOuterPages
  \fi
}

\newcommand{\makecover}{%
  \ifugent@outerpages
    \UGentMakeCover
  \fi
}

\newcommand{\maketitlepages}{%
  \ifugent@outerpages
    \UGentMakeTitlePages
  \fi
}
