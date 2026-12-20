%
% Copyright (C) 2015-2026 by USTC TeX Users Group <https://github.com/ustctug>
%
% This file may be distributed and/or modified under the
% conditions of the LaTeX Project Public License, either version 1.3c
% of this license or (at your option) any later version.
% The latest version of this license is in
%    https://www.latex-project.org/lppl.txt
% and version 1.3c or later is part of all distributions of LaTeX
% version 2008 or later.
%
% Template maintainer: Zeping Lee <zepinglee@gmail.com>
% Repository: <https://github.com/ustctug/ustcthesis>
%

\NeedsTeXFormat{LaTeX2e}[2020-10-01]

% 检查 LaTeX2e kernel 版本
\providecommand\IfFormatAtLeastTF{\@ifl@t@r\fmtversion}
\IfFormatAtLeastTF{2020-10-01}{}
  {\ClassError{ustcthesis}{TeX Live 2021 or later version is required.}{}}

\newcommand\ustcthesisversion{5.1.1}
\ProvidesExplClass{ustcthesis}{2026-11-16}{\ustcthesisversion}{USTC thesis template}

\prop_gput:Nnn \g_msg_module_type_prop { ustcthesis } { Class }

\cs_new:Npn \__ustc_deprecated:nnn #1#2#3
  { \msg_warning:nneee { ustcthesis } { deprecated } {#1} {#2} {#3} }

\msg_new:nnn { ustcthesis } { deprecated }
  {
    The~ #1~ is~ deprecated~ since~ #2.
    \tl_if_empty:nF {#3}
      { \\ Use~ #3~ instead. }
  }

% 检查编译引擎，要求使用 XeLaTeX 或 LuaLaTeX。
\msg_new:nnn { ustcthesis } { unsupported-engine }
  {
    The~ ustcthesis~ class~ requires~ either~ XeTeX~ or~ LuaTeX.\\
    The~ " \c_sys_engine_str "~ engine~ is~ not~ supported.
  }

\sys_if_engine_xetex:F
  {
    \sys_if_engine_luatex:F
      { \msg_fatal:nn { ustcthesis } { unsupported-engine } }
  }

% 兼容 LaTeX3 2024-06-01 之前的版本。
\cs_if_exist:NF \IfPackageLoadedTF
  { \cs_new_eq:NN \IfPackageLoadedTF \@ifpackageloaded }
\cs_if_exist:NF \IfPackageLoadedWithOptionsTF
  { \cs_new_eq:NN \IfPackageLoadedWithOptionsTF \@ifpackagewith }

\IfFormatAtLeastTF { 2021-11-15 }
  {
    \cs_new:Npn \__ustc_at_begin_package:nn #1#2
      { \hook_gput_code:nnn { package / #1 / before } { . } {#2} }
    \cs_new:Npn \__ustc_at_end_package:nn #1#2
      { \hook_gput_code:nnn { package / #1 / after } { . } {#2} }
  }
  {
    \cs_new:Npn \__ustc_at_begin_package:nn #1#2
      { \hook_gput_code:nnn { package / before / #1 } { . } {#2} }
    \cs_new:Npn \__ustc_at_end_package:nn #1#2
      { \hook_gput_code:nnn { package / after / #1 } { . } {#2} }
  }


% ## 处理选项

% 提供一个 `\ustcsetup` 命令支持 *key-value* 的方式来设置。
% `\l__ustc_setup_hook_tl` 用于延迟 math-font 的设置。
\tl_new:N \l__ustc_setup_hook_tl
\NewDocumentCommand \ustcsetup { m }
  {
    \tl_clear:N \l__ustc_setup_hook_tl
    \keys_set:nn { ustc } {#1}
    \l__ustc_setup_hook_tl
  }


\str_new:N \l__ustc_degree_str
\bool_new:N \l__ustc_degree_graduate_bool
\tl_new:N \l__ustc_degree_hook_tl
\str_new:N \l__ustc_degree_type_str
\str_new:N \l__ustc_language_str
\str_new:N \l__ustc_main_language_str
\tl_new:N \l__ustc_language_hook_tl
\tl_new:N \l__ustc_main_language_hook_tl
\bool_new:N \l__ustc_language_chinese_bool
\bool_new:N \l__ustc_main_language_chinese_bool
\bool_new:N \l__ustc_review_bool
\bool_new:N \l__ustc_reviewer_bool
\str_new:N \l__ustc_fontset_str
\str_new:N \l__ustc_font_str
\tl_new:N \l__ustc_font_hook_tl
\str_new:N \l__ustc_cjk_font_str
\tl_new:N \l__ustc_cjk_font_hook_tl
\str_new:N \l__ustc_math_font_str
\tl_new:N \l__ustc_math_font_hook_tl
\bool_new:N \l__ustc_math_font_set_bool

\str_new:N \l__ustc_math_style_str
\tl_new:N \l__ustc_math_style_hook_tl
\bool_new:N \l__ustc_slanted_greek_bool
\bool_new:N \l__ustc_leq_slanted_bool
\bool_new:N \l__ustc_integral_upright_bool
\bool_new:N \l__ustc_integral_limits_bool
\bool_new:N \l__ustc_partial_upright_bool
\str_new:N \l__ustc_math_ellipsis_str
\bool_new:N \l__ustc_real_part_roman_bool

\str_new:N \l__ustc_cite_style_str
\tl_new:N \l__ustc_cite_style_hook_tl
\bool_new:N \l__ustc_output_electronic_bool
\bool_new:N \l__ustc_section_style_chinese_bool
\bool_new:N \l__ustc_badge_color_black_bool
\bool_new:N \l__ustc_eqn_paren_style_full_bool

\keys_define:nn { ustc }
  {
    degree .choices:nn =
      { doctor , master , bachelor }
      {
        \str_set:Nn \l__ustc_degree_str {#1}
        \str_if_eq:VnTF \l__ustc_degree_str { bachelor }
          { \bool_set_false:N \l__ustc_degree_graduate_bool }
          { \bool_set_true:N \l__ustc_degree_graduate_bool }
        \l__ustc_degree_hook_tl
      } ,
    fontset .choices:nn =
      { auto , windows , mac , ubuntu , yinshui , fandol , none }
      { \str_set:Nn \l__ustc_fontset_str {#1} } ,
    output .choice: ,
    output / print .code:n =
      { \bool_set_false:N \l__ustc_output_electronic_bool } ,
    output / electronic .code:n =
      { \bool_set_true:N \l__ustc_output_electronic_bool } ,
    degree-type .choices:nn =
      { academic , professional , engineering }
      { \str_set:Nn \l__ustc_degree_type_str {#1} } ,
    language .choices:nn =
      { chinese , english }
      {
        \str_set:Nn \l__ustc_language_str {#1}
        \str_if_eq:VnTF \l__ustc_language_str { chinese }
          { \bool_set_true:N \l__ustc_language_chinese_bool }
          { \bool_set_false:N \l__ustc_language_chinese_bool }
        \l__ustc_language_hook_tl
      } ,
    review .bool_set:N = \l__ustc_review_bool ,
    reviewer .bool_set:N = \l__ustc_reviewer_bool ,
    font .choices:nn =
      {
        auto , times , termes , stix , xits , libertinus , newcm , lm , newtx ,
        cm , none
      }
      {
        \str_set:Nn \l__ustc_font_str {#1}
        \l__ustc_font_hook_tl
      } ,
    cjk-font .choices:nn =
      { auto , windows , mac , noto , yinshui , fandol , none }
      {
        \str_set:Nn \l__ustc_cjk_font_str {#1}
        \l__ustc_cjk_font_hook_tl
      } ,
    math-font .choices:nn =
      { auto , stix , xits , libertinus , newcm , cm , lm , newtx , none }
      {
        \str_set:Nn \l__ustc_math_font_str {#1}
        \l__ustc_math_font_hook_tl
      } ,
    math-style .choices:nn =
      { TeX, ISO , GB }
      {
        \str_set:Nn \l__ustc_math_style_str {#1}
        \l__ustc_math_style_hook_tl
      } ,
    uppercase-greek .choice: ,
    uppercase-greek / italic .code:n =
      { \bool_set_true:N \l__ustc_slanted_greek_bool } ,
    uppercase-greek / upright .code:n =
      { \bool_set_false:N \l__ustc_slanted_greek_bool } ,
    less-than-or-equal .choice: ,
    less-than-or-equal / slanted .code:n =
      { \bool_set_true:N \l__ustc_leq_slanted_bool } ,
    less-than-or-equal / horizontal .code:n =
      { \bool_set_false:N \l__ustc_leq_slanted_bool } ,
    integral .choice: ,
    integral / upright .code:n =
      { \bool_set_true:N \l__ustc_integral_upright_bool } ,
    integral / slanted .code:n =
      { \bool_set_false:N \l__ustc_integral_upright_bool } ,
    integral-limits .bool_set:N = \l__ustc_integral_limits_bool ,
    partial .choice: ,
    partial / upright .code:n =
      { \bool_set_true:N \l__ustc_partial_upright_bool } ,
    partial / italic .code:n =
      { \bool_set_false:N \l__ustc_partial_upright_bool } ,
    math-ellipsis .choices:nn =
      { centered , lower , AMS }
      { \str_set:Nn \l__ustc_math_ellipsis_str {#1} } ,
    real-part .choice: ,
    real-part / roman .code:n =
      { \bool_set_true:N \l__ustc_real_part_roman_bool } ,
    real-part / fraktur .code:n =
      { \bool_set_false:N \l__ustc_real_part_roman_bool } ,
    cite-style .choices:nn =
      { super , inline , authoryear }
      {
        \str_set:Nn \l__ustc_cite_style_str {#1}
        \l__ustc_cite_style_hook_tl
      } ,
    section-style .choice: ,
    section-style / chinese .code:n =
      {
        \bool_set_true:N \l__ustc_section_style_chinese_bool
        \cs_if_exist:NT \__ustc_set_section_style:
          { \__ustc_set_section_style: }
      } ,
    section-style / arabic .code:n =
      {
        \bool_set_false:N \l__ustc_section_style_chinese_bool
        \cs_if_exist:NT \__ustc_set_section_style:
          { \__ustc_set_section_style: }
      } ,
    badge-color .choice: ,
    badge-color / blue .code:n =
      { \bool_set_false:N \l__ustc_badge_color_black_bool } ,
    badge-color / black .code:n =
      { \bool_set_true:N \l__ustc_badge_color_black_bool } ,
    eqn-paren-style .choice: ,
    eqn-paren-style / full .code:n =
      { \bool_set_true:N \l__ustc_eqn_paren_style_full_bool } ,
    eqn-paren-style / half .code:n =
      { \bool_set_false:N \l__ustc_eqn_paren_style_full_bool } ,
    unknown .code:n = { \PassOptionsToClass { \CurrentOption } { ctexbook } } ,
  }

\keys_set:nn { ustc }
  {
    degree      = doctor ,
    fontset     = auto ,
    output      = print ,
    degree-type = academic ,
    language    = chinese ,
    review      = false ,
    reviewer    = false ,
    font        = auto ,
    cjk-font    = auto ,
    math-font   = auto ,
    % `math-style = TeX` 展开为下列各项子选项；用户可以在文档类选项中单独覆盖。
    math-style  = TeX ,
    uppercase-greek    = upright ,
    less-than-or-equal = horizontal ,
    integral           = slanted ,
    integral-limits    = false ,
    partial            = italic ,
    math-ellipsis      = AMS ,
    real-part          = fraktur ,
    % TODO: make arabic default
    section-style = chinese ,
    badge-color = blue ,
    eqn-paren-style = full ,
  }


% 兼容旧版本的文档类选项。
% Deprecated since 2020-07-01.
\cs_new:Npn \__ustc_define_deprecated_option:nnn #1#2#3
  {
    \keys_define:nn { ustc }
      {
        #1 .value_forbidden:n = true ,
        #1 .code:n =
          {
            \__ustc_deprecated:nnn { "#1"~ option } { 2020-07-01 } { #2 = #3 }
            \keys_set:nn { ustc } { #2 = #3 }
          } ,
      }
  }
\__ustc_define_deprecated_option:nnn { doctor } { degree } { doctor }
\__ustc_define_deprecated_option:nnn { master } { degree } { master }
\__ustc_define_deprecated_option:nnn { bachelor } { degree } { bachelor }
\__ustc_define_deprecated_option:nnn { chinese } { language } { chinese }
\__ustc_define_deprecated_option:nnn { english } { language } { english }
\__ustc_define_deprecated_option:nnn { academic } { degree-type } { academic }
\__ustc_define_deprecated_option:nnn { professional } { degree-type }
  { professional }
\__ustc_define_deprecated_option:nnn { engineering } { degree-type }
  { engineering }
\__ustc_define_deprecated_option:nnn { print } { output } { print }
\__ustc_define_deprecated_option:nnn { pdf } { output } { electronic }
\__ustc_define_deprecated_option:nnn { arabic } { section-style } { arabic }
\__ustc_define_deprecated_option:nnn { colorlogo } { badge-color } { blue }
\__ustc_define_deprecated_option:nnn { bwlogo } { badge-color } { black }

% 封面、题名页和声明页单面打印，正文部分应从另页右页开始，
% 每一章应另起页，故使用 `openany`。
\PassOptionsToClass { openany } { ctexbook }

% 处理选项。
% \IfFormatAtLeastTF { 2022-06-01 }
\cs_if_exist:NTF \ProcessKeyOptions
  { \ProcessKeyOptions [ ustc ] }
  {
    \RequirePackage { l3keys2e }
    \ProcessKeysOptions { ustc }
  }

\bool_if:NTF \l__ustc_output_electronic_bool
  { \PassOptionsToClass { oneside } { ctexbook } }
  { \PassOptionsToClass { twoside } { ctexbook } }

\PassOptionsToPackage { no-math } { fontspec }

\clist_map_inline:nn { degree , fontset , output }
  {
    \keys_define:nn { ustc }
      { #1 .code:n = { \msg_error:nnn { ustcthesis } { load-only } {#1} } }
  }

\msg_new:nnn { ustcthesis } { load-only }
  { The~ "#1"~ option~ can~ only~ be~ used~ when~ loading~ the~ class. }

\keys_define:nn { ustc }
  { unknown .undefine: }


% ## 加载文档类和宏包

% 载入 `ctexbook` 文档类，注意要求为 2.4.9 或更高的版本。
\LoadClass
  [ UTF8 , a4paper , scheme = plain , zihao = - 4 , fontset = none ]
  { ctexbook }

% 建议在模板开始处载入全部宏包，不要轻易改变加载顺序。
% `hyperref` 在导言区的最后由用户手动载入。
\RequirePackage { amsmath }
\RequirePackage { caption }
\RequirePackage { color }
\RequirePackage { enumitem }
\RequirePackage { fancyhdr }
\RequirePackage { fontspec }
\RequirePackage [ perpage ] { footmisc }
\RequirePackage { geometry }
\RequirePackage { graphicx }
\RequirePackage { multirow }
\RequirePackage { notoccite }
\RequirePackage { pdfpages }
\RequirePackage { titletoc }
\RequirePackage { url }

% 如果用户在导言区未调用 `biblatex`，则自动调用 `natbib`。
\hook_gput_code:nnn { begindocument / before } { . }
  {
    \IfPackageLoadedTF { biblatex }
      { }
      { \RequirePackage { natbib } }
  }


% ## 处理语言

% 定义 `\l__ustc_language_str`，当在导言区修改 `language` 时，
% 保存为论文的主要语言；
% `\__ustc_reset_main_language:` 则用于正文中恢复为主要语言。
\str_set_eq:NN \l__ustc_main_language_str \l__ustc_language_str
\bool_set_eq:NN \l__ustc_main_language_chinese_bool
  \l__ustc_language_chinese_bool

\prg_new_conditional:Nnn \__ustc_if_preamble: { T }
  {
    \if_meaning:w \@begindocumenthook \@undefined
      \prg_return_false:
    \else
      \prg_return_true:
    \fi
  }

\tl_put_right:Nn \l__ustc_language_hook_tl
  {
    \__ustc_if_preamble:T
      {
        \str_set_eq:NN \l__ustc_main_language_str \l__ustc_language_str
        \bool_set_eq:NN \l__ustc_main_language_chinese_bool
          \l__ustc_language_chinese_bool
        \l__ustc_main_language_hook_tl
      }
  }

\cs_new:Npn \__ustc_reset_main_language:
  { \exp_args:Ne \ustcsetup { language = \l__ustc_main_language_str } }

% 带圈数字和星号使用中文字体。
\sys_if_engine_xetex:TF
  { \xeCJKDeclareCharClass { CJK } { "2460 -> "2473 , "2605 } }
  {
    \sys_if_engine_luatex:T
      {
        % ctex 将带圈数字 U+2460–U+2473 归入字符范围 3（ALchar），这里改回范围 6（JAchar）
        \ltjdefcharrange { 6 } { "2460 - "2473 , "2605 }
      }
  }

% 由于 Unicode 的一些标点符号是中西文混用的：
% U+00B7、U+2013、U+2014、U+2018、U+2019、
% U+201C、U+201D、U+2025、U+2026、U+2E3A，
% 所以要根据语言设置正确的字体。
% https://github.com/CTeX-org/ctex-kit/issues/389
\cs_new:Npn \__ustc_set_punctuations:
  {
    \bool_if:NTF \l__ustc_language_chinese_bool
      {
        \sys_if_engine_xetex:TF
          {
            \xeCJKDeclareCharClass { FullLeft } { "2018 , "201C }
            \xeCJKDeclareCharClass { FullRight }
              { "00B7, "2019, "201D, "2013, "2014, "2025, "2026, "2E3A }
          }
          {
            \sys_if_engine_luatex:T
              { \ltjsetparameter { jacharrange = { + 9 } } }
          }
      }
      {
        \sys_if_engine_xetex:TF
          {
            \xeCJKDeclareCharClass { HalfLeft } { "2018 , "201C }
            \xeCJKDeclareCharClass { HalfRight }
              { "00B7, "2019, "201D, "2013, "2014, "2025, "2026, "2E3A }
          }
          {
            \sys_if_engine_luatex:T
              { \ltjsetparameter { jacharrange = { - 9 } } }
          }
      }
  }

\__ustc_set_punctuations:
\tl_put_right:Nn \l__ustc_language_hook_tl { \__ustc_set_punctuations: }


% 根据语言设置各章节的名称，只有在导言区设置 `language` 时会修改，
% 而在正文局部切换语言时则不变。

\tl_new:N \l__ustc_list_figure_table_name_tl
\tl_new:N \l__ustc_list_algorithm_name_tl
\tl_new:N \l__ustc_notation_name_tl
\tl_new:N \l__ustc_algorithm_name_tl
\tl_new:N \l__ustc_acknowledgments_name_tl
\tl_new:N \l__ustc_achievements_name_tl
% 参考文献标题：`biblatex` 会在 `\begin{document}` 时用自身的语言串覆盖
% `\bibname`，因此 biblatex 的标题不能用 `\bibname`，要用模板自己维护的名字。
\tl_new:N \l__ustc_bib_name_tl

\cs_new:Npn \__ustc_set_chapter_names:
  {
    \bool_if:NTF \l__ustc_main_language_chinese_bool
      {
        \bool_if:NTF \l__ustc_degree_graduate_bool
          {
            \cs_set:Npn \contentsname { 目录 }
            \tl_set:Nn \bibname { 参考文献 }
            \tl_set:Nn \l__ustc_bib_name_tl { 参考文献 }
            \tl_set:Nn \l__ustc_acknowledgments_name_tl { 致谢 }
          }
          {
            \cs_set:Npn \contentsname { 目 \quad 录 }
            \tl_set:Nn \bibname { 参 \enspace 考 \enspace 文 \enspace 献 }
            \tl_set:Nn \l__ustc_bib_name_tl
              { 参 \enspace 考 \enspace 文 \enspace 献 }
            \tl_set:Nn \l__ustc_acknowledgments_name_tl { 致 \quad 谢 }
          }
        \ctexset { chapter / name = { 第 , 章 } }
        \cs_set:Npn \listfigurename { 插图清单 }
        \cs_set:Npn \listtablename { 附表清单 }
        \tl_set:Nn \l__ustc_list_figure_table_name_tl { 插图和附表清单 }
        \tl_set:Nn \l__ustc_list_algorithm_name_tl { 算法清单 }
        \tl_set:Nn \l__ustc_notation_name_tl { 符号和缩略语说明 }
        \cs_set:Npn \appendixname { 附录 }
        \tl_set:Nn \l__ustc_achievements_name_tl
          { 在读期间取得的科研成果 }
      }
      {
        \ctexset { chapter / name = \chaptername \space }
        \cs_set:Npn \contentsname { Contents }
        \cs_set:Npn \listfigurename { List~ of~ Figures }
        \cs_set:Npn \listtablename { List~ of~ Tables }
        \tl_set:Nn \l__ustc_list_figure_table_name_tl
          { List~ of~ Figures~ and~ Tables }
        \tl_set:Nn \l__ustc_list_algorithm_name_tl { List~ of~ Algorithms }
        \tl_set:Nn \l__ustc_notation_name_tl
          { List~ of~ Symbols~ and~ Acronyms }
        \cs_set:Npn \bibname { Bibliography }
        \tl_set:Nn \l__ustc_bib_name_tl { Bibliography }
        \cs_set:Npn \appendixname { Appendix }
        \tl_set:Nn \l__ustc_acknowledgments_name_tl { Acknowledgments }
        \tl_set:Nn \l__ustc_achievements_name_tl { Research~ Achievements }
      }
  }

\__ustc_set_chapter_names:
\tl_put_right:Nn \l__ustc_main_language_hook_tl { \__ustc_set_chapter_names: }

% 这部分名称在正文中局部地修改语言时会发生变化。
\cs_new:Npn \__ustc_set_names:
  {
    \bool_if:NTF \l__ustc_language_chinese_bool
      {
        \tl_set:Nn \figurename { 图 }
        \tl_set:Nn \tablename { 表 }
        \tl_set:Nn \l__ustc_algorithm_name_tl { 算法 }
      }
      {
        \tl_set:Nn \figurename { Figure }
        \tl_set:Nn \tablename { Table }
        \tl_set:Nn \l__ustc_algorithm_name_tl { Algorithm }
      }
  }

\__ustc_set_names:
\tl_put_right:Nn \l__ustc_language_hook_tl { \__ustc_set_names: }


% ## 字体

% 字号

% 正文字号12 bp，研究生行距20 bp，本科生行距 20 bp；
% 表达式的行距根据需要采用，段前6磅、段后6磅。
% 注意重定义 `\normalsize` 应在 `unicode-math` 的 `\setmathfont` 前。
\cs_set:Npn \normalsize
  {
    \@setfontsize \normalsize { 12 bp } { 20 bp }
    \skip_set:Nn \abovedisplayskip { 6 bp plus 3 bp minus 3 bp }
    \skip_set:Nn \abovedisplayshortskip { 6 bp plus 3 bp minus 3 bp }
    \skip_set_eq:NN \belowdisplayshortskip \abovedisplayshortskip
    \skip_set_eq:NN \belowdisplayskip \abovedisplayskip
    \cs_set_eq:NN \@listi \@listI
    % 注意下文“列表”一节去掉了列表的间距，所以不再修改 `\@listi`。
  }
\normalsize
\cs_if_exist:NT \MakeRobust
  { \MakeRobust \normalsize }

% 设置行距的倍数为 1。
\linespread { 1 } \selectfont


% 检测系统
\bool_new:N \l__ustc_platform_mac_bool
\bool_set_false:N \l__ustc_platform_mac_bool
\sys_if_platform_unix:T
  {
    \file_if_exist:nT { /System/Library/Fonts/Menlo.ttc }
      { \bool_set_true:N \l__ustc_platform_mac_bool }
  }

\prg_new_conditional:Nnn \__ustc_if_platform_mac: { TF }
  {
    \bool_if:NTF \l__ustc_platform_mac_bool
      { \prg_return_true: }
      { \prg_return_false: }
  }

% 处理 `fontset`
\str_if_eq:VnT \l__ustc_fontset_str { auto }
  {
    \sys_if_platform_windows:TF
      { \str_set:Nn \l__ustc_fontset_str { windows } }
      {
        \fontspec_font_if_exist:nTF { SimSun }
          { \str_set:Nn \l__ustc_fontset_str { windows } }
          {
            \__ustc_if_platform_mac:TF
              { \str_set:Nn \l__ustc_fontset_str { mac } }
              {
                % TeX Live 2026 起不再发行 Fandol，改用饮水字体。
                \fontspec_font_if_exist:nTF { YinshuiSong-Regular.ttf }
                  { \str_set:Nn \l__ustc_fontset_str { yinshui } }
                  { \str_set:Nn \l__ustc_fontset_str { fandol } }
              }
          }
      }
  }

% 学校要求西文字体使用 Times New Roman 和 Arial，
% 但是在 Linux 下没有这两个字体，所以使用它们的克隆版 TeX Gyre Termes 和
% TeX Gyre Heros。
\str_if_eq:VnT \l__ustc_font_str { auto }
  {
    \str_case:VnF \l__ustc_fontset_str
      {
        { windows } { \ustcsetup { font = times } }
        { mac }     { \ustcsetup { font = times } }
      }
      { \ustcsetup { font = termes } }
  }

% Times New Roman + Arial + Courier New
\cs_new:Npn \__ustc_set_font_times:
  {
    \setmainfont { Times~ New~ Roman }
    \setsansfont { Arial }
    \setmonofont { Courier~ New } [ Scale = MatchLowercase ]
  }

% TeX Gyre Termes
\cs_new:Npn \__ustc_set_font_termes:
  {
    \setmainfont { texgyretermes }
      [
        Extension      = .otf ,
        UprightFont    = *-regular ,
        BoldFont       = *-bold ,
        ItalicFont     = *-italic ,
        BoldItalicFont = *-bolditalic ,
      ]
    \__ustc_set_texgyre_sans_mono:
  }

\cs_new:Npn \__ustc_set_texgyre_sans_mono:
  {
    \setsansfont { texgyreheros }
      [
        Extension      = .otf ,
        UprightFont    = *-regular ,
        BoldFont       = *-bold ,
        ItalicFont     = *-italic ,
        BoldItalicFont = *-bolditalic ,
      ]
    \setmonofont { texgyrecursor }
      [
        Extension      = .otf ,
        UprightFont    = *-regular ,
        BoldFont       = *-bold ,
        ItalicFont     = *-italic ,
        BoldItalicFont = *-bolditalic ,
        Scale          = MatchLowercase ,
        Ligatures      = CommonOff ,
      ]
  }

% STIX Two 字体。
\cs_new:Npn \__ustc_set_font_stix:
  {
    \setmainfont { STIXTwoText }
      [
        Extension      = .otf ,
        UprightFont    = *-Regular ,
        BoldFont       = *-Bold ,
        ItalicFont     = *-Italic ,
        BoldItalicFont = *-BoldItalic ,
      ]
    \__ustc_set_texgyre_sans_mono:
  }

% XITS 字体。
\cs_new:Npn \__ustc_set_font_xits:
  {
    \setmainfont { XITS }
      [
        Extension      = .otf ,
        UprightFont    = *-Regular ,
        BoldFont       = *-Bold ,
        ItalicFont     = *-Italic ,
        BoldItalicFont = *-BoldItalic ,
      ]
    \__ustc_set_texgyre_sans_mono:
  }

% Libertinus
\cs_new:Npn \__ustc_set_font_libertinus:
  {
    \setmainfont { LibertinusSerif }
      [
        Extension      = .otf ,
        UprightFont    = *-Regular ,
        BoldFont       = *-Bold ,
        ItalicFont     = *-Italic ,
        BoldItalicFont = *-BoldItalic ,
      ]
    \setsansfont { LibertinusSans }
      [
        Extension      = .otf ,
        UprightFont    = *-Regular ,
        BoldFont       = *-Bold ,
        ItalicFont     = *-Italic ,
      ]
    \setmonofont { lmmonolt10 }
      [
        Extension      = .otf ,
        UprightFont    = *-regular ,
        BoldFont       = *-bold ,
        ItalicFont     = *-oblique ,
        BoldItalicFont = *-boldoblique ,
      ]
  }

% New Computer Modern
\cs_new:Npn \__ustc_set_font_newcm:
  {
    \setmainfont { NewCM10 }
      [
        Extension      = .otf ,
        UprightFont    = *-Book ,
        BoldFont       = *-Bold ,
        ItalicFont     = *-BookItalic ,
        BoldItalicFont = *-BoldItalic ,
      ]
    \setsansfont{ NewCMSans10 }
      [
        Extension      = .otf ,
        UprightFont    = *-Book ,
        BoldFont       = *-Bold ,
        ItalicFont     = *-BookOblique ,
        BoldItalicFont = *-BoldOblique ,
      ]
    \setmonofont { NewCMMono10 }
      [
        Extension      = .otf ,
        UprightFont    = *-Book ,
        ItalicFont     = *-BookItalic ,
        BoldFont       = *-Bold ,
        BoldItalicFont = *-BoldOblique ,
      ]
  }

% Latin Modern
\cs_new:Npn \__ustc_set_font_lm:
  {
    \setmainfont { lmroman10 }
      [
        Extension      = .otf ,
        UprightFont    = *-regular ,
        BoldFont       = *-bold ,
        ItalicFont     = *-italic ,
        BoldItalicFont = *-bolditalic ,
      ]
    \setsansfont { lmsans10 }
      [
        Extension      = .otf ,
        UprightFont    = *-regular ,
        BoldFont       = *-bold ,
        ItalicFont     = *-oblique ,
        BoldItalicFont = *-boldoblique ,
      ]
    \setmonofont { lmmonolt10 }
      [
        Extension      = .otf ,
        UprightFont    = *-regular ,
        BoldFont       = *-bold ,
        ItalicFont     = *-oblique ,
        BoldItalicFont = *-boldoblique ,
      ]
  }

% Computer Modern
\cs_new:Npn \__ustc_set_font_cm: { }

% newtx 字体
\cs_new:Npn \__ustc_set_font_newtx:
  { \RequirePackage { newtxtext } }

% 设置西文字体
\cs_new:Npn \__ustc_set_font:
  { \use:c { __ustc_set_font_ \l__ustc_font_str : } }

\__ustc_set_font:
\tl_put_right:Nn \l__ustc_font_hook_tl { \__ustc_set_font: }


% 中文字体
\str_if_eq:VnT \l__ustc_cjk_font_str { auto }
  {
    \str_case:Vn \l__ustc_fontset_str
      {
        { windows } { \ustcsetup { cjk-font = windows } }
        { mac }     { \ustcsetup { cjk-font = mac } }
        { ubuntu }  { \ustcsetup { cjk-font = noto } }
        { yinshui } { \ustcsetup { cjk-font = yinshui } }
        { fandol }  { \ustcsetup { cjk-font = fandol } }
      }
  }

% Windows 的中易字体。
% 注意：`AutoFakeBold` 需要写成数值，不能写成 `true`。`true` 在 XeLaTeX 下
% 会被 xeCJK 解释为使用默认的伪粗程度，但在 LuaLaTeX 下会被原样传给
% luaotfload 的 `embolden` 字体特性，而后者只接受数值，从而导致编译失败。
\cs_new:Npn \__ustc_set_cjk_font_windows:
  {
    \setCJKmainfont { SimSun }
      [
        AutoFakeBold = 4 ,
        ItalicFont   = KaiTi ,
      ]
    \setCJKsansfont { SimHei } [ AutoFakeBold = 4 ]
    \setCJKmonofont { FangSong }
    \setCJKfamilyfont { zhsong } { SimSun } [ AutoFakeBold = 4 ]
    \setCJKfamilyfont { zhhei } { SimHei } [ AutoFakeBold = 4 ]
    \setCJKfamilyfont { zhkai } { KaiTi }
    \setCJKfamilyfont { zhfs } { FangSong }
  }

% macOS 的按需下载字体可能位于 luaotfload 的搜索路径之外，见 #516。
% 在各版本的字体资源包中查找指定文件（参见 CTeX 的 macnew 字库）。
\char_set_catcode_space:n { 32 }
\cs_new:Npn \__ustc_mac_asset_dir:n #1{%
  \lua_now:n{
    local lfs = require("lfs")
    local function entries(path)
      local ok, iter, state = pcall(lfs.dir, path)
      if ok then return iter, state end
      return function() end
    end
    local root = "/System/Library/AssetsV2"
    for _, base in ipairs({root, root .. "/PreinstalledAssetsV2/InstallWithOs"}) do
      for collection in entries(base) do
        if collection:match("^com_apple_MobileAsset_Font[0-9]*$") then
          local path = base .. "/" .. collection
          for asset in entries(path) do
            local dir = path .. "/" .. asset .. "/AssetData/"
            if asset:match("[.]asset$") and lfs.attributes(dir .. "#1", "mode") == "file" then
              tex.sprint(-2, dir)
              return
            end
          end
        end
      end
    end
  }%
}
\char_set_catcode_ignore:n { 32 }

\cs_new_protected:Npn \__ustc_get_mac_font_dir:nnN #1#2#3
  {
    \tl_clear:N #3
    \sys_if_engine_luatex:T
      {
        \clist_map_inline:nn {#1}
          {
            \fontspec_font_if_exist:nF {##1}
              {
                \tl_set:Nx #3 { \__ustc_mac_asset_dir:n {#2} }
                \clist_map_break:
              }
          }
      }
  }
\tl_new:N \l__ustc_mac_kaiti_dir_tl
\tl_new:N \l__ustc_mac_fangsong_dir_tl

% 正文字体的斜体与楷体字族使用相同的常规和粗体字形。
\cs_new_protected:Npn \__ustc_set_mac_kaiti:nn #1#2
  {
    \setCJKmainfont { Songti~ SC }
      [
        UprightFont = *~ Light ,
        BoldFont    = *~ Bold ,
        #1
      ]
    \setCJKfamilyfont { zhkai } { Kaiti~ SC } [#2]
  }

\cs_new_protected:Npn \__ustc_set_mac_fangsong:nn #1#2
  {
    \setCJKmonofont {#1} [#2]
    \setCJKfamilyfont { zhfs } {#1} [#2]
  }

% macOS 的华文字体。
\cs_new:Npn \__ustc_set_cjk_font_mac:
  {
    \defaultCJKfontfeatures { }
    \__ustc_get_mac_font_dir:nnN { Kaiti~ SC~ Regular , Kaiti~ SC~ Bold }
      { Kaiti.ttc } \l__ustc_mac_kaiti_dir_tl
    \tl_if_empty:NTF \l__ustc_mac_kaiti_dir_tl
      {
        \__ustc_set_mac_kaiti:nn
          { ItalicFont = Kaiti~ SC~ Regular , BoldItalicFont = Kaiti~ SC~ Bold }
          { UprightFont = *~ Regular , BoldFont = *~ Bold }
      }
      {
        % Kaiti.ttc 的索引 0 和 3 分别对应简体楷体的常规和粗体字重。
        \__ustc_set_mac_kaiti:nn
          {
            ItalicFont         = Kaiti.ttc ,
            ItalicFeatures     = { Path = \l__ustc_mac_kaiti_dir_tl , FontIndex = 0 } ,
            BoldItalicFont     = Kaiti.ttc ,
            BoldItalicFeatures = { Path = \l__ustc_mac_kaiti_dir_tl , FontIndex = 3 } ,
          }
          {
            Path         = \l__ustc_mac_kaiti_dir_tl ,
            FontIndex    = 0 ,
            UprightFont  = Kaiti.ttc ,
            BoldFont     = Kaiti.ttc ,
            BoldFeatures = { FontIndex = 3 } ,
          }
      }
    \setCJKsansfont { Heiti~ SC }
      [
        UprightFont    = *~ Light ,
        BoldFont       = *~ Medium ,
      ]
    \__ustc_get_mac_font_dir:nnN { STFangsong } { STFANGSO.ttf }
      \l__ustc_mac_fangsong_dir_tl
    \tl_if_empty:NTF \l__ustc_mac_fangsong_dir_tl
      { \__ustc_set_mac_fangsong:nn { STFangsong } { } }
      {
        \__ustc_set_mac_fangsong:nn { STFANGSO.ttf }
          { Path = \l__ustc_mac_fangsong_dir_tl }
      }
    \setCJKfamilyfont { zhsong } { Songti~ SC }
      [
        UprightFont    = *~ Light ,
        BoldFont       = *~ Bold ,
      ]
    \setCJKfamilyfont { zhhei } { Heiti~ SC }
      [
        UprightFont    = *~ Light ,
        BoldFont       = *~ Medium ,
      ]
  }

% 思源字体。
% 注意 Noto CJK 的 regular 字重名字不带“Regular”。
% TeX Live 2026 起不再发行 Fandol，楷体与仿宋优先使用饮水字体。
\cs_new:Npn \__ustc_set_cjk_font_noto:
  {
    \defaultCJKfontfeatures { }
    \fontspec_font_if_exist:nTF { YinshuiWenKai-Regular.ttf }
      {
        \setCJKmainfont { Noto~ Serif~ CJK~ SC }
          [
            UprightFont    = *~ Light ,
            BoldFont       = *~ Bold ,
            ItalicFont     = YinshuiWenKai-Regular ,
            ItalicFeatures = { Extension = .ttf } ,
            Script         = CJK ,
          ]
      }
      {
        \setCJKmainfont { Noto~ Serif~ CJK~ SC }
          [
            UprightFont    = *~ Light ,
            BoldFont       = *~ Bold ,
            ItalicFont     = FandolKai-Regular ,
            ItalicFeatures = { Extension = .otf } ,
            Script         = CJK ,
          ]
      }
    \setCJKsansfont { Noto~ Sans~ CJK~ SC }
      [
        BoldFont       = *~ Medium ,
        Script         = CJK ,
      ]
    \setCJKmonofont { Noto~ Sans~ Mono~ CJK~ SC } [ Script = CJK ]
    \setCJKfamilyfont { zhsong } { Noto~ Serif~ CJK~ SC }
      [
        UprightFont    = *~ Light ,
        BoldFont       = *~ Bold ,
        Script         = CJK ,
      ]
    \setCJKfamilyfont { zhhei } { Noto~ Sans~ CJK~ SC }
      [
        BoldFont       = *~ Medium ,
        Script         = CJK ,
      ]
    \fontspec_font_if_exist:nTF { YinshuiWenKai-Regular.ttf }
      {
        \setCJKfamilyfont { zhfs } { YinshuiZhuqueFang }
          [
            Extension      = .ttf ,
            UprightFont    = *-Regular ,
          ]
        \setCJKfamilyfont { zhkai } { YinshuiWenKai }
          [
            Extension      = .ttf ,
            UprightFont    = *-Regular ,
          ]
      }
      {
        \setCJKfamilyfont { zhfs } { FandolFang }
          [
            Extension      = .otf ,
            UprightFont    = *-Regular ,
          ]
        \setCJKfamilyfont { zhkai } { FandolKai }
          [
            Extension      = .otf ,
            UprightFont    = *-Regular ,
          ]
      }
  }

% 饮水字体。
\cs_new:Npn \__ustc_set_cjk_font_yinshui:
  {
    \defaultCJKfontfeatures { }
    \setCJKmainfont { YinshuiSong }
      [
        Extension      = .ttf ,
        UprightFont    = *-Regular ,
        BoldFont       = *-Bold ,
        ItalicFont     = YinshuiWenKai-Regular ,
        ItalicFeatures = { Extension = .ttf } ,
      ]
    \setCJKsansfont { YinshuiHei }
      [
        Extension      = .ttf ,
        UprightFont    = *-Regular ,
        BoldFont       = *-Bold ,
      ]
    \setCJKmonofont { YinshuiZhuqueFang }
      [
        Extension      = .ttf ,
        UprightFont    = *-Regular ,
      ]
    \setCJKfamilyfont { zhsong } { YinshuiSong }
      [
        Extension      = .ttf ,
        UprightFont    = *-Regular ,
        BoldFont       = *-Bold ,
      ]
    \setCJKfamilyfont { zhhei } { YinshuiHei }
      [
        Extension      = .ttf ,
        UprightFont    = *-Regular ,
        BoldFont       = *-Bold ,
      ]
    \setCJKfamilyfont { zhfs } { YinshuiZhuqueFang }
      [
        Extension      = .ttf ,
        UprightFont    = *-Regular ,
      ]
    \setCJKfamilyfont { zhkai } { YinshuiWenKai }
      [
        Extension      = .ttf ,
        UprightFont    = *-Regular ,
      ]
  }

% Fandol 字体。
\cs_new:Npn \__ustc_set_cjk_font_fandol:
  {
    \defaultCJKfontfeatures { }
    \setCJKmainfont { FandolSong }
      [
        Extension   = .otf ,
        UprightFont = *-Regular ,
        BoldFont    = *-Bold ,
        ItalicFont  = FandolKai-Regular ,
        ItalicFeatures = { Extension = .otf } ,
      ]
    \setCJKsansfont { FandolHei }
      [
        Extension   = .otf ,
        UprightFont = *-Regular ,
        BoldFont    = *-Bold ,
      ]
    \setCJKmonofont { FandolFang }
      [
        Extension   = .otf ,
        UprightFont = *-Regular ,
      ]
    \setCJKfamilyfont { zhsong } { FandolSong }
      [
        Extension   = .otf ,
        UprightFont = *-Regular ,
        BoldFont    = *-Bold ,
      ]
    \setCJKfamilyfont { zhhei } { FandolHei }
      [
        Extension   = .otf ,
        UprightFont = *-Regular ,
        BoldFont    = *-Bold ,
      ]
    \setCJKfamilyfont { zhfs } { FandolFang }
      [
        Extension   = .otf ,
        UprightFont = *-Regular ,
      ]
    \setCJKfamilyfont { zhkai } { FandolKai }
      [
        Extension   = .otf ,
        UprightFont = *-Regular ,
      ]
  }

\str_if_eq:VnF \l__ustc_cjk_font_str { none }
  {
    \providecommand \songti { \CJKfamily { zhsong } }
    \providecommand \heiti { \CJKfamily { zhhei } }
    \providecommand \fangsong { \CJKfamily { zhfs } }
    \providecommand \kaishu { \CJKfamily { zhkai } }
  }

\cs_new:Npn \__ustc_set_cjk_font:
  { \use:c { __ustc_set_cjk_font_ \l__ustc_cjk_font_str : } }

\__ustc_set_cjk_font:
\tl_put_right:Nn \l__ustc_cjk_font_hook_tl { \__ustc_set_cjk_font: }


% 数学字体

% 设置数学符号风格。
\cs_new:Npn \__ustc_set_math_style:
  {
    \str_case:Vn \l__ustc_math_style_str
      {
        { TeX }
          {
            \keys_set:nn { ustc }
              {
                uppercase-greek    = upright ,
                less-than-or-equal = horizontal ,
                integral           = slanted ,
                integral-limits    = false ,
                partial            = italic ,
                math-ellipsis      = AMS ,
                real-part          = fraktur ,
              }
          }
        { ISO }
          {
            \keys_set:nn { ustc }
              {
                uppercase-greek    = italic ,
                less-than-or-equal = horizontal ,
                integral           = upright ,
                integral-limits    = true ,
                partial            = upright ,
                math-ellipsis      = lower ,
                real-part          = roman ,
              }
          }
        { GB }
          {
            \keys_set:nn { ustc }
              {
                uppercase-greek    = italic ,
                less-than-or-equal = slanted ,
                integral           = upright ,
                integral-limits    = false ,
                partial            = upright ,
                math-ellipsis      = centered ,
                real-part          = roman ,
              }
          }
      }
  }

% `math-style = TeX` 的默认值已在选项默认值中逐项设置，这里只处理显式指定的
% 其他数学风格，以免覆盖用户在文档类选项中单独设置的子选项。
\str_if_eq:VnF \l__ustc_math_style_str { TeX }
  { \__ustc_set_math_style: }
\tl_gput_right:Nn \l__ustc_math_style_hook_tl { \__ustc_set_math_style: }

% 针对 `unicode-math` 逐项配置数学符号。

\cs_new:Npn \__ustc_set_unimath_leq:
  {
    \bool_if:NTF \l__ustc_leq_slanted_bool
      {
        \hook_gput_code:nnn { begindocument } { . }
          {
            \cs_set_protected_nopar:Npn \le { \leqslant }
            \cs_set_protected_nopar:Npn \ge { \geqslant }
          }
      }
      {
        \hook_gput_code:nnn { begindocument } { . }
          {
            \cs_set_protected_nopar:Npn \le { \leq }
            \cs_set_protected_nopar:Npn \ge { \geq }
          }
      }
  }

\tl_const:Nn \c__ustc_integral_symbols_tl
  {
    \int \iint \iiint \iiiint \oint \oiint \oiiint
    \intclockwise \varointclockwise \ointctrclockwise \sumint
    \intbar \intBar \fint \cirfnint \awint \rppolint
    \scpolint \npolint \pointint \sqint \intlarhk \intx
    \intcap \intcup \upint \lowint
  }

\cs_new:Npn \__ustc_set_unimath_integral_limits:
  {
    \bool_if:NTF \l__ustc_integral_limits_bool
      {
        \tl_map_inline:Nn \c__ustc_integral_symbols_tl
          { \removenolimits {##1} }
      }
      {
        \tl_map_inline:Nn \c__ustc_integral_symbols_tl
          { \addnolimits {##1} }
      }
  }

\cs_new:Npn \__ustc_set_unimath_ellipsis:
  {
    \str_if_eq:VnTF \l__ustc_math_ellipsis_str { centered }
      { \cs_set_protected:Npn \mathellipsis { \mathinner { \unicodecdots } } }
      {
        \cs_set_protected:Npn \mathellipsis { \mathinner { \unicodeellipsis } }
      }
  }

\cs_new:Npn \__ustc_set_unimath_real_part:
  {
    \bool_if:NTF \l__ustc_real_part_roman_bool
      {
        \hook_gput_code:nnn { begindocument } { . }
          {
            \cs_set_protected:Npn \Re { \operatorname { Re } }
            \cs_set_protected:Npn \Im { \operatorname { Im } }
          }
      }
      {
        \hook_gput_code:nnn { begindocument } { . }
          {
            \cs_set_eq:NN \Re \__ustc_save_real_part:
            \cs_set_eq:NN \Im \__ustc_save_imaginary_part:
          }
      }
  }

\cs_new:Npn \__ustc_set_unimath_style:
  {
    \bool_if:NTF \l__ustc_slanted_greek_bool
      { \unimathsetup { math-style = ISO } }
      { \unimathsetup { math-style = TeX } }
    \str_if_eq:VnTF \l__ustc_math_style_str { TeX }
      { \unimathsetup { bold-style = TeX } }
      { \unimathsetup { bold-style = ISO } }
    \__ustc_set_unimath_leq:
    \__ustc_set_unimath_integral_limits:
    \bool_if:NTF \l__ustc_partial_upright_bool
      { \unimathsetup { partial = upright } }
      { \unimathsetup { partial = italic } }
    \__ustc_set_unimath_ellipsis:
    \__ustc_set_unimath_real_part:
  }

\cs_new:Npn \__ustc_qed: { \rule { 1 ex } { 1 ex } }
\cs_new:Npn \__ustc_load_unimath:
  {
    \IfPackageLoadedTF { unicode-math }
      { }
      {
        \RequirePackage { unicode-math }
        \hook_gput_code:nnn { begindocument } { . }
          {
            \cs_set_eq:NN \__ustc_save_real_part: \Re
            \cs_set_eq:NN \__ustc_save_imaginary_part: \Im
          }
        % 兼容旧的粗体命令：`bm` 的 `\bm` 和 `amsmath` 的 `\boldsymbol`。
        \DeclareRobustCommand \bm [ 1 ] { { \symbfit {##1} } }
        \DeclareRobustCommand \boldsymbol [ 1 ] { { \symbfit {##1} } }
        % 兼容 `amsfonts` 和 `amssymb` 中的一些命令。
        \cs_new:Npn \square { \mdlgwhtsquare }
        \cs_new:Npn \blacksquare { \mdlgblksquare }
        \hook_gput_code:nnn { begindocument } { . }
          { \cs_set:Npn \checkmark { \ensuremath { ✓ } } }
        % 兼容 `amsthm` 的 `\qedsymbol`。
        \cs_set:Npn \__ustc_qed: { \ensuremath { \QED } }
      }
  }

% STIX Two Math
\cs_new:Npn \__ustc_set_math_font_stix:
  {
    \__ustc_load_unimath:
    \__ustc_set_unimath_style:
    \setmathfont { STIXTwoMath-Regular }
      [
        Extension    = .otf ,
        Scale        = MatchLowercase ,
        StylisticSet = \__ustc_xits_integral_stylistic_set: ,
      ]
    \setmathfont { STIXTwoMath-Regular }
      [
        Extension    = .otf ,
        Scale        = MatchLowercase ,
        StylisticSet = 1 ,
        range        = { scr , bfscr } ,
      ]
  }

% XITS Math
\cs_new:Npn \__ustc_xits_integral_stylistic_set:
  {
    \bool_if:NT \l__ustc_integral_upright_bool
      { 8 }
  }

\cs_new:Npn \__ustc_set_math_font_xits:
  {
    \__ustc_load_unimath:
    \__ustc_set_unimath_style:
    \setmathfont { XITSMath-Regular }
      [
        Extension    = .otf ,
        Scale        = MatchLowercase ,
        StylisticSet = \__ustc_xits_integral_stylistic_set: ,
      ]
    % 使用 STIX Two Math 的 `\mathcal` 字形
    \setmathfont { STIXTwoMath-Regular }
      [
        Extension    = .otf ,
        Scale        = MatchLowercase ,
        range        = { cal , bfcal } ,
      ]
  }

% Libertinus Math
\cs_new:Npn \__ustc_libertinus_integral_stylistic_set:
  {
    \bool_if:NF \l__ustc_integral_upright_bool
      { 8 }
  }

\cs_new:Npn \__ustc_set_math_font_libertinus:
  {
    \__ustc_load_unimath:
    \__ustc_set_unimath_style:
    \setmathfont { LibertinusMath-Regular }
      [
        Extension    = .otf ,
        StylisticSet = \__ustc_libertinus_integral_stylistic_set: ,
      ]
    \setmathfont { XITSMath-Regular }
      [
        Extension    = .otf ,
        range        = { \checkmark } ,
      ]
  }

% New Computer Modern Math
\cs_new:Npn \__ustc_newcm_integral_stylistic_set:
  {
    \bool_if:NT \l__ustc_integral_upright_bool
      { 2 }
  }

\cs_new:Npn \__ustc_set_math_font_newcm:
  {
    \__ustc_load_unimath:
    \__ustc_set_unimath_style:
    \setmathfont { NewCMMath-Book }
      [
        Extension    = .otf ,
        StylisticSet = \__ustc_newcm_integral_stylistic_set: ,
      ]
    \setmathfont { NewCMMath-Book }
      [
        Extension    = .otf ,
        StylisticSet = 1 ,
        range        = { scr , bfscr } ,
      ]
    \setmathrm { NewCM10 }
      [
        Extension      = .otf ,
        UprightFont    = *-Book ,
        BoldFont       = *-Bold ,
        ItalicFont     = *-BookItalic ,
        BoldItalicFont = *-BoldItalic ,
      ]
    \setmathsf { NewCMSans10 }
      [
        Extension         = .otf ,
        UprightFont       = *-Book ,
        BoldFont          = *-Bold ,
        ItalicFont        = *-BookOblique ,
        BoldItalicFont    = *-BoldOblique ,
      ]
    \setmathtt { NewCMMono10 }
      [
        Extension           = .otf ,
        UprightFont         = *-Book ,
        ItalicFont          = *-BookItalic ,
        BoldFont            = *-Bold ,
        BoldItalicFont      = *-BoldOblique ,
      ]
  }

% Latin Modern Math
\cs_new:Npn \__ustc_set_math_font_lm:
  {
    \__ustc_load_unimath:
    \__ustc_set_unimath_style:
    \setmathfont { latinmodern-math } [ Extension = .otf ]
    \setmathrm { lmroman10 }
      [
        Extension      = .otf ,
        UprightFont    = *-regular ,
        BoldFont       = *-bold ,
        ItalicFont     = *-italic ,
        BoldItalicFont = *-bolditalic ,
      ]
    \setmathsf { lmsans10 }
      [
        Extension      = .otf ,
        UprightFont    = *-regular ,
        BoldFont       = *-bold ,
        ItalicFont     = *-oblique ,
        BoldItalicFont = *-boldoblique ,
      ]
    \setmathtt { lmmonolt10 }
      [
        Extension      = .otf ,
        UprightFont    = *-regular ,
        BoldFont       = *-bold ,
        ItalicFont     = *-oblique ,
        BoldItalicFont = *-boldoblique ,
      ]
  }

% NewTX Math
% 注意 NewTX Math 是 Type 1 字体，如果正文西文使用了 OpenType 字体时需要小心处理。
\tl_new:N \l__ustc_save_encoding_default_tl
\tl_new:N \l__ustc_save_rm_default_tl
\tl_new:N \l__ustc_save_sf_default_tl
\tl_new:N \l__ustc_save_tt_default_tl
\cs_new:Npn \__ustc_set_math_font_newtx:
  {
    \__ustc_set_math_font_newtx_save_font:
    \bool_if:NT \l__ustc_slanted_greek_bool
      { \PassOptionsToPackage { slantedGreek } { newtxmath } }
    \bool_if:NT \l__ustc_integral_upright_bool
      { \PassOptionsToPackage { upint } { newtxmath } }
    \RequirePackage { newtxmath }
    \__ustc_set_math_font_newtx_symbols:
    \RequirePackage { bm }
    \__ustc_set_math_font_newtx_restore_font:
    \cs_set_protected:Npn \symup ##1 { { \mathrm {##1} } }
    \cs_set_protected:Npn \symbf ##1 { { \bm {##1} } }
    \cs_set_protected:Npn \symbfsf ##1 { { \bm {##1} } }
    \cs_set_eq:NN \increment \upDelta
    \cs_set:Npn \__ustc_qed: { \openbox }
  }

% 暂时切换为 NewTX 的 Type 1 字体
\cs_new:Npn \__ustc_set_math_font_newtx_save_font:
  {
    \str_if_eq:VnF \l__ustc_font_str { newtx }
      {
        \tl_set_eq:NN \l__ustc_save_encoding_default_tl \encodingdefault
        \tl_set_eq:NN \l__ustc_save_rm_default_tl \rmdefault
        \tl_set_eq:NN \l__ustc_save_sf_default_tl \sfdefault
        \tl_set_eq:NN \l__ustc_save_tt_default_tl \ttdefault
        \RequirePackage [ T1 ] { fontenc }
        \tl_set:Nn \rmdefault { ntxtlf }
        \tl_set:Nn \sfdefault { qhv }
        \tl_set:Nn \ttdefault { ntxtt }
      }
  }

% 根据数学样式选项调整 NewTX 的符号
\cs_new:Npn \__ustc_set_math_font_newtx_symbols:
  {
    \bool_if:NT \l__ustc_leq_slanted_bool
      {
        \cs_set_protected_nopar:Npn \le { \leqslant }
        \cs_set_protected_nopar:Npn \ge { \geqslant }
      }
    \bool_if:NT \l__ustc_integral_limits_bool
      { \cs_set_eq:NN \ilimits@ \displaylimits }
    % \cs_set_eq:NN \__ustc_save_partial: \partial
    \bool_if:NT \l__ustc_partial_upright_bool
      { \cs_set_eq:NN \partial \uppartial }
    \str_if_eq:VnTF \l__ustc_math_ellipsis_str { centered }
      {
        \DeclareRobustCommand \mathellipsis
          { \mathinner { \cdotp \cdotp \cdotp } }
      }
      {
        \DeclareRobustCommand \mathellipsis
          { \mathinner { \ldotp \ldotp \ldotp } }
      }
    \cs_if_exist:NF \__ustc_save_real_part:
      {
        \cs_new_eq:NN \__ustc_save_real_part: \Re
        \cs_new_eq:NN \__ustc_save_imaginary_part: \Im
      }
    \bool_if:NTF \l__ustc_real_part_roman_bool
      {
        \cs_set_protected:Npn \Re { \operatorname { Re } }
        \cs_set_protected:Npn \Im { \operatorname { Im } }
      }
      {
        \cs_set_eq:NN \Re \__ustc_save_real_part:
        \cs_set_eq:NN \Im \__ustc_save_imaginary_part:
      }
  }

% 恢复 NewTX 之前的字体
\cs_new:Npn \__ustc_set_math_font_newtx_restore_font:
  {
    \str_if_eq:VnF \l__ustc_font_str { newtx }
      {
        \tl_set_eq:NN \encodingdefault \l__ustc_save_encoding_default_tl
        \tl_set_eq:NN \rmdefault \l__ustc_save_rm_default_tl
        \tl_set_eq:NN \sfdefault \l__ustc_save_sf_default_tl
        \tl_set_eq:NN \ttdefault \l__ustc_save_tt_default_tl
      }
  }

% Computer Modern
% 使用 LaTeX 默认的 cm 字体
\cs_new:Npn \__ustc_set_math_font_cm:
  {
    \RequirePackage { amssymb }
    \bool_if:NT \l__ustc_leq_slanted_bool
      {
        \cs_set_protected_nopar:Npn \le { \leqslant }
        \cs_set_protected_nopar:Npn \ge { \geqslant }
      }
    \bool_if:NT \l__ustc_integral_limits_bool
      { \cs_set_eq:NN \ilimits@ \displaylimits }
    \str_if_eq:VnTF \l__ustc_math_ellipsis_str { centered }
      {
        \DeclareRobustCommand \mathellipsis
          { \mathinner { \cdotp \cdotp \cdotp } }
      }
      {
        \DeclareRobustCommand \mathellipsis
          { \mathinner { \ldotp \ldotp \ldotp } }
      }
    \cs_if_exist:NF \__ustc_save_real_part:
      {
        \cs_new_eq:NN \__ustc_save_real_part: \Re
        \cs_new_eq:NN \__ustc_save_imaginary_part: \Im
      }
    \bool_if:NTF \l__ustc_real_part_roman_bool
      {
        \cs_set_protected:Npn \Re { \operatorname { Re } }
        \cs_set_protected:Npn \Im { \operatorname { Im } }
      }
      {
        \cs_set_eq:NN \Re \__ustc_save_real_part:
        \cs_set_eq:NN \Im \__ustc_save_imaginary_part:
      }
    \RequirePackage { bm }
    \cs_set_protected:Npn \symup ##1 { { \mathrm {##1} } }
    \cs_set_protected:Npn \symbf ##1 { { \bm {##1} } }
    \cs_set_protected:Npn \symbfsf ##1 { { \bm {##1} } }
    \cs_set_eq:NN \increment \Delta
    \cs_set:Npn \__ustc_qed: { \openbox }
    \cs_set_eq:NN \uppi \pi
  }

% 不设置数学字体，仅提供兼容支持。
\cs_new:Npn \__ustc_set_math_font_none:
  {
    \RequirePackage { amssymb }
    \RequirePackage { bm }
    \cs_set_protected:Npn \symup ##1 { { \mathrm {##1} } }
    \cs_set_protected:Npn \symbf ##1 { { \bm {##1} } }
    \cs_set_protected:Npn \symbfsf ##1 { { \bm {##1} } }
    \cs_set_eq:NN \increment \Delta
    \cs_set:Npn \__ustc_qed: { \openbox }
    \cs_set_eq:NN \uppi \pi
  }

\cs_new:Npn \__ustc_set_math_font:
  {
    \bool_set_true:N \l__ustc_math_font_set_bool
    \use:c { __ustc_set_math_font_ \l__ustc_math_font_str : }
  }
\tl_put_right:Nn \l__ustc_math_font_hook_tl
  { \tl_put_right:Nn \l__ustc_setup_hook_tl { \__ustc_set_math_font: } }
\cs_new:Npn \__ustc_apply_math_font:
  {
    \str_if_eq:VnT \l__ustc_math_font_str { auto }
      { \ustcsetup { math-font = xits } }
    \bool_if:NF \l__ustc_math_font_set_bool
      { \__ustc_set_math_font: }
  }
% `\__ustc_set_math_font:` 按选项名调用对应的字体设置命令，`auto` 单独处理。
\cs_new_eq:NN \__ustc_set_math_font_auto: \__ustc_apply_math_font:
\__ustc_at_begin_package:nn { siunitx } { \__ustc_apply_math_font: }
\hook_gput_code:nnn { begindocument / before } { . }
  {
    \__ustc_apply_math_font:
    \cs_if_exist:NF \square
      { \RequirePackage { amssymb } }
  }


% ## 纸张和页面
% 使用 `geometry` 宏包设置纸张和页面。

% 纸张：A4；

% 纸张大小：标准A4（21.0 cm×29.7 cm）尺寸。
% 页边距：上、下、左、右、装订线的页边距分别为：2.54 cm，2.54 cm，3.17 cm，3.17 cm，0 cm。装订线位置：左。左右对称页边距。
% 页眉距边界 1.5 cm
% 页脚距边界 1.75 cm
% headheight 为 13.65 bp ≈ 0.49 cm，headsep 为 2.54 - 1.5 - 0.49 = 0.55 cm。
\geometry
  {
    paper      = a4paper ,
    vmargin    = 2.54 cm ,
    hmargin    = 3.17 cm ,
    headheight = 0.49 cm ,
    headsep    = 0.55 cm ,
    footskip   = 0.79 cm ,
  }

\cs_new:Npn \__ustc_header_font:
  {
    \bool_if:NTF \l__ustc_degree_graduate_bool
      { \fontsize { 10.5 bp } { 13.65 bp } \selectfont }
      { \fontsize { 9 bp } { 11.7 bp } \selectfont }
  }
\cs_set_eq:NN \sectionmark \use_none:n
\cs_set:Npn \headrulewidth { 0.75 bp }

% 使用 `fancyhdr` 需要先调用 `\pagestyle{fancy}` 再修改 `\chaptermark` 和
% `\sectionmark`。
\pagestyle { fancy }
% 重定义默认的 `plain` page style，显示页眉和页脚。
\fancypagestyle { plain }
  {
    \fancyhf { }
    % 页眉：内容为章级标题，五号字体，单倍行距，居中。
    % 页码：采用五号Times New Roman体，单倍行距，居中。
    \bool_if:NTF \l__ustc_degree_graduate_bool
      {
        \fancyhead [ C ] { \__ustc_header_font: \leftmark }
        \fancyfoot [ C ] { \__ustc_header_font: \thepage }
        \cs_set_eq:NN \@mkboth \markboth
        \cs_set:Npn \chaptermark ##1
          { \markboth { \CTEXifname { \CTEXthechapter \quad } { } ##1 } { } }
        \cs_set_eq:NN \sectionmark \use_none:n
      }
      {
        % 本科生要求除封面、扉页外，每面上部加页眉，
        % 用小 5 号字（9 bp）标注“中国科学技术大学本科毕业论文”，居中；
        % 从目录页开始在每面底部居中用小五宋体（9 bp）连续编页码。
        \fancyhead [ C ]
          { \__ustc_header_font: 中国科学技术大学本科毕业论文 }
        \fancyfoot [ C ] { \__ustc_header_font: \thepage }
        \cs_set_eq:NN \@mkboth \use_none:nn
        \cs_set_eq:NN \chaptermark \use_none:n
        \cs_set_eq:NN \sectionmark \use_none:n
      }
  }

\pagestyle { plain }

% `headings` 只有页眉，没有页脚，用于本科生的 front matter。
\fancypagestyle { headings } { \fancyfoot { } }

% 设置特殊的 page style 不改变任何内容，用于每章首页。
\cs_new:Npn \ps@chapter { }
\ctexset { chapter / pagestyle = chapter }

% 空白页不需加页眉（包括页眉线），但需有连续编的页码。
\fancypagestyle { blank }
  {
    \fancyhf { }
    \cs_set:Npn \headrulewidth { \c_zero_dim }
    \fancyfoot [ C ] { \__ustc_header_font: \thepage }
  }

% 封面、题名页、声明页单面打印，之后的空白页不加页码。
% 正文第 1 章之前留的空白页不需加页眉（包括页眉线），但需有连续编的页码。
% 控制下一个 `\cleardoublepage` 的空白页是否有页码。
\bool_new:N \g__ustc_title_page_bool

\cs_set_nopar:Npn \cleardoublepage
  {
    \clearpage
    \if@twoside
      \int_if_odd:nF { \c@page }
        {
          \hbox:n { }
          \bool_if:NTF \l__ustc_degree_graduate_bool
            {
              \bool_if:NTF \g__ustc_title_page_bool
                {
                  % 封面的空白页不显示页码
                  \thispagestyle { empty }
                }
                { \thispagestyle { blank } }
            }
            { \thispagestyle { empty } }
          \newpage
          \if@twocolumn
            \hbox:n { }
            \newpage
          \fi
        }
      \bool_gset_false:N \g__ustc_title_page_bool
    \fi
  }

% 研究生页码：从“摘要”开始至“第1章”前结束，页码用罗马数字“I、II、III……”表示；
% 而本科生的 frontmatter（只有致谢）不编页码，从目录开始页码用阿拉伯数字。
\cs_set:Npn \frontmatter
  {
    \cleardoublepage
    \@mainmatterfalse
    \pagenumbering { Roman }
    \bool_if:NTF \l__ustc_degree_graduate_bool
      { \pagestyle { plain } }
      { \pagestyle { headings } }
  }

% 研究生正文第 1 章应以奇数页开始，若第 1 章之前的内容是奇数页结束，则需留空白页。
\cs_set:Npn \mainmatter
  {
    \bool_if:NTF \l__ustc_degree_graduate_bool
      {
        \cleardoublepage
        \pagenumbering { arabic }
      }
      { \clearpage }
    \pagestyle { plain }
    \@mainmattertrue
  }

% 附录的标题格式与正文的章标题相同。
\tl_gput_right:Nn \appendix { \@mainmattertrue }


% ## 封面


% 定义用户接口：
\tl_new:N \l__ustc_title_tl
\tl_new:N \l__ustc_title_en_tl
\tl_new:N \l__ustc_author_tl
\tl_new:N \l__ustc_author_en_tl
\clist_new:N \l__ustc_supervisor_clist
\clist_new:N \l__ustc_supervisor_en_clist
\clist_new:N \l__ustc_practice_supervisor_clist
\clist_new:N \l__ustc_practice_supervisor_en_clist
\int_new:N \l__ustc_year_int
\int_new:N \l__ustc_month_int
\int_new:N \l__ustc_day_int
\tl_new:N \l__ustc_clc_tl
\tl_new:N \l__ustc_udc_tl
\tl_new:N \l__ustc_school_code_tl
\tl_new:N \l__ustc_student_id_tl
\tl_new:N \l__ustc_department_tl
\tl_new:N \l__ustc_department_en_tl
\tl_new:N \l__ustc_discipline_tl
\tl_new:N \l__ustc_discipline_en_tl
\tl_new:N \l__ustc_research_direction_tl
\tl_new:N \l__ustc_research_direction_en_tl
\str_new:N \l__ustc_secret_level_str
\int_new:N \l__ustc_secret_year_int
\clist_new:N \l__ustc_keywords_clist
\clist_new:N \l__ustc_keywords_en_clist

\keys_define:nn { ustc }
  {
    title  .tl_set:N = \l__ustc_title_tl ,
    title* .tl_set:N = \l__ustc_title_en_tl ,
    author  .tl_set:N = \l__ustc_author_tl ,
    author* .tl_set:N = \l__ustc_author_en_tl ,
    supervisor  .clist_set:N = \l__ustc_supervisor_clist ,
    supervisor* .clist_set:N = \l__ustc_supervisor_en_clist ,
    practice-supervisor  .clist_set:N = \l__ustc_practice_supervisor_clist ,
    practice-supervisor* .clist_set:N = \l__ustc_practice_supervisor_en_clist ,
    date .code:n = { \__ustc_set_date:n {#1} } ,
    clc .tl_set:N = \l__ustc_clc_tl ,
    udc .tl_set:N = \l__ustc_udc_tl ,
    school-code .tl_set:N = \l__ustc_school_code_tl ,
    student-id .tl_set:N = \l__ustc_student_id_tl ,
    department .tl_set:N = \l__ustc_department_tl ,
    department* .tl_set:N = \l__ustc_department_en_tl ,
    discipline .tl_set:N = \l__ustc_discipline_tl ,
    discipline* .tl_set:N = \l__ustc_discipline_en_tl ,
    research-direction .tl_set:N = \l__ustc_research_direction_tl ,
    research-direction* .tl_set:N = \l__ustc_research_direction_en_tl ,
    secret-level .code:n = { \__ustc_set_secret_level:n {#1} } ,
    secret-year .int_set:N = \l__ustc_secret_year_int ,
    keywords  .clist_set:N = \l__ustc_keywords_clist ,
    keywords* .clist_set:N = \l__ustc_keywords_en_clist ,
  }

% 定义过时的选项
\cs_new:Npn \__ustc_define_deprecated_key:nnn #1#2#3
  {
    \tl_if_empty:nTF {#3}
      {
        \keys_define:nn { ustc }
          {
            #1 .code:n =
              {
                \__ustc_deprecated:nnn { " #1 "~ option } { #2 } { }
              }
          }
      }
      {
        \keys_define:nn { ustc }
          {
            #1 .code:n =
              {
                \__ustc_deprecated:nnn { " #1 "~ option } { #2 } { " #3 " }
                \keys_set:nn { ustc } { #3 = {##1} }
              }
          }
      }
  }

\__ustc_define_deprecated_key:nnn { speciality } { 2026-06-09 } { discipline }
\__ustc_define_deprecated_key:nnn { speciality* } { 2026-06-09 } { discipline* }
\__ustc_define_deprecated_key:nnn { advisor } { 2025-01-04 }
  { practice-supervisor }
\__ustc_define_deprecated_key:nnn { advisor* } { 2025-01-04 }
  { practice-supervisor* }
\__ustc_define_deprecated_key:nnn { professional-type } { 2025-01-04 } { }
\__ustc_define_deprecated_key:nnn { professional-type* } { 2025-01-04 } { }
\__ustc_define_deprecated_key:nnn { secret-level* } { 2026-11-16 } { }

% `\tl_set:Ne` was not available until 2023-06-05.
\cs_if_exist:NF \tl_set:Ne
  { \cs_generate_variant:Nn \tl_set:Nn { Ne } }

% `\regex_if_match:nnTF` was not available until 2025-05-19.
\cs_if_exist:NF \regex_if_match:nVTF  % noqa: w210
  { \cs_new_protected:Npn \regex_if_match:nVTF { \regex_match:nVTF } }  % noqa: w210

\cs_if_exist:NF \regex_match:nVTF
  { \prg_generate_conditional_variant:Nnn \regex_match:nn { nV } { TF } }  % noqa: w202

\cs_new:Npn \__ustc_set_date:n #1
  {
    \tl_set:Ne \l_tmpa_tl {#1}
    \regex_if_match:nVTF { ^ \d + - \d + - \d + $ } \l_tmpa_tl
      {
        \seq_set_split:NnV \l_tmpa_seq { - } \l_tmpa_tl
        \int_set:Nn \l__ustc_year_int { \seq_item:Nn \l_tmpa_seq { 1 } }
        \int_set:Nn \l__ustc_month_int { \seq_item:Nn \l_tmpa_seq { 2 } }
        \int_set:Nn \l__ustc_day_int { \seq_item:Nn \l_tmpa_seq { 3 } }
      }
      { \msg_error:nnV { ustcthesis } { invalid-date } \l_tmpa_tl }
  }

\msg_new:nnn { ustcthesis } { invalid-date }
  { The~ date~ "#1"~ is~ invalid.~ Expecting~ ISO~ format~ "YYYY-MM-DD". }

\cs_new:Npn \__ustc_set_secret_level:n #1
  {
    \exp_args:NNe \str_set:Nn \l__ustc_secret_level_str
      { \tl_trim_spaces:n {#1} }
    \str_case:VnF \l__ustc_secret_level_str
      {
        { open } { }
        { control } { }
        { confidential } { }
        { classified } { }
        { most-confidential } { }
        { } { \str_set:Nn \l__ustc_secret_level_str { open } }
        { 公开 } { \str_set:Nn \l__ustc_secret_level_str { open } }
        { 限制 } { \str_set:Nn \l__ustc_secret_level_str { control } }
        { 秘密 } { \str_set:Nn \l__ustc_secret_level_str { confidential } }
        { 机密 } { \str_set:Nn \l__ustc_secret_level_str { classified } }
        { 绝密 } { \str_set:Nn \l__ustc_secret_level_str { most-confidential } }
      }
      { \msg_error:nnn { ustcthesis } { invalid-secret-level } {#1} }
  }

\msg_new:nnn { ustcthesis } { invalid-secret-level }
  {
    The~ secret~ level~ "#1"~ is~ invalid.~ Expecting~ one~ of~ "open",~
    "control",~ "confidential",~ "classified",~ "most-confidential".
  }

\msg_new:nnn { ustcthesis } { obsolete }
  { The~ #1~ is~ no~ longer~ required~ and~ is~ obsolete~ since~ #2. }

\keys_set:nn { ustc }
  {
    date =
      {
        \int_use:N \c_sys_year_int -
        \int_use:N \c_sys_month_int -
        \int_use:N \c_sys_day_int
      } ,
    school-code = { 10358 } ,
    secret-level = open ,
  }

% 版本 v3.2 开始使用 `\ustcsetup` 设置接口，
% 兼容旧版本的命令式设置。
% Deprecated since 2020-07-01.
\cs_new:Npn \__ustc_def_info_cmd:nn #1#2
  {
    \cs_set:cpn {#1} ##1
      {
        \__ustc_deprecated:nnn { " \iow_char:N \\ #1 "~ command } { 2020-07-01 }
          { " \token_to_str:N \ustcsetup "~ with~ "#2"~ option }
        \ustcsetup { #2 = { ##1 } }
      }
  }
\__ustc_def_info_cmd:nn { title } { title }
\__ustc_def_info_cmd:nn { entitle } { title* }
\__ustc_def_info_cmd:nn { author } { author }
\__ustc_def_info_cmd:nn { major } { discipline }
\__ustc_def_info_cmd:nn { supervisor } { supervisor }

\clist_map_inline:nn { enauthor , enmajor , ensupervisor }
  {
    \cs_set:cpn {#1} ##1
      {
        \msg_warning:nnee { ustcthesis } { obsolete }
          { " \iow_char:N \\ #1 "~ command } { 2026-06-09 }
      }
  }

\cs_new:Npn \cosupervisor #1
  {
    \__ustc_deprecated:nnn { " \token_to_str:N \cosupervisor "~ command }
      { 2020-07-01 }
      { " \token_to_str:N \ustcsetup "~ with "supervisor"~ option }
    \clist_put_right:Nn \l__ustc_supervisor_clist {#1}
  }
\cs_new:Npn \encosupervisor #1
  {
    \msg_warning:nnnn { ustcthesis } { obsolete }
      { " \token_to_str:N \encosupervisor "~ command } { 2026-06-09 }
  }

\tl_clear_new:N \l__ustc_date_text_tl

\cs_set:Npn \date #1
  {
    \__ustc_deprecated:nnn { " \token_to_str:N \date "~ command }
      { 2020-07-01 } { " \token_to_str:N \ustcsetup "~ with "date"~ option }
    \tl_set:Nn \l__ustc_date_text_tl {#1}
  }
\cs_new:Npn \endate #1
  {
    \msg_warning:nnnn { ustcthesis } { obsolete }
      { " \token_to_str:N \endate "~ command } { 2026-06-09 }
  }
\__ustc_def_info_cmd:nn { professionaltype } { professional-type }
\__ustc_def_info_cmd:nn { enprofessionaltype } { professional-type* }
\__ustc_def_info_cmd:nn { secretlevel } { secret-level }
\__ustc_def_info_cmd:nn { ensecretlevel } { secret-level* }
\__ustc_def_info_cmd:nn { secretyear } { secret-year }

\tl_new:N \l__ustc_keywords_text_tl
\tl_new:N \l__ustc_keywords_en_text_tl

\cs_new:Npn \keywords #1
  {
    \__ustc_deprecated:nnn { " \token_to_str:N \keywords "~ command }
      { 2020-07-01 }
      { " \token_to_str:N \ustcsetup "~ with "keywords"~ option }
    \tl_set:Nn \l__ustc_keywords_text_tl {#1}
  }
\cs_new:Npn \enkeywords #1
  {
    \__ustc_deprecated:nnn { " \token_to_str:N \enkeywords "~ command }
      { 2020-07-01 }
      { " \token_to_str:N \ustcsetup "~ with "keywords*"~ option }
    \tl_set:Nn \l__ustc_keywords_en_text_tl {#1}
  }

% 重新定义 `\maketitle`
% 研究生生成封面、中文题名页和英文题名页；本科生只生成扉页（内封）。
\cs_set:Npn \maketitle
  {
    \pagenumbering { Alph }
    \pagestyle { empty }
    \bool_if:NT \l__ustc_review_bool
      {
        \ustcsetup
          {
            author  = { } ,
            author*  = { } ,
            supervisor  = { } ,
            supervisor*  = { } ,
            practice-supervisor  = { } ,
            practice-supervisor*  = { } ,
            student-id = { } ,
          }
      }
    \bool_if:NTF \l__ustc_degree_graduate_bool
      {
        \__ustc_cover_graduate:
        \__ustc_title_page_graduate_zh:
        \__ustc_title_page_graduate_en:
      }
      { \__ustc_title_page_bachelor: }
  }

% 封面
\cs_new:Npn \__ustc_cover_graduate:
  {
    \begin { titlepage }
      \ustcsetup { language = chinese }
      \__ustc_pdf_bookmark:n { 封面 }
      \centering
      \vspace * { - 10 bp }
      \includegraphics [ width = 296 bp ] { figures/ustc-name.pdf } \par
      \skip_vertical:n { 10 bp }
      \group_begin:
        \sffamily \fontsize { 48 bp } { 62.4 bp } \selectfont
        \__ustc_set_cjk_space:n { - 5.2 bp }
        \skip_horizontal:n { 6 bp }
        \__ustc_thesis_name: \par
      \group_end:
      \skip_vertical:n { 19 bp }
      \group_begin:
        \fontsize { 24 bp } { 31.2 bp } \selectfont
        \__ustc_degree_type: \par
      \group_end:
      \skip_vertical:n { 78 bp }
      \group_begin:
        \skip_horizontal:n { 2 bp }
        \bool_if:NF \l__ustc_badge_color_black_bool
          { \color { ustcblue } }
        \includegraphics [ height = 178 bp ] { figures/ustc-logo.pdf } \par
      \group_end:
      \skip_vertical:n { 54 bp }
      \__ustc_cover_graduate_info:
      \__ustc_reset_main_language:
    \end { titlepage }
  }

% 封面信息栏
\cs_new:Npn \__ustc_cover_graduate_info:
  {
    \parbox [ t ] { \textwidth }
      {
        \skip_horizontal:n { 48 bp }
        \parbox [ t ] { 368 bp }
          {
            % 1.5 行 = 16 bp * 1.3 * 1.5
            \fontsize { 16 bp } { 31.2 bp } \selectfont
            \dim_set:Nn \hangindent { 6 em }
            \textsf { 论文题名： } \quad \l__ustc_title_tl \par
            \textsf { 学生姓名： } \quad \l__ustc_author_tl \par
            \textsf { 导 \qquad 师： } \quad
            \clist_use:Nn \l__ustc_supervisor_clist { \quad } \par
            \clist_if_empty:NF \l__ustc_practice_supervisor_clist
              {
                \textsf { 实践导师： } \quad
                \clist_use:Nn \l__ustc_practice_supervisor_clist { \quad }
                \par
              }
            \textsf { 提交日期： } \quad \__ustc_format_date_zh: \par
          }
      }
  }

% 中文题名页
\cs_new:Npn \__ustc_title_page_graduate_zh:
  {
    \begin { titlepage }
      \ustcsetup { language = chinese }
      \__ustc_pdf_bookmark:n { 题名页 }
      \centering
      \vspace * { - 20 bp }
      \__ustc_title_page_graduate_zh_top_info: \par
      \skip_vertical:n { 34 bp }
      \includegraphics [ width = 296 bp ] { figures/ustc-name.pdf } \par
      \skip_vertical:n { 17 bp }
      \group_begin:
        \fontsize { 24 bp } { 31.2 bp } \selectfont
        \__ustc_set_cjk_space:n { 19.2 bp }
        \__ustc_thesis_name: \par
      \group_end:
      \skip_vertical:n { 5 bp }
      \group_begin:
        \fontsize { 24 bp } { 31.2 bp } \selectfont
        \__ustc_degree_type: \par
      \group_end:
      \skip_vertical:n { 45 bp }
      \parbox [ t ] [ 156 bp ] { \textwidth }
        {
          \centering
          \heiti \bfseries
          \fontsize { 26 bp } { 33.8 bp } \selectfont
          \l__ustc_title_tl \par
        } \par
      \__ustc_title_page_graduate_zh_bottom_info: \par
      \__ustc_reset_main_language:
    \end { titlepage }
  }

% 中文题名页顶部的分类信息
\cs_new:Npn \__ustc_title_page_graduate_zh_top_info:
  {
    \parbox [ t ] { \textwidth }
      {
        \mode_leave_vertical:
        \fontsize { 12 bp } { 15.6 bp } \selectfont
        %
        \__ustc_set_field_width:Nn \l_tmpa_dim
          { { \l__ustc_clc_tl } , { \l__ustc_udc_tl } }
        \__ustc_set_field_width:Nn \l_tmpb_dim
          { { \l__ustc_school_code_tl } , { \__ustc_secret_level_zh: } }
        %
        \hspace * { 5.4 bp }
        \__ustc_spread_text:nn { 5.5 em } { 中图分类号 } ： \enskip
        \__ustc_underline:nn { \l_tmpa_dim } { \l__ustc_clc_tl } \hfill
        \__ustc_spread_text:nn { 4.81 em } { 学校代码 } ： \enskip
        \__ustc_underline:nn { \l_tmpb_dim } { \l__ustc_school_code_tl }
        \hspace * { 5.4 bp } \par
        \skip_vertical:n { 6 bp }
        \mode_leave_vertical:
        \hspace * { 5.4 bp }
        \__ustc_spread_text:nn { 5.5 em } { UDC~分类号 } ： \enskip
        \__ustc_underline:nn { \l_tmpa_dim } { \l__ustc_udc_tl } \hfill
        \__ustc_spread_text:nn { 4.81 em } { 密级 } ： \enskip
        \__ustc_underline:nn { \l_tmpb_dim } { \__ustc_secret_level_zh: }
        \hspace * { 5.4 bp } \par
      }
  }

% 计算题名页字段的宽度：取 2.5em 与所给内容宽度的较大者
% #1：宽度寄存器， #2：待测宽度的内容列表
\cs_new_protected:Npn \__ustc_set_field_width:Nn #1#2
  {
    \dim_set:Nn #1 { 2.5 em }
    \clist_map_inline:nn {#2}
      {
        \hbox_set:Nn \l_tmpa_box {##1}
        \dim_compare:nNnT { \box_wd:N \l_tmpa_box } > { #1 }
          { \dim_set:Nn #1 { \box_wd:N \l_tmpa_box } }
      }
  }

% 中文密级
\cs_new:Npn \__ustc_secret_level_zh:
  {
    \str_case:VnTF \l__ustc_secret_level_str
      {
        { confidential } { 秘密 }
        { classified } { 机密 }
        { most-confidential } { 绝密 }
      }
      { \symbol { "2605 } \__ustc_secret_year_zh: }
      {
        \str_case:Vn \l__ustc_secret_level_str
          {
            { open } { }
            { control } { 限制~ \__ustc_secret_year_zh: }
          }
      }
  }

% 保密/控阅年限，未设置时不显示。
\cs_new:Npn \__ustc_secret_year_zh:
  {
    \int_compare:nNnT { \l__ustc_secret_year_int } > { 0 }
      { \int_use:N \l__ustc_secret_year_int 年 }
  }

\cs_new:Npn \__ustc_spread_text:nn #1#2
  {
    \group_begin:
      \__ustc_set_cjk_space:n { \c_zero_dim plus 2 filll minus 1 filll }
      \hbox_to_wd:nn {#1} {#2}
    \group_end:
  }

% 中文题名页底部的作者信息
\cs_new:Npn \__ustc_title_page_graduate_zh_bottom_info:
  {
    \parbox [ t ] { \textwidth }
      {
        \skip_horizontal:n { 43.5 bp }
        \dim_set:Nn \l_tmpa_dim { \textwidth - 43.5 bp }
        \parbox [ t ] { \l_tmpa_dim }
          {
            \fontsize { 16 bp } { 26.8 bp } \selectfont
            \cs_set:Npn \__ustc_info_item:n ##1
              { \textsf { \__ustc_spread_text:nn { 7em } {##1} ： } }
            \__ustc_info_item:n { 学生姓名 } \l__ustc_author_tl \par
            \__ustc_info_item:n { 学号 } \l__ustc_student_id_tl \par
            \__ustc_info_item:n { 导师姓名 }
              \clist_use:Nn \l__ustc_supervisor_clist { \quad } \par
            \clist_if_empty:NF \l__ustc_practice_supervisor_clist
              {
                \__ustc_info_item:n { 实践导师姓名 }
                \clist_use:Nn \l__ustc_practice_supervisor_clist { \quad }
                \par
              }
            \__ustc_info_item:n { 院系 } \l__ustc_department_tl \par
            \__ustc_info_item:n { 学科专业 } \l__ustc_discipline_tl \par
            \__ustc_info_item:n { 研究方向 } \l__ustc_research_direction_tl \par
            \__ustc_info_item:n { 论文提交日期 } \__ustc_format_date_zh: \par
          }
      }
  }

% 英文题名页
\cs_new:Npn \__ustc_title_page_graduate_en:
  {
    \begin { titlepage }
      \ustcsetup { language = english }
      \__ustc_pdf_bookmark:n { Title~ page }
      \centering
      \vspace * { - 20 bp }
      \__ustc_title_page_graduate_en_top_info: \par
      \skip_vertical:n { 35 bp }
      \group_begin:
        \fontsize { 20 bp } { 23 bp } \selectfont
        University~ of~ Science~ and~ Technology~ of~ China \par
      \group_end:
      \skip_vertical:n { 37 bp }
      \group_begin:
        \skip_horizontal:n { 8 bp }
        \bfseries
        \fontsize { 26 bp } { 29.9 bp } \selectfont
        \__ustc_thesis_name_en: \par
      \group_end:
      \skip_vertical:n { 13 bp }
      \group_begin:
        \fontsize { 20 bp } { 23 bp } \selectfont
        \__ustc_degree_type_en: \par
      \group_end:
      \skip_vertical:n { 70.5 bp }
      \__ustc_title_page_graduate_en_title: \par
      \__ustc_title_page_graduate_en_bottom_info: \par
      \__ustc_reset_main_language:
    \end { titlepage }
  }

% 英文题名页顶部的分类信息
\cs_new:Npn \__ustc_title_page_graduate_en_top_info:
  {
    \parbox [ t ] { \textwidth }
      {
        \mode_leave_vertical:
        \fontsize { 12 bp } { 15.6 bp } \selectfont
        %
        \__ustc_set_field_width:Nn \l_tmpa_dim
          { { \l__ustc_clc_tl } , { \l__ustc_udc_tl } }
        \__ustc_set_field_width:Nn \l_tmpb_dim
          { { \l__ustc_school_code_tl } , { \__ustc_secret_level_en: } }
        %
        \hspace * { 5.4 bp }
        CLC~ No.： \enskip
        \__ustc_underline:nn { \l_tmpa_dim } { \l__ustc_clc_tl } \hfill
        University~ Code： \enskip
        \__ustc_underline:nn { \l_tmpb_dim } { \l__ustc_school_code_tl }
        \hspace * { 5.4 bp } \par
        \skip_vertical:n { 6 bp }
        \hspace * { 5.4 bp }
        UDC~ No.： \enskip
        \__ustc_underline:nn { \l_tmpa_dim } { \l__ustc_udc_tl } \hfill
        Security~ Level： \enskip
        \__ustc_underline:nn { \l_tmpb_dim } { \__ustc_secret_level_en: }
        \hspace * { 5.4 bp } \par
      }
  }

% 英文密级
\cs_new:Npn \__ustc_secret_level_en:
  {
    \str_case:VnTF \l__ustc_secret_level_str
      {
        { confidential } { Confidential }
        { classified } { Classified }
        { most-confidential } { Most~ Confidential }
      }
      { \symbol { "2605 } \__ustc_secret_year_en: }
      {
        \str_case:Vn \l__ustc_secret_level_str
          {
            { open } { }
            { control } { Control~ \__ustc_secret_year_en: }
          }
      }
  }

% 保密/控阅年限，未设置时不显示。
\cs_new:Npn \__ustc_secret_year_en:
  {
    \int_compare:nNnT { \l__ustc_secret_year_int } > { 0 }
      {
        \int_use:N \l__ustc_secret_year_int \c_space_tl
        \int_compare:nNnTF { \l__ustc_secret_year_int } > { 1 }
          { years }
          { year }
      }
  }

% 英文题名较长时自动缩小字号，避免溢出固定高度的题名框。
\cs_new:Npn \__ustc_title_page_graduate_en_title:
  {
    \dim_set:Nn \l_tmpa_dim { 26 bp }
    \dim_set:Nn \l_tmpb_dim { 29.9 bp }
    \vbox_set:Nn \l_tmpa_box
      { \parbox [ t ] { \textwidth } { \__ustc_title_en: } }
    \dim_while_do:nNnn
      { \box_ht:N \l_tmpa_box + \box_dp:N \l_tmpa_box } > { 129 bp }
      {
        \dim_add:Nn \l_tmpa_dim { - 1 bp }
        \dim_set:Nn \l_tmpb_dim { 1.15 \l_tmpa_dim }
        \vbox_set:Nn \l_tmpa_box
          { \parbox [ t ] { \textwidth } { \__ustc_title_en: } }
      }
    \parbox [ t ] [ 129 bp ] { \textwidth } { \__ustc_title_en: }
  }

\cs_new:Npn \__ustc_title_en:
  {
    \centering
    \sffamily \bfseries
    \fontsize { \l_tmpa_dim } { \l_tmpb_dim } \selectfont
    \l__ustc_title_en_tl \par
  }

% 英文题名页底部的作者信息
\cs_new:Npn \__ustc_title_page_graduate_en_bottom_info:
  {
    \parbox [ t ] { \textwidth }
      {
        \skip_horizontal:n { 49 bp }
        \dim_set:Nn \l_tmpa_dim { \textwidth - 49 bp }
        \parbox [ t ] { \l_tmpa_dim }
          {
            \fontsize { 16 bp } { 26.8 bp } \selectfont
            Student~ Name:~ \l__ustc_author_en_tl \par
            Student~ ID:~ \l__ustc_student_id_tl \par
            \int_compare:nNnTF
              { \clist_count:N \l__ustc_supervisor_en_clist } > { 1 }
              { Supervisors }
              { Supervisor }
            :~
            \clist_use:Nn \l__ustc_supervisor_en_clist { ,~ } \par
            \clist_if_empty:NF \l__ustc_practice_supervisor_en_clist
              {
                Practice~
                \int_compare:nNnTF
                  { \clist_count:N \l__ustc_practice_supervisor_en_clist }
                  >
                  { 1 }
                  { Supervisors }
                  { Supervisor }
                :~
                \clist_use:Nn \l__ustc_practice_supervisor_en_clist { ,~ }
                \par
              }
            School/Department:~ \l__ustc_department_en_tl \par
            Discipline~ \&~ Major:~ \l__ustc_discipline_en_tl \par
            Research~ Direction:~ \l__ustc_research_direction_en_tl \par
            Dissertation~ Submission~ Date:~ \__ustc_format_date_en: \par
          }
      }
  }

% 本科生的外封，用于学校制本厂统一印制彩色外封
\NewDocumentCommand { \makecover } { }
  { \__ustc_cover_bachelor: }

\box_new:N \l__ustc_title_box

\cs_new:Npn \__ustc_cover_bachelor:
  {
    \begin { titlepage }
      \ustcsetup { language = chinese }
      \__ustc_pdf_bookmark:n { Cover }
      \centering
      \vspace * { 0.8 cm }
      \includegraphics { figures / ustc-title-page-heading.pdf }
      \skip_vertical:n { 4.3 cm }
      \group_begin:
        \bfseries \fontsize { 15 bp } { 16 bp } \selectfont
        \dim_zero:N \tabcolsep
        \dim_set:Nn \arrayrulewidth { 1.5 pt }
        \__ustc_cover_bachelor_table:
      \group_end:
      \__ustc_reset_main_language:
    \end { titlepage }
  }

% 外封表格
\cs_new:Npn \__ustc_cover_bachelor_table:
  {
    \begin { tabular } { l p { 140 bp } l p { 140 bp } }
      \__ustc_cover_bachelor_title_rows:
      \__ustc_cover_bachelor_info_rows:
    \end { tabular }
  }

% 外封表格的题名行
\cs_new:Npn \__ustc_cover_bachelor_title_rows:
  {
    题 \quad 目 &
      \multicolumn { 3 } { c }
        {
          \multirow [ t ] { 2 } { 325 bp }
            { \__ustc_cover_bachelor_title_cell: }
        } \\
    \cline { 2 - 4 }
    \noalign { \skip_vertical:n { 24 bp } }
    & & & \\
    \cline { 2 - 4 }
    \noalign { \skip_vertical:n { 24 bp } }
    英 \quad 文 &
      \multicolumn { 3 } { c }
        {
          \multirow [ t ] { 3 } { 325 bp }
            { \__ustc_cover_bachelor_title_en_cell: }
        } \\
    \cline { 2 - 4 }
    \noalign { \skip_vertical:n { 24 bp } }
    题 \quad 目 & & & \\
    \cline { 2 - 4 }
    \noalign { \skip_vertical:n { 24 bp } }
    & & & \\
    \cline { 2 - 4 }
    \noalign { \skip_vertical:n { 24 bp } }
  }

% 外封题目栏中固定宽度的中文题名盒子
\cs_new:Npn \__ustc_cover_bachelor_title_cell:
  {
    \hbox_set:Nn \l__ustc_title_box
      {
        \parbox [ t ] { 325 bp }
          {
            \centering \fontsize { 15 bp } { 40 bp } \selectfont
            \l__ustc_title_tl
          }
      }
    \box_set_dp:Nn \l__ustc_title_box { \c_zero_dim }
    \box_use:N \l__ustc_title_box
  }

% 外封题目栏中固定宽度的英文题名盒子
\cs_new:Npn \__ustc_cover_bachelor_title_en_cell:
  {
    \savebox \l__ustc_title_box
      {
        \parbox [ t ] { 325 bp }
          {
            \centering \fontsize { 15 bp } { 40 bp } \selectfont
            \l__ustc_title_en_tl
          }
      }
    \box_set_dp:Nn \l__ustc_title_box { \c_zero_dim }
    \box_use:N \l__ustc_title_box
  }

% 外封表格的院系、姓名等信息行
\cs_new:Npn \__ustc_cover_bachelor_info_rows:
  {
    院 \quad 系 & \multicolumn { 3 } { c } { \l__ustc_department_tl } \\
    \cline { 2 - 4 }
    \noalign { \skip_vertical:n { 24 bp } }
    姓 \quad 名 & \multicolumn { 1 } { c } { \l__ustc_author_tl } &
    学 \quad 号 & \multicolumn { 1 } { c } { \l__ustc_student_id_tl } \\
    \cline { 2 - 2 }
    \cline { 4 - 4 }
    \noalign { \skip_vertical:n { 24 bp } }
    导 \quad 师 & \multicolumn { 3 } { c }
      { \clist_use:Nn \l__ustc_supervisor_clist { \quad } } \\
    \cline { 2 - 4 }
    \noalign { \skip_vertical:n { 24 bp } }
    日 \quad 期 & \multicolumn { 3 } { c } { \__ustc_format_date_zh_arabic: } \\
    \cline { 2 - 4 }
  }

% 本科生的扉页（内封）
\cs_new:Npn \__ustc_title_page_bachelor:
  {
    \begin { titlepage }
      \__ustc_pdf_bookmark:n { Title~ page }
      \centering
      \vspace * { 29.5 bp }
      \includegraphics { figures/ustc-name-stxingkai.pdf } \par
      \skip_vertical:n { 0.8 bp }
      \group_begin:
        \sffamily \fontsize { 56 bp } { 72.8 bp } \selectfont
        \__ustc_set_cjk_space:n { 6.2 bp }
        本科毕业论文\par
      \group_end:
      \skip_vertical:n { 52 bp }
      \group_begin:
        \bool_if:NF \l__ustc_badge_color_black_bool
          { \color { ustcblue } }
        \includegraphics [ height = 126 bp ] { figures/ustc-logo.pdf } \par
      \group_end:
      \par
      \skip_vertical:n { 43 bp }
      \parbox [ t ] [ 115 bp ] [ t ] { \textwidth }
        {
          \centering \sffamily \bfseries
          \fontsize { 26 bp } { 46.8 bp } \selectfont
          \l__ustc_title_tl \par
        }
      \par
      \__ustc_title_page_bachelor_info:
    \end { titlepage }
  }

% 本科生的扉页信息栏
\cs_new:Npn \__ustc_title_page_bachelor_info:
  {
    \group_begin:
      \skip_horizontal:n { 10 bp }
      \heiti \fontsize { 16 bp } { 31.7 bp } \selectfont
      \dim_zero:N \tabcolsep
      \dim_set:Nn \arrayrulewidth { 0.5 pt }
      \begin { tabular } { p { 90 bp } c }
        作者姓名： & \makebox [ 238 bp ] { \l__ustc_author_tl } \\
        \cline { 2 - 2 }
        学 \qquad 号： & \makebox [ 238 bp ] { \l__ustc_student_id_tl } \\
        \cline { 2 - 2 }
        专 \qquad 业： & \makebox [ 238 bp ] { \l__ustc_discipline_tl } \\
        \cline { 2 - 2 }
        导 \qquad 师： &
          \makebox [ 238 bp ]
            { \clist_use:Nn \l__ustc_supervisor_clist { \quad } } \\
        \cline { 2 - 2 }
        完成时间： & \makebox [ 238 bp ] { \__ustc_format_date_zh_arabic: } \\
        \cline { 2 - 2 }
      \end { tabular }
      \par
    \group_end:
  }

% 重定义 `titlepage` 环境，不修改页码。
\RenewDocumentEnvironment { titlepage } { }
  {
    \cleardoublepage
    \if@twocolumn
      \@restonecoltrue
      \onecolumn
    \else
      \@restonecolfalse
      \newpage
    \fi
    \thispagestyle { empty }
  }
  {
    \if@restonecol
      \twocolumn
    \else
      \newpage
    \fi
    \bool_gset_true:N \g__ustc_title_page_bool
  }

% 添加 PDF 书签，在 `hyperref` 载入后才有效。
\cs_new:Npn \__ustc_pdf_bookmark:n #1 { }

\cs_new:Npn \__ustc_thesis_name:
  {
    \str_case:Vn \l__ustc_degree_str
      {
        { doctor }   { 博士 }
        { master }   { 硕士 }
        { bachelor } { 学士 }
      }
    学位论文
  }

\cs_new:Npn \__ustc_thesis_name_en:
  {
    \str_case:Vn \l__ustc_degree_str
      {
        { doctor }   { Doctoral~ }
        { master }   { Master's~ }
        { bachelor } { Bachelor's~ }
      }
    Dissertation
  }

\cs_new:Npn \__ustc_degree_type:
  {
    （
    \str_if_eq:VnTF \l__ustc_degree_type_str { academic }
      { 学术 }
      { 专业 }
    学位）
  }

\cs_new:Npn \__ustc_degree_type_en:
  {
    (
    \str_if_eq:VnTF \l__ustc_degree_type_str { academic }
      { Academic~ }
      { Professional~ }
    Degree)
  }

% 定义校徽颜色
%
% 推迟定义颜色以避免调用 `xcolor` 时的警告
\hook_gput_code:nnn { begindocument } { . }
  { \definecolor { ustcblue } { cmyk } { 1 , 0.8 , 0 , 0 } }

% 处理日期格式
\cs_new:Npn \__ustc_format_date_zh:
  {
    \tl_if_empty:NTF \l__ustc_date_text_tl
      {
        \exp_args:Ne \zhdigits { \int_use:N \l__ustc_year_int } 年
        \exp_args:Ne \zhnumber { \int_use:N \l__ustc_month_int } 月
        \exp_args:Ne \zhnumber { \int_use:N \l__ustc_day_int } 日
      }
      { \l__ustc_date_text_tl }
  }

% 处理日期格式
\cs_new:Npn \__ustc_format_date_en:
  {
    \tl_if_empty:NTF \l__ustc_date_text_tl
      {
        \int_use:N \l__ustc_year_int -
        \__ustc_pad_zero:N \l__ustc_month_int -
        \__ustc_pad_zero:N \l__ustc_day_int
      }
      { \l__ustc_date_text_tl }
  }

\cs_new:Npn \__ustc_pad_zero:N #1
  {
    \int_compare:nNnT { #1 } < { 10 }
      { 0 }
    \int_use:N #1
  }

\cs_new:Npn \__ustc_format_date_zh_arabic:
  {
    \int_use:N \l__ustc_year_int ~年~
    \int_use:N \l__ustc_month_int ~月~
    \int_use:N \l__ustc_day_int ~日
  }


% ## 原创性和使用授权声明

% 定义原创性和使用授权声明
\tl_new:N \l__ustc_originality_file_tl

\NewDocumentCommand \declarationoforiginality { O { } }
  {
    \tl_clear:N \l__ustc_originality_file_tl
    \keys_set:nn { ustc/originality } {#1}
    \tl_if_empty:NTF \l__ustc_originality_file_tl
      {
        \bool_if:NTF \l__ustc_degree_graduate_bool
          { \__ustc_declaration_of_originality_graduate: }
          { \__ustc_declaration_of_originality_bachelor: }
      }
      {
        \cleardoublepage
        \__ustc_pdf_bookmark:n { 原创性和使用授权声明 }
        \includepdf [ pagecommand = { \thispagestyle { empty } } ]
          { \l__ustc_originality_file_tl }
        \bool_gset_true:N \g__ustc_title_page_bool
      }
  }

\keys_define:nn { ustc/originality }
  {
    file .tl_set:N = \l__ustc_originality_file_tl ,
  }

\cs_new:Npn \__ustc_declaration_of_originality_graduate:
  {
    \begin { titlepage }
      \__ustc_pdf_bookmark:n { 原创性和使用授权声明 }
      \chapter * { 中国科学技术大学学位论文原创性声明 }
      \thispagestyle { empty }
      \__ustc_originality_graduate:
      \skip_vertical:n { 76 bp }
      \__ustc_authorization_graduate:
    \end { titlepage }
  }

% 原创性声明
\cs_new:Npn \__ustc_originality_graduate:
  {
    \group_begin:
      \__ustc_set_cjk_space:n { \c_zero_dim plus .1 pt minus .1 pt }
      \c__ustc_originality_graduate_tl \par
    \group_end:
    \skip_vertical:n { 38 bp }
    \noindent
    作者签名： \__ustc_underline:nn { 8 em } { } \skip_horizontal:n { 8 em }
    签字日期： \__ustc_underline:nn { 8 em } { } \par
  }

% 使用授权声明
\cs_new:Npn \__ustc_authorization_graduate:
  {
    \@makechapterhead { 中国科学技术大学学位论文使用授权声明 }
    \group_begin:
      \__ustc_set_cjk_space:n { \c_zero_dim plus .1 pt minus .1 pt }
      \c__ustc_authorization_tl \par
    \group_end:
    \skip_vertical:n { 12 bp }
    \str_if_eq:VnTF \l__ustc_secret_level_str { open }
      { \__ustc_checkbox: }
      { $\square$ }
    \skip_horizontal:n { .6 em } 公开
    \skip_horizontal:n { 3.5 em }
    \str_if_eq:VnTF \l__ustc_secret_level_str { open }
      { $\square$ }
      { \__ustc_checkbox: }
    \skip_horizontal:n { .6 em } 控阅
    （
    \__ustc_print_control_year:n { 1 } \skip_horizontal:n { 1.1 em }
    \__ustc_print_control_year:n { 2 } \skip_horizontal:n { 1.1 em }
    \__ustc_print_control_year:n { 3 } ）
    \par
    \skip_vertical:n { 29 bp }
    \noindent
    作者签名： \__ustc_underline:nn { 7.5 em } { }
    \skip_horizontal:n { 8.5 em }
    导师签名： \__ustc_underline:nn { 7.5 em } { } \par
    \skip_vertical:n { 12 bp }
    \noindent
    签字日期： \__ustc_underline:nn { 7.5 em } { }
    \skip_horizontal:n { 8.5 em }
    签字日期： \__ustc_underline:nn { 7.5 em } { } \par
    \bool_if:NT \l__ustc_reviewer_bool
      {
        \skip_vertical:n { 12 bp }
        \skip_horizontal:n { - 1 em }
        评审专家签名： \__ustc_underline:nn { 8 em } { }
        \skip_horizontal:n { 4.5 em }
        评审专家签名： \__ustc_underline:nn { 8 em } { } \par
      }
  }

\cs_new:Npn \__ustc_declaration_of_originality_bachelor:
  {
    \begin { titlepage }
      \__ustc_pdf_bookmark:n { 学术诚信承诺书 }
      \ctexset { chapter / beforeskip = 72 bp }
      \chapter * { 中国科学技术大学本科毕业论文学术诚信承诺书 }
      \thispagestyle { headings }
      \group_begin:
        \fontsize { 12 bp } { 20 bp } \selectfont
        \__ustc_set_cjk_space:n { \c_zero_dim plus .1 pt minus .1 pt }
        \c__ustc_originality_bachelor_tl \par
      \group_end:
      \skip_vertical:n { 38 bp }
      \group_begin:
        \raggedleft
        作者签名： \__ustc_underline:nn { 8 em } { } \par
        \skip_vertical:n { 16 bp }
        签字日期： \__ustc_underline:nn { 8 em } { } \par
      \group_end:
    \end { titlepage }
  }

% 研究生原创性声明内容
\tl_const:Nn \c__ustc_originality_graduate_tl
  {
    本人声明所呈交的学位论文，是本人在导师指导下进行研究工作所取得的成果。
    除已特别加以标注和致谢的地方外，论文中不包含任何他人已经发表或撰写过的研究成果。
    与我一同工作的同志对本研究所做的贡献均已在论文中作了明确的说明。
  }

% 研究生使用授权声明内容
\tl_const:Nn \c__ustc_authorization_tl
  {
    作为申请学位的条件之一，学位论文著作权拥有者授权中国科学技术大学拥有学位论文的部分使用权，
    即：学校有权按有关规定向国家有关部门或机构送交论文的复印件和电子版，允许论文被查阅和借阅，
    可以将学位论文编入《中国学位论文全文数据库》等有关数据库进行检索，
    可以采用影印、缩印或扫描等复制手段保存、汇编学位论文。
    本人提交的电子文档的内容和纸质论文的内容相一致，
    如因不符而引起的学术声誉损失由本人自负。\par
    控阅的学位论文在解除控阅后也遵守此规定。
  }

% 本科生声明内容
\tl_const:Nn \c__ustc_originality_bachelor_tl
  {
    本人郑重承诺：所呈交的本科毕业论文，是本人在导师指导下进行研究工作所取得的成果。
    除已特别加以标注和致谢的地方外，论文中不包含任何他人已经发表或撰写过的研究成果。
    与我一同工作的同志对本研究所做的贡献均已在论文中作了明确的说明。
    如出现侵犯他人知识产权的行为，由本人承担相应法律责任。
    本人承诺不存在抄袭、伪造、篡改、代写、买卖毕业论文(设计)等违纪行为。
  }

% 生成空的下划线
\cs_new:Npn \__ustc_underline:nn #1#2
  { \underline { \hbox_to_wd:nn {#1} { \hss #2 \hss } } }

\cs_new:Npn \__ustc_checkbox:
  {
    \makebox [ \c_zero_dim ] [ l ]
      {
        \raisebox { - 0.2 ex } { \skip_horizontal:n { 0.1 em } $ \checkmark $ }
      }
    $\square$
  }

% 控阅年限的勾选框，仅在选择了“控阅”时才可能勾选。
\cs_new:Npn \__ustc_print_control_year:n #1
  {
    \str_if_eq:VnTF \l__ustc_secret_level_str { open }
      { $\square$ }
      {
        \int_compare:nNnTF { \l__ustc_secret_year_int } = {#1}
          { \__ustc_checkbox: }
          { $\square$ }
      }
    \skip_horizontal:n { .1 em }
    #1 年
  }

% Deprecated commands
\NewDocumentCommand \statement { }
  { \declarationoforiginality }

\NewDocumentCommand \copyrightpage { }
  {
    \__ustc_deprecated:nnn { " \token_to_str:N \copyrightpage "~ command }
      { 2026-03-26 } { " \token_to_str:N \declarationoforiginality " }
    \declarationoforiginality
  }

\NewDocumentCommand \makestatement { }
  {
    \__ustc_deprecated:nnn { " \token_to_str:N \makestatement "~ command }
      { 2020-07-01 } { " \token_to_str:N \declarationoforiginality " }
    \declarationoforiginality
  }


% ## 使用人工智能工具声明

\str_new:N \l__ustc_ai_usage_purpose_str
\tl_new:N \l__ustc_ai_usage_file_tl

\NewDocumentCommand \declarationofaiusage { O { } }
  {
    \bool_if:NT \l__ustc_degree_graduate_bool
      {
        \str_set:Nn \l__ustc_ai_usage_purpose_str { none }
        \tl_clear:N \l__ustc_ai_usage_file_tl
        \keys_set:nn { ustc/ai-usage } {#1}
        \tl_if_empty:NTF \l__ustc_ai_usage_file_tl
          {
            \str_if_eq:VnTF \l__ustc_ai_usage_purpose_str { none }
              { \__ustc_declaration_of_ai_usage_none: }
              {
                \exp_args:NV \__ustc_declaration_of_ai_usage:n
                  \l__ustc_ai_usage_purpose_str
              }
          }
          {
            \cleardoublepage
            \str_if_eq:VnTF \l__ustc_ai_usage_purpose_str { none }
              { \__ustc_pdf_bookmark:n { 未使用人工智能工具声明 } }
              { \__ustc_pdf_bookmark:n { 使用人工智能工具声明  } }
            \includepdf [ pagecommand = { \thispagestyle { empty } } ]
              { \l__ustc_ai_usage_file_tl }
            \bool_gset_true:N \g__ustc_title_page_bool
          }
      }
  }

\keys_define:nn { ustc/ai-usage }
  {
    purpose .code:n =
      { \str_set:Nn \l__ustc_ai_usage_purpose_str {#1} } ,
    file .tl_set:N = \l__ustc_ai_usage_file_tl ,
  }

\cs_new:Npn \__ustc_set_cjk_space:n #1
  {
    \sys_if_engine_xetex:TF
      { \cs_set_protected:Npn \CJKglue { \skip_horizontal:n {#1} } }
      {
        \sys_if_engine_luatex:T
          { \ltjsetparameter { kanjiskip = {#1} } }
      }
  }

\cs_new:Npn \__ustc_declaration_of_ai_usage:n #1
  {
    \begin { titlepage }
      \__ustc_pdf_bookmark:n { 使用人工智能工具声明 }
      \chapter * { 研究生学位论文（实践成果报告）使用人工智能工具声明 }
      \thispagestyle { empty }
      本学位论文（实践成果报告）的研究与撰写过程，使用了生成式人工智能辅助工具。
      现按照要求披露如下：\par
      \skip_vertical:n { 12 bp }
      \group_begin:
        \__ustc_set_cjk_space:n { 0.25 bp }
        \textbf { 1. \enskip 使用人工智能工具的部分和用途 } \par
      \group_end:
      具体用途：
      \underline
        { \skip_horizontal:n { 1.75 em } #1 \skip_horizontal:n { 1.75 em } }
      （例如：文献检索、语言润色、数据处理等） \par
      \skip_vertical:n { 12 bp }
      \group_begin:
        \__ustc_set_cjk_space:n { 0.25 bp }
        \textbf { 2. \enskip 使用边界与责任说明 } \par
      \group_end:
      本学位论文（实践成果报告）的核心观点、研究设计、实验方案、论证过程均由本人独立完成；
      人工智能生成内容均经过本人人工审核、修改与验证，并对其内容负责。
      本人对论文全部内容的原创性、真实性、学术规范性承担全部责任，
      不存在由人工智能代写、伪造等学术不端行为。 \par
      \skip_vertical:n { 12 bp }
      \group_begin:
        \__ustc_set_cjk_space:n { 0.25 bp }
        \textbf { 3. \enskip 承诺 } \par
      \group_end:
      本人承诺人工智能工具在学位论文（实践成果报告）中的使用符合国家相关法律法规
      及学校具体细则要求，不存在不当使用行为，愿意接受审查与监督，并独立承担相应
      责任和后果。 \par
      \skip_vertical:n { 47 bp }
      \group_begin:
        \raggedleft
        \__ustc_set_cjk_space:n { .5 bp }
        作者签名： \skip_horizontal:n { 0.1 em }
        \__ustc_underline:nn { 5.8 em } { } \par
        日期： \skip_horizontal:n { .15 em }
        \__ustc_underline:nn { 2.15 em } { }
        \hbox:n { } 年
        \__ustc_underline:nn { 1.3 em } { }
        \hbox:n { } 月
        \__ustc_underline:nn { 1.3 em } { }
        \hbox:n { } 日 \par
      \group_end:
    \end { titlepage }
  }

\cs_new:Npn \__ustc_declaration_of_ai_usage_none:
  {
    \begin { titlepage }
      \__ustc_pdf_bookmark:n { 未使用人工智能工具声明 }
      \chapter * { 研究生学位论文（实践成果报告）未使用人工智能工具声明 }
      \thispagestyle { empty }
      \group_begin:
        \__ustc_set_cjk_space:n { \c_zero_dim plus 1 bp minus 1 bp }
        本学位论文（实践成果报告）的研究与撰写过程未使用任何生成式人工智能工具
        （指能够根据提示自动生成文本、代码、图表等内容的大模型及其衍生工具）。 \par
        \skip_vertical:n { 12 bp }
        所有内容均基于个人研究、文献阅读及实验数据完成，本人承诺符合学术诚信要求，
        论文中不存在任何人工智能辅助生成内容。
        违反本声明所产生的责任与后果，由本人独立承担。 \par
      \group_end:
      \skip_vertical:n { 47 bp }
      \group_begin:
        \raggedleft
        \__ustc_set_cjk_space:n { .5 bp }
        作者签名： \skip_horizontal:n { 0.1 em }
        \__ustc_underline:nn { 5.8 em } { } \par
        日期： \skip_horizontal:n { .15 em }
        \__ustc_underline:nn { 2.15 em } { }
        \hbox:n { } 年
        \__ustc_underline:nn { 1.3 em } { }
        \hbox:n { } 月
        \__ustc_underline:nn { 1.3 em } { }
        \hbox:n { } 日 \par
      \group_end:
    \end { titlepage }
  }

% ## 章节标题

% 研究生一般不建议使用三级节标题，不得使用三级以下节标题。
% 本科生允许至四级节标题。
\bool_if:NTF \l__ustc_degree_graduate_bool
  { \setcounter { secnumdepth } { 3 } }
  { \setcounter { secnumdepth } { 4 } }

% 用 `ctex` 的接口设置全部章节标题格式。
\ctexset
  {
    % 各章标题，例如：“第1章  引言”。
    % 序号采用阿拉伯数字，章序号与标题之间空一个汉字符，采用三号字，中文采用黑体，
    % 英文和数字采用 Arial 体，居中书写，单倍行距，段前 24 磅，段后 18 磅。
    % 由于 LaTeX 的排版方式与 Word 不同，为了效果与 Word 模板一致，
    % 将段前、段后分别修正为 7 bp 和 19 bp。
    chapter =
      {
        format      =
          { \centering \sffamily \fontsize { 16 bp } { 20.8 bp } \selectfont } ,
        nameformat  = { } ,
        titleformat = { } ,
        number      = \thechapter ,
        aftername   = \quad ,
        beforeskip  = 7 bp ,
        afterskip   = 19 bp ,
        lofskip     = \c_zero_skip ,
        lotskip     = \c_zero_skip ,
        % fixskip     = true ,
      } ,
    %
    % 一级节标题，例如：“2.1  实验方法”。
    % 节编号用阿拉伯数字表示，前边数字为上级章节的序号，后一数字为本节的顺序号。
    % 数字间用半角小数点“.”连接。节标题序号与标题名之间空一个汉字符（下同）。
    % 采用四号（14 pt）字，中文采用黑体，英文和数字采用 Arial 体，居左书写，
    % 固定行距 20 磅，段前 24 磅，段后 6 磅。
    section =
      {
        format     = \sffamily \fontsize { 14 bp } { 20 bp } \selectfont ,
        aftername  = \quad ,
        beforeskip = 24 bp ,
        afterskip  = 6 bp ,
      } ,
    %
    % 二级节标题，例如：“2.1.1  实验装置”。
    % 采用 13 pt 字居左书写，中文采用黑体，英文和数字采用 Arial 体，
    % 固定行距 20 磅，段前 12 磅，段后 6 磅。
    subsection =
      {
        format     = \sffamily \fontsize { 13 bp } { 20 bp } \selectfont ,
        aftername  = \quad ,
        beforeskip = 12 bp ,
        afterskip  = 6 bp ,
      } ,
    %
    % 三级节标题，例如：“2.1.1.1  实验结果”。
    % 采用小四号（12 pt）字，中文采用黑体，英文和数字采用 Arial 体，
    % 居左书写，固定行距 20 磅，段前 12 磅，段后 6 磅。
    subsubsection =
      {
        format     = \sffamily \fontsize { 12 bp } { 20 bp } \selectfont ,
        aftername  = \quad ,
        beforeskip = 12 bp ,
        afterskip  = 6 bp ,
      } ,
  }

\str_if_eq:VnT \l__ustc_degree_str { bachelor }
  {
    \bool_if:NF \l__ustc_main_language_chinese_bool
      { \ustcsetup { section-style = arabic } }
  }
\tl_put_right:Nn \l__ustc_main_language_hook_tl
  {
    \str_if_eq:VnT \l__ustc_degree_str { bachelor }
      {
        \bool_if:NF \l__ustc_main_language_chinese_bool
          { \ustcsetup { section-style = arabic } }
      }
  }

% 在研究生格式的基础上再设置本科生的章节标题格式。
\str_if_eq:VnT \l__ustc_degree_str { bachelor }
  {
    \setcounter { secnumdepth } { 4 }
    \ctexset
      {
        %
        % 论文的致谢、目录、摘要和参考文献等标题用小二号（18 bp）黑体字，居中，
        % 这通过 `\if@mainmatter` 区分。
        % 正文中的标题分章、节、段三级；章标题居中，节、段标题居左，
        % 分别用三号（16 bp）黑体、小三（15 bp）黑体、四号（14 bp）黑体。
        chapter =
          {
            format =
              {
                \centering \sffamily
                \if@mainmatter
                  \fontsize { 16 bp } { 29.33 bp } \selectfont
                \else
                  \fontsize { 18 bp } { 33 bp } \selectfont
                \fi
              } ,
          } ,
        section =
          {
            format =
              {
                \sffamily
                \fontsize { 15 bp } { 27.5 bp } \selectfont
              } ,
          } ,
        subsection =
          {
            format    = \sffamily \fontsize { 14 bp } { 25.67 bp } \selectfont ,
            indent    = \c_zero_dim ,
          } ,
        subsubsection =
          {
            format    = \normalsize ,
            number    = \arabic { subsubsection } ,
            aftername = . \enskip ,
            indent    = 1 em ,
          } ,
        paragraph =
          {
            format     = \normalsize ,
            number     = （ \arabic { paragraph } ） ,
            aftername  = { } ,
            indent     = 1 em ,
            beforeskip = \c_zero_skip ,
            afterskip  = \c_zero_skip ,
            runin      = false ,
          } ,
      }
  }

\cs_new_protected:Npn \__ustc_set_section_style:
  {
    \str_if_eq:VnT \l__ustc_degree_str { bachelor }
      {
        \bool_if:NTF \l__ustc_section_style_chinese_bool
          {
            \ctexset
              {
                chapter =
                  {
                    number = \chinese { chapter } ,
                  } ,
                section =
                  {
                    name   = { 第 , 节 } ,
                    number = \chinese { section } ,
                  } ,
                subsection =
                  {
                    number    = \chinese { subsection } ,
                    aftername = { 、 } ,
                  } ,
              }
          }
          {
            \ctexset
              {
                chapter =
                  {
                    number = \thechapter ,
                  } ,
                section =
                  {
                    name      = { } ,
                    number    = \thesection ,
                    aftername = \quad ,
                  } ,
                subsection =
                  {
                    number    = \thesubsection ,
                    aftername = \quad ,
                  } ,
              }
          }
      }
  }

\__ustc_set_section_style:

% 默认的 `\chapter*` 生成的章标题没有编号、不更改页眉，
% 也不添加进目录或 PDF 书签。
% 然而像摘要、目录、符符号和缩略语说明这样的章节，它们不需要编号、不加入目录，
% 但是需要修改页眉，并且加入 PDF 标签。
% 所以我们新定义 `\__ustc_chapter:w` 用于处理这些章节。
\NewDocumentCommand \__ustc_chapter:w { o m }
  {
    \if@openright
      \cleardoublepage
    \else
      \clearpage
    \fi
    \IfValueTF {#1}
      {
        \__ustc_pdf_bookmark:n {#1}
        \chaptermark {#1}
      }
      {
        \__ustc_pdf_bookmark:n {#2}
        \chaptermark {#2}
      }
    \chapter * {#2}
  }


% ## 创新性说明

\NewDocumentEnvironment { innovations } { +b }
  {
    \cleardoublepage
    \str_if_eq:VnT \l__ustc_degree_str { doctor }
      {
        \str_if_eq:VnTF \l__ustc_degree_type_str { academic }
          { \__ustc_chapter:w { 创新性说明 } }
          { \__ustc_chapter:w { 创新性及应用性说明 } }
        #1 \par
      }
    \bool_gset_true:N \g__ustc_title_page_bool
  }
  { }


% ## 摘要

% 中文摘要
\NewDocumentEnvironment { abstract } { }
  {
    \ustcsetup { language = chinese }
    \__ustc_chapter:w { 摘要 }
  }
  {
    % 关键词与摘要内容同页间隔一行。
    \par \null \par
    % “关键词：”本身加粗，左对齐，悬挂缩进4个字符。
    \dim_set:Nn \hangindent { 4 em }
    \noindent
    \textbf { 关键词： }
    % 每个关键词之间用分号间隔。
    \clist_if_empty:NTF \l__ustc_keywords_clist
      { \l__ustc_keywords_text_tl }
      { \clist_use:Nn \l__ustc_keywords_clist { ； } }
    \par
    \__ustc_reset_main_language:
  }

% 英文摘要
\NewDocumentEnvironment { abstract* } { }
  { \__ustc_abstract_en_begin: }
  { \__ustc_abstract_en_end: }

% 英文摘要的标题
\cs_new:Npn \__ustc_abstract_en_begin:
  {
    \ustcsetup { language = english }
    \bool_if:NTF \l__ustc_degree_graduate_bool
      { \__ustc_abstract_en_heading_graduate: }
      { \__ustc_abstract_en_heading_bachelor: }
    \ctexset { autoindent = 2 em }
  }

% 英文摘要中研究生的标题格式
\cs_new:Npn \__ustc_abstract_en_heading_graduate:
  {
    \group_begin:
      \ctexset
        {
          chapter =
            {
              format =
                {
                  \centering \sffamily \bfseries
                  \fontsize { 16 bp } { 18.4 bp } \selectfont
                } ,
              beforeskip = 9 bp ,
              afterskip  = 17 bp ,
            }
        }
      \__ustc_chapter:w { ABSTRACT }
    \group_end:
  }

% 英文摘要中本科生的标题格式
\cs_new:Npn \__ustc_abstract_en_heading_bachelor:
  {
    \group_begin:
      % 本科生的英文摘要使用小二号衬线体
      \ctexset
        {
          chapter / format =
            { \centering \fontsize { 18 bp } { 33 bp } \selectfont }
        }
      \__ustc_chapter:w { ABSTRACT }
    \group_end:
  }

% 英文摘要的关键词
\cs_new:Npn \__ustc_abstract_en_end:
  {
    % 英文关键词与摘要内容同页间隔一行，
    \par \null \par
    \group_begin:
      % “KEYWORDS:”本身大写加粗，左对齐，悬挂缩进 6.5 个字符，
      \dim_set:Nn \hangindent { 6.5 em }
      \noindent
      \bool_if:NTF \l__ustc_degree_graduate_bool
        { \textbf { KEYWORDS } : }
        { \textbf { Key~ Words: } }
      \space
      % 关键词之间用半角逗号加空一格间隔。
      \clist_if_empty:NTF \l__ustc_keywords_en_clist
        { \l__ustc_keywords_en_text_tl }
        {
          \bool_if:NTF \l__ustc_degree_graduate_bool
            { \clist_use:Nn \l__ustc_keywords_en_clist { ,~ } }
            { \clist_use:Nn \l__ustc_keywords_en_clist { ;~ } }
        }
      \par
    \group_end:
    \__ustc_reset_main_language:
  }

% Deprecated since 2020-07-01.
\NewDocumentEnvironment { enabstract } { }
  {
    \__ustc_deprecated:nnn { "enabsctract"~ environment } { 2020-07-01 }
      { "abstract*" }
    \begin { abstract* }
  }
  {
    \end { abstract* }
  }


% ## 目录

% 研究生规定目录另面起；
% 本科生规定从目录开始编页码，所以必须另页起。
\RenewDocumentCommand \tableofcontents { }
  {
    \str_if_eq:VnT \l__ustc_degree_str { bachelor }
      {
        \cleardoublepage
        \pagenumbering { arabic }
        \pagestyle { plain }
      }
    \__ustc_chapter:w { \contentsname }
    \@starttoc { toc }
  }

% 下面用 `titletoc` 宏包设置目录内容的格式。
% 先定义目录线：
\cs_new:Npn \__ustc_leaders:
  {
    \skip_horizontal:n { 2 bp }
    \titlerule * [ 4 bp ] { . }
    \skip_horizontal:n { 2 bp }
  }

\contentsmargin { \c_zero_dim }

% 目录中的章标题行采用小四号字，中文采用黑体，英文和数字采用 Arial 体，固定行距 20 磅，段前 6 磅，段后 0 磅；
% 其他内容采用宋体小四号字，英文和数字用 Times New Roman 体，行距 20 磅，段前、段后均为 0 磅。
% 章标题行居左书写，一级节标题行缩进 1 个汉字符，二级节标题行缩进 2 个汉字符。
% 带有序号的各级标题，其序号与题名之间均空一字符，行末右顶格。
\bool_if:NTF \l__ustc_degree_graduate_bool
  {
    \titlecontents { chapter }
      [ \c_zero_dim ] { \addvspace { 6 bp } \sffamily }
      { \contentspush { \thecontentslabel \quad } } { }
      { \rmfamily \__ustc_leaders: \thecontentspage }
    \titlecontents { section }
      [ 1 em ] { }
      { \contentspush { \thecontentslabel \quad } } { }
      { \__ustc_leaders: \thecontentspage }
    \titlecontents { subsection }
      [ 2 em ] { }
      { \contentspush { \thecontentslabel \quad } } { }
      { \__ustc_leaders: \thecontentspage }
  }
  {
    % 本科生
    % 小四宋体，固定行距 20 磅，段前、段后 0 磅；
    % 章标题左顶格并加粗，节标题 缩进 2 字符，段标题缩进 4 字符；
    % 行末右顶格。
    \titlecontents { chapter }
      [ \c_zero_dim ] { \bfseries }
      { \contentspush { \thecontentslabel \quad } } { }
      { \mdseries \__ustc_leaders: \thecontentspage }
    \titlecontents { section }
      [ 2 em ] { }
      { \contentspush { \thecontentslabel \quad } } { }
      { \__ustc_leaders: \thecontentspage }
    \titlecontents { subsection }
      [ 4 em ] { }
      {
        \contentspush
          {
            \thecontentslabel
            \bool_if:NTF \l__ustc_section_style_chinese_bool
              { 、 }
              { \quad }
          }
      } { }
      { \__ustc_leaders: \thecontentspage }
  }

% 插图和附表清单
\titlecontents { figure }
  [ \c_zero_dim ] { }
  { \contentspush { \figurename \nobreakspace \thecontentslabel \quad } } { }
  { \__ustc_leaders: \thecontentspage }

\titlecontents { table }
  [ \c_zero_dim ] { }
  { \contentspush { \tablename \nobreakspace \thecontentslabel \quad } } { }
  { \__ustc_leaders: \thecontentspage }

\RenewDocumentCommand \listoffigures { }
  {
    \__ustc_chapter:w { \listfigurename }
    \@starttoc { lof }
  }

\RenewDocumentCommand \listoftables { }
  {
    \__ustc_chapter:w { \listtablename }
    \@starttoc { lot }
  }

\NewDocumentCommand \listoffiguresandtables { }
  {
    \__ustc_chapter:w { \l__ustc_list_figure_table_name_tl }
    \@starttoc { lof }
    \@starttoc { lot }
  }


% ## 符号和缩略语说明

\NewDocumentEnvironment { notation } { }
  { \__ustc_chapter:w { \l__ustc_notation_name_tl } }
  { }

\cs_new_nopar:Npn \notationlabel #1 { #1 \hfil }

\NewDocumentEnvironment { notationlist } { m }
  {
    \list { }
      {
        \skip_zero:N \topsep
        \skip_zero:N \partopsep
        \skip_zero:N \itemsep
        \skip_zero:N \parsep
        \dim_set:Nn \leftmargin {#1}
        \dim_zero:N \labelsep
        \dim_set:Nn \labelwidth {#1}
        \cs_set_eq:NN \makelabel \notationlabel
      }
  }
  { \endlist }


% ## 正文

% `\sloppy` 可以减少“overfull boxes”。
\sloppy

% 禁止扩大段间距。
% 参见 [ustctug/ustcthesis#209](https://github.com/ustctug/ustcthesis/issues/209)。
\raggedbottom

% 正文文字段前 0磅，段后0磅。
\skip_zero:N \parskip

% 正文文字段落首行左缩进 2 个汉字符。
\ctexset { autoindent = 2 }

% 标题后的首段也要缩进。
\cs_set_eq:NN \@afterindentfalse \@afterindenttrue
\@afterindenttrue

% URL 的字体设为保持原样。
\urlstyle { same }

% 设置参考文献表的 URL 断行
% 参考 `biblatex` 的 `\biburlsetup`
% <https://github.com/plk/biblatex/blob/dev/tex/latex/biblatex/biblatex.def>
\mathchardef \UrlBigBreakPenalty = 100 \relax
\mathchardef \UrlBreakPenalty = 200 \relax

\int_new:N \l__ustc_url_num_penalty_int
\int_new:N \l__ustc_url_uc_penalty_int
\int_new:N \l__ustc_url_lc_penalty_int

\int_set:Nn \l__ustc_url_num_penalty_int { 250 }
\int_set:Nn \l__ustc_url_uc_penalty_int { 250 }
\int_set:Nn \l__ustc_url_lc_penalty_int { 250 }

\muskip_set:Nn \Urlmuskip { 0 mu plus 3 mu }

\cs_set_nopar:Npn \UrlBigBreaks { \do \: \do \- }
\cs_set_nopar:Npn \UrlBreaks
  {
    \do \. \do \@ \do \/ \do \\ \do \! \do \_ \do \| \do \; \do \> \do \]
    \do \) \do \} \do \, \do \? \do \' \do \+ \do \= \do \# \do \$ \do \&
    \do \* \do \^ \do \"
  }
\int_compare:nNnT { \l__ustc_url_num_penalty_int } > { 0 }
  {
    \clist_map_inline:nn
      { \1 , \2 , \3 , \4 , \5 , \6 , \7 , \8 , \9 , \0 }
      {
        \tl_put_right:Nn \UrlSpecials
          {
            \do #1
              {
                \mathchar `#1
                \mskip 0 mu \relax
                \penalty \l__ustc_url_num_penalty_int
              }
          }
      }
  }
\int_compare:nNnT { \l__ustc_url_uc_penalty_int } > { 0 }
  {
    \clist_map_inline:nn
      {
        \A , \B , \C , \D , \E , \F , \G , \H , \I , \J ,
        \K , \L , \M , \N , \O , \P , \Q , \R , \S , \T ,
        \U , \V , \W , \X , \Y , \Z
      }
      {
        \tl_put_right:Nn \UrlSpecials
          {
            \do #1
              {
                \mathchar `#1
                \mskip 0 mu \relax
                \penalty \l__ustc_url_uc_penalty_int
              }
          }
      }
  }
\int_compare:nNnT { \l__ustc_url_lc_penalty_int } > { 0 }
  {
    \clist_map_inline:nn
      {
        \a , \b , \c , \d , \e , \f , \g , \h , \i , \j ,
        \k , \l , \m , \n , \o , \p , \q , \r , \s , \t ,
        \u , \v , \w , \x , \y , \z
      }
      {
        \tl_put_right:Nn \UrlSpecials
          {
            \do #1
              {
                \mathchar `#1
                \mskip 0 mu \relax
                \penalty \l__ustc_url_lc_penalty_int
              }
          }
      }
  }
\cs_set_eq:NN \do \exp_not:N

% 脚注用带圈的数字：
\cs_set_nopar:Npn \thefootnote { \__ustc_circled:N \c@footnote }

\cs_new:Npn \__ustc_circled:N #1
  { \exp_args:Ne \symbol { \int_eval:n { #1 + "245F } } }

% LaTeX 默认脚注按章计数，即每章的开始才重置脚注计数器；我们修改为按页计数。
% 简单的 `\@addtoreset{footnote}{page}` 并不可靠
% （参见 <https://texfaq.org/FAQ-footnpp.html>），
% 所以我们使用 `footmisc` 宏包。

% 脚注线长为版心宽度的四分之一：
\cs_set_nopar:Npn \footnoterule
  {
    \kern - 3 \p@
    \hrule \@width .25 \textwidth
    \kern 2.6 \p@
  }

% 注文缩进两字：
\cs_set:Npn \@makefntext #1
  {
    \dim_set:Nn \parindent { 2 em }
    \noindent
    \hbox_to_wd:nn { 2 em } { \hss \@makefnmark } #1
  }


% ## 列表

% 调整列表中各项之间过大的间距。
\skip_zero:N \partopsep

\cs_new:Npn \__ustc_no_list_sep:
  {
    \skip_set:Nn \parsep  { \c_zero_dim \@plus .2 \p@ }
    \skip_set:Nn \topsep  { \c_zero_dim \@plus .2 \p@ }
    \skip_set:Nn \itemsep { \c_zero_dim \@plus .2 \p@ }
  }
\cs_set_nopar:Npn \@listi
  {
    \dim_set_eq:NN \leftmargin \leftmargini
    \__ustc_no_list_sep:
  }
\cs_set_eq:NN \@listI \@listi
\@listi

\cs_set_nopar:Npn \@listii
  {
    \dim_set_eq:NN \leftmargin \leftmarginii
    \dim_set:Nn \labelwidth { \leftmarginii - \labelsep }
    \__ustc_no_list_sep:
  }

\cs_set_nopar:Npn \@listiii
  {
    \dim_set_eq:NN \leftmargin \leftmarginiii
    \dim_set:Nn \labelwidth { \leftmarginiii - \labelsep }
    \__ustc_no_list_sep:
  }


% ## 浮动体

% 图题采用宋体，加粗，字号 11 pt，居中书写，单倍行距，段前6磅，段后0磅，
% 图序与图名之间空一个汉字符，

% 表题置于表的上方，采用宋体，加粗，字号11 pt，居中书写，单倍行距，段前6磅，段后0磅。
% 表序与表名之间空一个汉字符。

% 本科生：表格、插图标题用小四宋体。

% 使用 `caption` 宏包设置图、表的格式：
\DeclareCaptionFont { caption-title } { \__ustc_caption_title_font: }
\DeclareCaptionFont { caption } { \__ustc_caption_font: }

\cs_new:Npn \__ustc_caption_title_font:
  {
    \bool_if:NT \l__ustc_degree_graduate_bool
      { \bfseries }
    \__ustc_caption_font:
  }

\cs_new:Npn \__ustc_caption_font:
  {
    \bool_if:NTF \l__ustc_degree_graduate_bool
      {
        \bool_if:NTF \l__ustc_language_chinese_bool
          { \fontsize { 11 bp } { 14.3 bp } \selectfont }
          { \fontsize { 11 bp } { 12.65 bp } \selectfont }
      }
      { \normalsize }
  }

\captionsetup
  {
    justification  = centerlast ,
    font           = caption-title ,
    labelsep       = quad ,
    skip           = 6 bp ,
    figureposition = bottom ,
    tableposition  = top ,
  }

% 表单元格中的文字采用宋体，字号11pt，单倍行距，段前3磅，段后3磅。
% 对于中文，`\arraystretch` 需要设为 1 + (3 pt + 3 pt) / (11 pt * 1.3) ~= 1.42。
% 对于英文，`\arraystretch` 需要设为 1 + (3 pt + 3 pt) / (11 pt * 1.15) ~= 1.47。
%
% 本科生：表格内容用小四宋体或五号宋体选定某种样式后，全文应统一。
% Word 示例中为 1.5 倍行距，段前段后 0 磅。
% `\arraystretch` 需要设为 1。
\cs_new:Npn \__ustc_table_font:
  {
    \bool_if:NTF \l__ustc_degree_graduate_bool
      {
        \bool_if:NTF \l__ustc_language_chinese_bool
          {
            \fontsize { 11 bp } { 14.3 bp } \selectfont
            \cs_set_nopar:Npn \arraystretch { 1.42 }
          }
          {
            \fontsize { 11 bp } { 12.65 bp } \selectfont
            \cs_set_nopar:Npn \arraystretch { 1.47 }
          }
      }
      {
        \bool_if:NTF \l__ustc_language_chinese_bool
          {
            \fontsize { 10.5 bp } { 20.475 bp } \selectfont
            \cs_set_nopar:Npn \arraystretch { 1 }
          }
          {
            \fontsize { 10.5 bp } { 18.1125 bp } \selectfont
            \cs_set_nopar:Npn \arraystretch { 1 }
          }
      }
  }

% 设置表格的默认字号
\cs_set_nopar:Npn \@floatboxreset
  {
    \reset@font
    % \normalsize
    \__ustc_table_font:
    \@setminipage
  }

% 图注、表注使用 `\figurenote` 或 `\tablenote` 命令，与 `apa7.cls` 一致。
% 图注采用宋体 11 pt，单倍行距，段前6磅，段后0磅。
% 多个图注则须顺序编号，注序左缩进2字，与注文之间空一字符，续行悬挂缩进左对齐，两端对齐。
% \let\ustc@figure@note@font\ustc@caption@font

\cs_new:Npn \figurenote #1
  {
    \group_begin:
      \captionsetup
        {
          justification = justified ,
          font = caption ,
          margin = { 2 em , \c_zero_dim } ,
          oneside ,
        }
      \caption * {#1}
    \group_end:
  }
\cs_new_eq:NN \tablenote \figurenote

% 兼容旧版的 `\note` 命令。
\NewDocumentCommand \note { m }
  {
    \__ustc_deprecated:nnn { " \token_to_str:N \note "~ command }
      { 2025-01-05 }
      { " \token_to_str:N \figurenote "~ or~ " \token_to_str:N \tablenote " }
    \figurenote {#1}
  }

% 不宜将多个插图连续排版，插图与文字论述段落应穿插排版。

% 修改默认的浮动体描述符为 `htbp`。
% 根据 <https://texfaq.org/FAQ-floats> 的建议，不应删除 `p`。
\cs_set_nopar:Npn \fps@figure { htbp }
\cs_set_nopar:Npn \fps@table { htbp }

% LaTeX 对放置浮动体的要求比较强，这里按照 UK TeX FAQ 的建议
% （<https://texfaq.org/FAQ-floats>）对其适当放宽。
\cs_set:Npn \topfraction { .85 }  % .7
\cs_set:Npn \bottomfraction { .7 }  % .3
\cs_set:Npn \textfraction { .15 }  % .2
\cs_set:Npn \floatpagefraction { .66 }  % .5
\cs_set:Npn \dbltopfraction { .66 }  % .7
\cs_set:Npn \dblfloatpagefraction { .66 }  % .5
\setcounter { topnumber } { 9 }  % 2
\setcounter { bottomnumber } { 9 }  % 1
\setcounter { totalnumber } { 20 }  % 3
\setcounter { dbltopnumber } { 9 }  % 2

% 插图前后与文字段落之间须留有10磅空行。
% 插图如果不得不与其它插图或表格连续排版，则它们之间须留有20磅空行。
\skip_set:Nn \floatsep { 20 bp }
\skip_set:Nn \textfloatsep { 10 bp }
\skip_set:Nn \intextsep { 10 bp }

% 由于 LaTeX2e kernel 的问题，图表等浮动体与文字前后的距离不一致，需要进行 patch。
% 参考 [tuna/thuthesis/issues#614](https://github.com/tuna/thuthesis/issues/614)、
% <https://www.zhihu.com/question/46618031> 和
% <https://tex.stackexchange.com/a/40363/82731>。
\ctex_patch_cmd:Nnn \@addtocurcol
  { \vskip \intextsep }
  {
    \edef \save@first@penalty { \the \lastpenalty } \unpenalty
    \ifnum \lastpenalty = \@M  % hopefully the OR penalty
      \unpenalty
    \else
      \penalty \save@first@penalty \relax % put it back
    \fi
    \ifnum \outputpenalty < - \@Mii
      \addvspace \intextsep
      \vskip \parskip
    \else
      \addvspace \intextsep
    \fi
  }

\ctex_patch_cmd:Nnn \@addtocurcol
  { \vskip \intextsep \ifnum \outputpenalty < - \@Mii \vskip - \parskip \fi }
  {
    \ifnum \outputpenalty < - \@Mii
      \aftergroup \vskip \aftergroup \intextsep
      \aftergroup \nointerlineskip
    \else
      \vskip \intextsep
    \fi
  }

\ctex_patch_cmd:Nnn \@getpen { \@M } { \@Mi }


% ## 表达式

% 重定义 `\eqref`，使`式~\eqref` 这样的写法不产生额外的空格。
% \DeclareRobustCommand{\eqref}[1]{\textup{\tagform@{\ref{#1}}}}
\DeclareRobustCommand \eqref [ 1 ]
  {
    \bool_if:NT \l__ustc_language_chinese_bool
      {
        \bool_if:NT \l__ustc_eqn_paren_style_full_bool
          { \unskip }
      }
    \textup { \tagform@ { \ref {#1} } }
    \bool_if:NT \l__ustc_language_chinese_bool
      {
        \bool_if:NT \l__ustc_eqn_paren_style_full_bool
          { \ignorespaces }
      }
  }

% 修改 `amsmath` 的 `\tagform@`
% \def\tagform@#1{\maketag@@@{(\ignorespaces#1\unskip\@@italiccorr)}}
\cs_set_nopar:Npn \tagform@ #1
  {
    \bool_if:NTF \l__ustc_language_chinese_bool
      {
        \bool_if:NTF \l__ustc_eqn_paren_style_full_bool
          {
            % 防止中文左括号与前面文字的距离过窄
            \maketag@@@
              {
                \kern \c_zero_dim \relax
                （ \ignorespaces #1 \unskip \@@italiccorr ）
              }
          }
          { \maketag@@@ { ( \ignorespaces #1 \unskip \@@italiccorr ) } }
      }
      { \maketag@@@ { ( \ignorespaces #1 \unskip \@@italiccorr ) } }
  }


% ## 参考文献

% 参考文献内容部分五号字体，中文用宋体，英文用 Times New Roman 体，
% 固定行距 20 磅，段前 0 磅、段后 0 磅。
% 本科生依然是小四宋体。
\cs_new:Npn \__ustc_bib_font:
  {
    \bool_if:NTF \l__ustc_degree_graduate_bool
      { \fontsize { 10.5 bp } { 20 bp } \selectfont }
      { \normalsize }
  }

\cs_new:Npn \__ustc_bib_heading:n #1
  {
    \@mainmatterfalse
    \chapter {#1}
  }

\cs_new_eq:NN \__ustc_save_bib_style:n \bibliographystyle

\prop_const_from_keyval:Nn \c__ustc_bib_style_prop
  {
    ustcthesis-numerical = ustcthesis-numeric ,
    ustcthesis-bachelor = ustcthesis-numeric ,
  }

\cs_set_nopar:Npn \bibliographystyle #1
  {
    \prop_get:NnNTF \c__ustc_bib_style_prop {#1} \l_tmpa_tl
      {
        \file_if_exist:nTF { \l_tmpa_tl .bst }
          {
            \__ustc_deprecated:nnn { style~ name~ " #1 " } { 2026-03-30 }
              { " \l_tmpa_tl " }
            \exp_args:NV \__ustc_save_bib_style:n \l_tmpa_tl
          }
          { \__ustc_save_bib_style:n {#1} }
      }
      { \__ustc_save_bib_style:n {#1} }
  }

\clist_new:N \g__ustc_bib_files_clist

% `\str_set:Ne` was not available until 2023-06-05.
\cs_if_exist:NF \str_set:Ne
  { \cs_generate_variant:Nn \str_set:Nn  { Ne } }

\NewDocumentCommand \addbibresource { O { } m }
  {
    \tl_if_blank:nF {#1}
      { \msg_warning:nn { ustcthesis } { add-bib-arg-ignored } }
    \int_compare:nNnT { \clist_count:n {#2} } > { 1 }
      { \msg_error:nn { ustcthesis } { multi-bib-files } }
    \clist_map_inline:nn {#2}
      {
        \str_set:Ne \l_tmpa_str {##1}
        \str_set:Ne \l_tmpb_str { \str_range:Nnn \l_tmpa_str { -4 } { -1 } }
        \str_if_eq:VnTF \l_tmpb_str { .bib }
          {
            \str_set:Ne \l_tmpa_str { \str_range:Nnn \l_tmpa_str { 1 } { -5 } }
          }
          { \msg_warning:nn { ustcthesis } { bib-file-extension } }
        \clist_gput_right:NV \g__ustc_bib_files_clist \l_tmpa_str
      }
  }

\NewDocumentCommand \printbibliography { O { } }
  {
    \tl_if_blank:nF {#1}
      { \msg_warning:nn { ustcthesis } { print-bib-arg-ignored } }
    \exp_args:Ne \bibliography
      { \clist_use:Nn \g__ustc_bib_files_clist { , } }
  }

\msg_new:nnn { ustcthesis } { multi-bib-files }
  {
    The~ " \token_to_str:N \addbibresource "~ command~ accepts~ only~ one~
    .bib~ file.
  }

\msg_new:nnn { ustcthesis } { bib-file-extension }
  {
    The~ extension~ name~ ".bib"~ must~ be~ specified~ in~
    " \token_to_str:N \addbibresource "~ command.
  }

\msg_new:nnn { ustcthesis } { add-bib-arg-ignored }
  {
    The~ optional~ argument~ of~ " \token_to_str:N \addbibresource "~ is~
    ignored~ when~ used~ with~ BibTeX.
  }

\msg_new:nnn { ustcthesis } { print-bib-arg-ignored }
  {
    The~ optional~ argument~ of~ " \token_to_str:N \printbibliography "~ is~
    ignored~ when~ used~ with~ BibTeX.
  }


% ## 致谢

% 致谢环境。盲审版的内容为空。
\NewDocumentEnvironment { acknowledgments } { +b }
  {
    \@mainmatterfalse
    \chapter { \l__ustc_acknowledgments_name_tl }
    \bool_if:NF \l__ustc_review_bool
      {
        #1 \par
        \null \par
        \group_begin:
          \raggedleft
          \int_use:N \l__ustc_year_int ~年~
          \int_use:N \l__ustc_month_int ~月
          \bool_if:NT \l__ustc_degree_graduate_bool
            { \hspace * { 4 em } }
          \par
        \group_end:
      }
  }
  { }

% 兼容旧版本中“acknowledgements”的英式拼法。
\NewDocumentEnvironment { acknowledgements } { }
  { \begin { acknowledgments } }
  { \end { acknowledgments } }


% ## 科研成果

% 科研成果环境：
\NewDocumentEnvironment { achievements } { +b }
  {
    \bool_if:NT \l__ustc_degree_graduate_bool
      {
        \bool_if:NF \l__ustc_review_bool
          {
            \@mainmatterfalse
            \chapter { \l__ustc_achievements_name_tl }
            \fontsize { 12 bp } { 16 bp } \selectfont
            #1 \par
          }
      }
  }
  { }

% 盲审版的科研成果
\NewDocumentEnvironment { achievements* } { +b }
  {
    \bool_if:NT \l__ustc_degree_graduate_bool
      {
        \bool_if:NT \l__ustc_review_bool
          {
            \@mainmatterfalse
            \chapter { \l__ustc_achievements_name_tl }
            \fontsize { 12 bp } { 16 bp } \selectfont
            #1 \par
          }
      }
  }
  { }

% 兼容旧的接口
\NewDocumentEnvironment { publications } { }
  {
    \__ustc_deprecated:nnn { "publications"~ environment } { 2024-12-15 }
      { "achievements" }
    \begin { achievements }
  }
  { \end { achievements } }

\bool_new:N \g__ustc_first_achievement_list_bool
\bool_gset_true:N \g__ustc_first_achievement_list_bool

\NewDocumentEnvironment { theachievements } { O { 已发表论文 } }
  {
    \bool_if:NTF \g__ustc_first_achievement_list_bool
      { \skip_vertical:n { 1 bp } }
      { \skip_vertical:n { 19 bp } }
    \bool_gset_false:N \g__ustc_first_achievement_list_bool
    \noindent \textbf { #1 ： } \par
    \begin { achievementlist }
  }
  { \end { achievementlist } }

\newlist { achievementlist } { enumerate } { 1 }
\setlist [ achievementlist ]
  {
    topsep     = 3 bp ,
    partopsep  = \c_zero_skip ,
    itemsep    = \c_zero_skip ,
    parsep     = 3 bp ,
    leftmargin = 21 bp ,
    itemindent = \c_zero_skip ,
    labelsep   = \c_zero_skip ,
    labelwidth = 21 bp ,
    align      = left ,
    label      = [ \arabic* ] ,
  }



% ## 其他宏包的设置

% 这些宏包并非格式要求，但是为了方便同学们使用，在这里进行简单设置。

% 对冲突的宏包报错。
\cs_new:Npn \__ustc_package_conflict:nn #1#2
  {
    \__ustc_at_begin_package:nn {#1}
      {
        \__ustc_at_begin_package:nn {#2}
          { \msg_error:nnnn { ustcthesis } { package-conflict } {#1} {#2} }
      }
  }

\msg_new:nnn { ustcthesis } { package-conflict }
  { The~ "#2"~ package~ is~ incompatible~ with~ "#1". }

\__ustc_package_conflict:nn { biblatex } { bibunits }
\__ustc_package_conflict:nn { biblatex } { chapterbib }
\__ustc_package_conflict:nn { biblatex } { cite }
\__ustc_package_conflict:nn { biblatex } { multibib }
\__ustc_package_conflict:nn { biblatex } { natbib }

\__ustc_package_conflict:nn { bibunits } { biblatex }
\__ustc_package_conflict:nn { bibunits } { chapterbib }
\__ustc_package_conflict:nn { bibunits } { multibib }

\__ustc_package_conflict:nn { natbib } { biblatex }
\__ustc_package_conflict:nn { natbib } { cite }

\__ustc_package_conflict:nn { newtxmath } { amsfonts }
\__ustc_package_conflict:nn { newtxmath } { amssymb }
\__ustc_package_conflict:nn { newtxmath } { unicode-math }
\__ustc_package_conflict:nn { newtxmath } { upgreek }

\__ustc_package_conflict:nn { unicode-math } { amscd }
\__ustc_package_conflict:nn { unicode-math } { amsfonts }
\__ustc_package_conflict:nn { unicode-math } { amssymb }
\__ustc_package_conflict:nn { unicode-math } { bbm }
\__ustc_package_conflict:nn { unicode-math } { bm }
\__ustc_package_conflict:nn { unicode-math } { eucal }
\__ustc_package_conflict:nn { unicode-math } { eufrak }
\__ustc_package_conflict:nn { unicode-math } { mathrsfs }
\__ustc_package_conflict:nn { unicode-math } { newtxmath }
\__ustc_package_conflict:nn { unicode-math } { upgreek }


% ### `algorithm` 和 `algorithmic` 宏包

% 按章节编号。
\PassOptionsToPackage { chapter } { algorithm }

\__ustc_at_end_package:nn { algorithm }
  {
    \floatname { algorithm  } { \l__ustc_algorithm_name_tl }
    %
    % 设置算法环境的格式。
    \captionsetup [ algorithm ]
      {
        font = caption-title ,
        labelsep = quad ,
      }
    %
    % 设置算法清单的格式
    \cs_set:Npn \listalgorithmname { \l__ustc_list_algorithm_name_tl }
    \cs_set:Npn \listofalgorithms
      {
        \__ustc_chapter:w { \listalgorithmname }
        \@starttoc { loa }
      }
    \contentsuse { algorithm } { loa }
    \titlecontents { algorithm }
      [ \c_zero_skip ] { }
      {
        \contentspush
          { \l__ustc_algorithm_name_tl \nobreakspace \thecontentslabel \quad }
      } { }
      { \__ustc_leaders: \thecontentspage }
  }


% ### `algorithm2e` 宏包

% 按章节编号。
\PassOptionsToPackage { algochapter } { algorithm2e }

\__ustc_at_end_package:nn { algorithm2e }
  {
    \SetAlgorithmName { \l__ustc_algorithm_name_tl }
      { \l__ustc_algorithm_name_tl }
      { \l__ustc_list_algorithm_name_tl }
    %
    % 设置算法环境的格式。
    \SetAlFnt { \__ustc_table_font: }
    \SetAlCapSkip { 6 bp }
    \SetAlCapFnt { \__ustc_caption_title_font: }
    \SetAlCapNameFnt { \__ustc_caption_title_font: }
    \SetAlgoCaptionSeparator { \quad }
    % \newcommand{\algocf@captiontext}[2]{%
    %   \algocf@captionlayout{\AlCapSty{\AlCapFnt #1\algocf@typo\algocf@capseparator}\nobreakspace%
    %     \AlCapNameSty{\AlCapNameFnt{}#2\endgraf}}}% text of caption
    \cs_set:Npn \algocf@captiontext #1#2
      {
        \algocf@captionlayout
          {
            \AlCapSty { \AlCapFnt #1 }
            \algocf@typo \algocf@capseparator \nobreak
            \AlCapNameSty { \AlCapNameFnt { } #2 \endgraf }
          }
      }  % text of caption
    %
    % 设置算法清单的格式
    \cs_set:Npn \listofalgocfs
      {
        \__ustc_chapter:w { \listalgorithmcfname }
        \@starttoc { loa }
      }
    \contentsuse { algocf } { loa }
    \titlecontents { algocf }
      [ \c_zero_skip ] { }
      {
        \contentspush
          { \l__ustc_algorithm_name_tl \nobreakspace \thecontentslabel \quad }
      } { }
      { \__ustc_leaders: \thecontentspage }
  }


% ### `amsthm` 宏包

% `amsthm` 需要在 `newtx` 前载入，参考 `newtx` 的文档。
\__ustc_at_begin_package:nn { amsthm }
  {
    \IfPackageLoadedTF { newtxmath }
      { \msg_error:nn { ustcthesis } { amsthm-after-newtxmath } }
      { }
  }

\msg_new:nnn { ustcthesis } { amsthm-after-newtxmath }
  { The~ "amsthm"~ package~ should~ be~ loaded~ before~ setting~ "newtxmath". }

\__ustc_at_end_package:nn { amsthm }
  {
    \newtheoremstyle { ustc }
      { } { }
      { } { 2 em }
      { \bfseries } { }
      { 1 em } { }
    \theoremstyle { ustc }
    % 定义新的定理
    \tl_new:N \l__ustc_assertion_name_tl
    \tl_new:N \l__ustc_assumption_name_tl
    \tl_new:N \l__ustc_axiom_name_tl
    \tl_new:N \l__ustc_corollary_name_tl
    \tl_new:N \l__ustc_definition_name_tl
    \tl_new:N \l__ustc_example_name_tl
    \tl_new:N \l__ustc_lemma_name_tl
    \tl_new:N \l__ustc_proof_name_tl
    \tl_new:N \l__ustc_proposition_name_tl
    \tl_new:N \l__ustc_remark_name_tl
    \tl_new:N \l__ustc_theorem_name_tl
    \bool_if:NTF \l__ustc_language_chinese_bool
      {
        \tl_set:Nn \l__ustc_assertion_name_tl { 断言 }
        \tl_set:Nn \l__ustc_assumption_name_tl { 假设 }
        \tl_set:Nn \l__ustc_axiom_name_tl { 公理 }
        \tl_set:Nn \l__ustc_corollary_name_tl { 推论 }
        \tl_set:Nn \l__ustc_definition_name_tl { 定义 }
        \tl_set:Nn \l__ustc_example_name_tl { 例 }
        \tl_set:Nn \l__ustc_lemma_name_tl { 引理 }
        \tl_set:Nn \l__ustc_proof_name_tl { 证明 }
        \tl_set:Nn \l__ustc_proposition_name_tl { 命题 }
        \tl_set:Nn \l__ustc_remark_name_tl { 注 }
        \tl_set:Nn \l__ustc_theorem_name_tl { 定理 }
      }
      {
        \tl_set:Nn \l__ustc_assertion_name_tl { Assertion }
        \tl_set:Nn \l__ustc_assumption_name_tl { Assumption }
        \tl_set:Nn \l__ustc_axiom_name_tl { Axiom }
        \tl_set:Nn \l__ustc_corollary_name_tl { Corollary }
        \tl_set:Nn \l__ustc_definition_name_tl { Definition }
        \tl_set:Nn \l__ustc_example_name_tl { Example }
        \tl_set:Nn \l__ustc_lemma_name_tl { Lemma }
        \tl_set:Nn \l__ustc_proof_name_tl { Proof }
        \tl_set:Nn \l__ustc_proposition_name_tl { Proposition }
        \tl_set:Nn \l__ustc_remark_name_tl { Remark }
        \tl_set:Nn \l__ustc_theorem_name_tl { Theorem }
      }
    \newtheorem { theorem }                 { \l__ustc_theorem_name_tl }
      [ chapter ]
    \newtheorem { assertion }   [ theorem ] { \l__ustc_assertion_name_tl }
    \newtheorem { axiom }       [ theorem ] { \l__ustc_axiom_name_tl }
    \newtheorem { corollary }   [ theorem ] { \l__ustc_corollary_name_tl }
    \newtheorem { lemma }       [ theorem ] { \l__ustc_lemma_name_tl }
    \newtheorem { proposition } [ theorem ] { \l__ustc_proposition_name_tl }
    \newtheorem { assumption }              { \l__ustc_assumption_name_tl }
      [ chapter ]
    \newtheorem { definition }              { \l__ustc_definition_name_tl }
      [ chapter ]
    \newtheorem { example }                 { \l__ustc_example_name_tl }
      [ chapter ]
    \newtheorem* { remark }                 { \l__ustc_remark_name_tl }
    % `amsthm` 单独定义了 proof 环境，这里重新定义以满足格式要求。
    % 原本模仿 `amsthm` 写成 `\item[\hskip\labelsep\hskip2em #1\hskip1em]`，
    % 但是却会多出一些间隙。
    \RenewDocumentEnvironment { proof } { O { \l__ustc_proof_name_tl } }
      {
        \par
        \pushQED { \qed }
        \normalfont \topsep 6 \p@ \@plus 6 \p@ \relax
        \dim_set:Nn \labelsep { 1 em }
        \trivlist
        \item
          [
            \skip_horizontal:n { \labelsep }
            % \itshape
            \sffamily
            % #1\@addpunct{.}
            #1
          ]
        \ignorespaces
      }
      { \popQED \endtrivlist \@endpefalse }
    \cs_set:Npn \qedsymbol { \__ustc_qed: }
  }


% ### `biblatex` 宏包

\__ustc_at_begin_package:nn { biblatex }
  {
    \cs_undefine:N \addbibresource
    \cs_undefine:N \printbibliography
    %
    % `style=ustcthesis-bachelor` 已过时，
    \IfPackageLoadedWithOptionsTF { biblatex } { style=ustcthesis-bachelor }
      {
        \__ustc_deprecated:nnn { biblatex~ style~ "ustcthesis-bachelor" }
          { 2026-06-17 } { "style=ustcthesis-numeric" }
        \PassOptionsToPackage { style = ustcthesis-numeric } { biblatex }
      }
      { }
    %
    % `citestyle=ustcthesis-inline` 已过时，
    % 改为 `citestyle=ustcthesis-numeric, inline=true`
    \IfPackageLoadedWithOptionsTF { biblatex } { citestyle=ustcthesis-inline }
      {
        \__ustc_deprecated:nnn { citestyle~ "ustcthesis-inline" }
          { 2026-03-30 } { "style=ustcthesis-numeric,~ inline=true" }
        \PassOptionsToPackage { citestyle = ustcthesis-numeric, inline = true }
          { biblatex }
      }
      { }
  }

\__ustc_at_end_package:nn { biblatex }
  {
    \cs_set_nopar:Npn \bibfont { \__ustc_bib_font: }
    \skip_set:Nn \bibhang { 21 bp }
    \skip_set:Nn \bibitemsep { \c_zero_dim plus .2 pt }
    \defbibheading { bibliography } [ \l__ustc_bib_name_tl ]
      { \__ustc_bib_heading:n {#1} }
    \cs_if_exist:NF \inlinecite
      { \newrobustcmd * { \inlinecite } { \parencite } }
    %
    \setcounter { biburlnumpenalty } { 250 }
    \setcounter { biburlucpenalty } { 250 }
    \setcounter { biburllcpenalty } { 250 }
  }


% ### `bicaption` 宏包

% 若有英文图题，另起一行置于中文图题下方。
\__ustc_at_begin_package:nn { bicaption }
  { \str_set_eq:NN \captionmainlanguage \l__ustc_main_language_str }

\__ustc_at_end_package:nn { bicaption }
  {
    \captionsetup [ bi-first ] { lang = chinese }
    \captionsetup [ bi-second ]
      {
        lang = english ,
        list = off ,
      }
    \cs_set_nopar:Npn \selectcaptionlanguage #1#2
      { \ustcsetup { language = #2 } }
  }


% ### `chapterbib` 宏包

\__ustc_at_begin_package:nn { chapterbib }
  {
    \msg_new:nnn { ustcthesis } { chapterbib-sectionbib-conflict }
      {
        The~ "sectionbib"~ option~ of~ "chapterbib"~ will~ not~ work~
        when~ natbib~ is~ also~ loaded.
      }
    \IfPackageLoadedWithOptionsTF { chapterbib } { sectionbib }
      { \msg_error:nn { ustcthesis } { chapterbib-sectionbib-conflict } }
      { }
  }

\__ustc_at_end_package:nn { chapterbib }
  {
    \IfPackageLoadedTF { natbib }
      { \cs_set:Npn \bibsection { \__ustc_bib_heading_section: } }
      { }
  }


% ### `hyperref` 宏包

\__ustc_at_end_package:nn { hyperref }
  {
    \hypersetup
      {
        bookmarksnumbered  = true ,
        bookmarksopen      = true ,
        bookmarksopenlevel = 1 ,
        linktoc            = all ,
        unicode            = true ,
        psdextra           = true ,
      }
    %
    % 如果为 `output=electronic` 样式，设置 hyperlink 颜色
    \bool_if:NTF \l__ustc_output_electronic_bool
      { \hypersetup { colorlinks = true } }
      { \hypersetup { hidelinks } }
    %
    % 填写 PDF 元信息。
    \hook_gput_code:nnn { begindocument } { . }
      {
        \bool_if:NTF \l__ustc_main_language_chinese_bool
          { \hypersetup { pdftitle  = \l__ustc_title_tl } }
          { \hypersetup { pdftitle  = \l__ustc_title_en_tl } }
        \bool_if:NF \l__ustc_review_bool
          { \hypersetup { pdfauthor = \l__ustc_author_tl } }
      }
    %
    % 添加 PDF 书签
    %
    \int_new:N \g__ustc_bookmark_int
    \cs_set:Npn \__ustc_pdf_bookmark:n #1
      {
        \phantomsection
        \int_gincr:N \g__ustc_bookmark_int
        \pdfbookmark [ 0 ] {#1}
          { ustcchapter. \int_use:N \g__ustc_bookmark_int }
      }
    %
    % 在 PDF 字符串中去掉换行，以减少 `hyperref` 的警告信息。
    \pdfstringdefDisableCommands
      {
        \cs_set_eq:NN \\ \@empty
        \cs_set_eq:NN \hspace \@gobble
        \cs_set_eq:NN \quad \space
        \cs_set_eq:NN \enspace \space
      }
  }
%
% 设置中文的 `\autoref`。
% 参考 <https://tex.stackexchange.com/a/66150/82731>。
\char_set_catcode_active:n { 126 }  % Make `~` active
\__ustc_at_end_package:nn { hyperref }
  {
    \cs_new:Npn \__ustc_set_hyperref_autoref_names:
      {
        \bool_if:NTF \l__ustc_language_chinese_bool
          { \__ustc_set_hyperref_autoref_names_zh: }
          { \__ustc_set_hyperref_autoref_names_en: }
      }
    \cs_new:Npn \__ustc_set_hyperref_autoref_names_zh:
      {
        \cs_set_nopar:Npn \equationautorefname ~ ##1 \null
          {
            \bool_if:NTF \l__ustc_eqn_paren_style_full_bool
              { 公式 \nobreak \tagform@ {##1} \null }
              { 公式 \nobreakspace \tagform@ {##1} \null }
          }
        \cs_set_nopar:Npn \footnoteautorefname { 脚注 }
        \cs_set_nopar:Npn \itemautorefname ~ ##1 \null
          { 第 \nobreakspace ##1 \space 项 \null }
        \cs_set_nopar:Npn \figureautorefname { 图 }
        \cs_set_nopar:Npn \tableautorefname { 表 }
        \cs_set_nopar:Npn \partautorefname ~ ##1 \null
          { 第 \nobreakspace ##1 \space 部分 \null }
        \cs_set_nopar:Npn \appendixautorefname { 附录 }
        \cs_set_nopar:Npn \chapterautorefname ~ ##1 \null
          { 第 \nobreakspace ##1 \space 章 \null }
        \cs_set_nopar:Npn \sectionautorefname ~ ##1 \null
          { 第 \nobreakspace ##1 \space 节 \null }
        \cs_set_nopar:Npn \subsectionautorefname ~ ##1 \null
          { 第 \nobreakspace ##1 \space 节 \null }
        \cs_set_nopar:Npn \subsubsectionautorefname ~ ##1 \null
          { 第 \nobreakspace ##1 \space 节 \null }
        \cs_set_nopar:Npn \paragraphautorefname ~ ##1 \null
          { 第 \nobreakspace ##1 \space 段 \null }
        \cs_set_nopar:Npn \subparagraphautorefname ~ ##1 \null
          { 第 \nobreakspace ##1 \space 段 \null }
        \cs_set_nopar:Npn \FancyVerbLineautorefname ~ ##1 \null
          { 第 \nobreakspace ##1 \space 行 \null }
        \cs_set_nopar:Npn \theoremautorefname { 定理 }
        \cs_set_nopar:Npn \HyRef@autopageref ##1
          {
            \hyperref [ {##1} ]
              { 第 \nobreakspace \pageref * { ##1 } \space 页 }
          }
      }
    \cs_new:Npn \__ustc_set_hyperref_autoref_names_en:
      {
        \cs_set_nopar:Npn \equationautorefname ~ ##1 \null
          { Equation \nobreakspace \tagform@ {##1} \null }
        \cs_set_nopar:Npn \footnoteautorefname { footnote }
        \cs_set_nopar:Npn \itemautorefname { item }
        \cs_set_nopar:Npn \figureautorefname { Figure }
        \cs_set_nopar:Npn \tableautorefname { Table }
        \cs_set_nopar:Npn \partautorefname { Part }
        \cs_set_nopar:Npn \appendixautorefname { Appendix }
        \cs_set_nopar:Npn \chapterautorefname { chapter }
        \cs_set_nopar:Npn \sectionautorefname { section }
        \cs_set_nopar:Npn \subsectionautorefname { subsection }
        \cs_set_nopar:Npn \subsubsectionautorefname { subsubsection }
        \cs_set_nopar:Npn \paragraphautorefname { paragraph }
        \cs_set_nopar:Npn \subparagraphautorefname { subparagraph }
        \cs_set_nopar:Npn \FancyVerbLineautorefname { line }
        \cs_set_nopar:Npn \theoremautorefname { Theorem }
        \cs_set_nopar:Npn \HyRef@autopageref ##1
          {
            \hyperref [ { ##1 } ]
              { \HyRef@autopagerefname \pageref * {##1} }
          }
      }
  }
\char_set_catcode_space:n { 126 }  % Restore `~` to space in LaTeX3
\__ustc_at_end_package:nn { hyperref }
  {
    \__ustc_set_hyperref_autoref_names:
    \tl_put_right:Nn \l__ustc_language_hook_tl
      { \__ustc_set_hyperref_autoref_names: }
    %
    % 本科生需要在 `\tableofcontents` 处切换 `\pagenumbering`，
    % 在使用了 notoccite 后会导致 PDF 书签的页码有误（#293），
    % 所以需要补充 <https://tex.stackexchange.com/a/593839/82731> 的 patch。
    % LuaTeX 不需要这个 patch。
    \sys_if_engine_xetex:T
      {
        \cs_set_nopar:Npn \HyPL@StorePageLabel #1
          {
            \group_begin:
              % `\exp_args:NNe`: Make compatible with TeX Live 2022
              \exp_args:NNe \cs_set_nopar:Npn \Hy@tempa
                { \the \Hy@abspage << #1 >> }
              \immediate \write \@mainaux
                { \token_to_str:N \HyPL@Entry { \Hy@tempa } }
            \group_end:
          }
      }
  }


% ### `longtable` 宏包

% 对 `longtable` 跨页表格进行相同的设置。
\__ustc_at_end_package:nn { longtable }
  {
    \AtBeginEnvironment { longtable }
      {
        \dim_compare:nNnTF { \f@size pt } > { 11 bp }
          { \__ustc_table_font: }
      }
  }


% ### `mathtools` 宏包

% `mathtools` 会修改 `unicode-math` 的 `\underbrace` 和 `\overbrace`，
% 需要还原为 `\LaTeXunderbrace` 和 `\LaTeXoverbrace`，
% 参考 <https://tex.stackexchange.com/q/521394/82731>。
%
% `mathtools` 的 `showonlyrefs` 选项修改了 `\eqref`，
% 需要重新处理括号与前后文字的空白。
% 见 <https://github.com/tuna/thuthesis/issues/1043>。
\__ustc_at_end_package:nn { mathtools }
  {
    \IfPackageLoadedTF { unicode-math }
      {
        \cs_set_eq:NN \underbrace \LaTeXunderbrace
        \cs_set_eq:NN \overbrace \LaTeXoverbrace
      }
      { }
    \cs_set_protected_nopar:Npn \MT_extended_eqref:n #1
      {
        \bool_if:NT \l__ustc_language_chinese_bool
          {
            \bool_if:NT \l__ustc_eqn_paren_style_full_bool
              { \unskip }
          }
        \protected@write \@auxout { } { \string \MT@newlabel {#1} }
        \textup { \let \df@label \@empty \MT_prev_tagform:n { \ref {#1} } }
        \bool_if:NT \l__ustc_language_chinese_bool
          {
            \bool_if:NT \l__ustc_eqn_paren_style_full_bool
              { \ignorespaces }
          }
      }
  }


% ### `natbib` 宏包

\PassOptionsToPackage { compress } { natbib }

\__ustc_at_end_package:nn { natbib }
  {
    % 控制正文引用标注的符号全角/半角
    \newif \ifustc@cite@punct@full
    \bool_if:NTF \l__ustc_language_chinese_bool
      { \ustc@cite@punct@fulltrue }
      { \ustc@cite@punct@fullfalse }
    \tl_put_right:Nn \l__ustc_language_hook_tl
      {
        \bool_if:NTF \l__ustc_language_chinese_bool
          { \ustc@cite@punct@fulltrue }
          { \ustc@cite@punct@fullfalse }
      }
    % 默认使用顺序编码制
    \NAT@numberstrue
    \NAT@supertrue
    \cs_gset_nopar:Npn \NAT@open { [ }
    \cs_gset_nopar:Npn \NAT@close { ] }
    \cs_gset_nopar:Npn \NAT@sep { , }
    \cs_gset_nopar:Npn \NAT@aysep { , }
    \cs_gset_nopar:Npn \NAT@yrsep { \textsuperscript { , } }
    %
    % 定义几种引用文献的标注样式。
    \cs_new:Npn \bibstyle@super
      {
        \bibpunct { [ } { ] } { , } { s } { , } { \textsuperscript { , } }
        \cs_gset_nopar:Npn \NAT@spacechar { \  }
      }
    \cs_new:Npn \bibstyle@inline
      {
        \bibpunct { [ } { ] } { , } { n } { , } { , }
        \cs_gset_nopar:Npn \NAT@spacechar { \  }
      }
    \cs_new:Npn \bibstyle@authoryear
      {
        \bibpunct
          % `\NAT@cmt`: The delimiter preceding a post-note
          [ \ifustc@cite@punct@full ， \else ,~ \fi ]
          { \ifustc@cite@punct@full （ \else ( \fi }
          { \ifustc@cite@punct@full ） \else ) \fi }
          % `\NAT@sep`: The delimiter between multiple cites
          { \ifustc@cite@punct@full ； \else ; \fi }
          { a }
          % `\NAT@aysep`: The delimiter between author and year
          { \ifustc@cite@punct@full ， \else , \fi }
          % `\NAT@yrsep`: The delimiter between years with same author
          { \ifustc@cite@punct@full ， \else , \fi }
        \cs_gset_nopar:Npn \NAT@spacechar
          { \ifustc@cite@punct@full \else \  \fi }
      }
    \cs_new:cpn { bibstyle@author-year } { \bibstyle@authoryear }
    %
    % 几种引用样式，与 `bst` 文件名保持一致，
    % 这样在使用 `\bibliographystyle` 选择参考文献表的样式时也会设置对应的引用样式。
    \cs_new:cpn { bibstyle@ustcthesis-numeric } { \bibstyle@super }
    \cs_new:cpn { bibstyle@ustcthesis-authoryear } { \bibstyle@authoryear }
    % 兼容过时的样式名称
    \cs_new:cpn { bibstyle@ustcthesis-numerical } { \bibstyle@super }
    \cs_new:cpn { bibstyle@ustcthesis-bachelor } { \bibstyle@super }
    %
    % 如果载入 `natbib` 前设置了 `cite-style`，这里先进行配置。
    % https://github.com/ustctug/ustcthesis/issues/327
    \str_if_empty:NF \l__ustc_cite_style_str
      { \citestyle { \l__ustc_cite_style_str } }
    %
    % 定义接口 cite-style 切换引用样式。
    \tl_put_right:Nn \l__ustc_cite_style_hook_tl
      { \citestyle { \l__ustc_cite_style_str } }
    %
    % 如果文献序号作为叙述文字的一部分，需要临时将文献序号与正文平排
    \DeclareRobustCommand \parencite
      {
        \begingroup
        \NAT@swatrue
        \cs_set_eq:NN \NAT@ctype \z@
        \NAT@partrue
        \NAT@superfalse
        \cs_set_eq:NN \NAT@mbox \mbox
        \cs_set_eq:NN \@cite \NAT@citenum
        \cs_set_eq:NN \NAT@space \NAT@spacechar
        \cs_set_eq:NN \NAT@super@kern \relax
        \@ifstar
          { \NAT@fulltrue \NAT@citetp }
          { \NAT@fullfalse \NAT@citetp }
      }
    %
    % 兼容 RevTeX 的 `\onlinecite` 命令。
    \DeclareRobustCommand \onlinecite
      {
        \begingroup
        \NAT@swatrue
        \cs_set_eq:NN \NAT@ctype \z@
        \NAT@partrue
        \NAT@superfalse
        \cs_set_eq:NN \NAT@mbox \mbox
        \cs_set_eq:NN \@cite \NAT@citenum
        \cs_set_eq:NN \NAT@space \NAT@spacechar
        \cs_set_eq:NN \NAT@super@kern \relax
        \@ifstar
          { \NAT@fulltrue \NAT@citetp }
          { \NAT@fullfalse \NAT@citetp }
      }
    %
    \DeclareRobustCommand \inlinecite
      {
        \begingroup
        \NAT@swatrue
        \cs_set_eq:NN \NAT@ctype \z@
        \NAT@partrue
        \NAT@superfalse
        \cs_set_eq:NN \NAT@mbox \mbox
        \cs_set_eq:NN \@cite \NAT@citenum
        \cs_set_eq:NN \NAT@space \NAT@spacechar
        \cs_set_eq:NN \NAT@super@kern \relax
        \@ifstar
          { \NAT@fulltrue \NAT@citetp }
          { \NAT@fullfalse \NAT@citetp }
      }
    %
    \cs_set:Npn \bibfont { \__ustc_bib_font: }
    \skip_set:Nn \bibsep { \c_zero_dim plus .2 pt }
    % 参考文献表的编号居左。
    \cs_set_nopar:Npn \@biblabel #1 { [ #1 ] \hfill }
    % 顺序编码制采用悬挂格式，将序号悬挂在外。
    % 示例中悬挂缩进 2.5 字符。
    \cs_set:Npn \NAT@bibsetnum #1
      {
        % \settowidth\labelwidth{\@biblabel{#1}}%
        % \setlength{\leftmargin}{\labelwidth}%
        % \addtolength{\leftmargin}{\labelsep}%
        \dim_set:Nn \leftmargin { 2.5 em }
        \dim_zero:N \itemindent
        \dim_zero:N \labelsep
        \dim_set:Nn \labelwidth { 2.5 em }
        \skip_set_eq:NN \itemsep \bibsep
        \skip_zero:N \parsep
        \ifNAT@openbib
          \dim_add:Nn \leftmargin { \bibindent }
          \dim_set:Nn \itemindent { - \bibindent }
          \dim_set_eq:NN \listparindent \itemindent
          \skip_zero:N \parsep
        \fi
      }
    % 著者-出版年制悬挂缩进 2 字。注意这个宽度是加载时设置的，不能使用 em。
    \skip_set:Nn \bibhang { 21 bp }
    %
    \cs_new_nopar:Npn \bibrangedash { - }
    \cs_new_nopar:Npn \multiciterangedelim { \bibrangedash }
    %
    % 将 super 式 `\citep` 引用的页码置于括号外。
    \cs_set:Npn \NAT@citesuper #1#2#3
      {
        \ifNAT@swa
          \if * #2 * \else
            #2 \NAT@spacechar
          \fi
          % \unskip\kern\p@\textsuperscript{\NAT@@open#1\NAT@@close}%
          %  \if*#3*\else\NAT@spacechar#3\fi\else #1\fi\endgroup}
          \unskip \kern \p@
          \textsuperscript
            {
              \NAT@@open #1 \NAT@@close
              \if * #3 * \else #3 \fi
            }
        \else
          #1
        \fi
        \endgroup
      }
    %
    % 将 numbers 式 `\citep` 引用的页码置于括号外并改为上标。
    \cs_set:Npn \NAT@citenum #1#2#3
      {
        \ifNAT@swa
          \NAT@@open
          \if * #2 * \else
            #2 \NAT@spacechar
          \fi
          % #1\if*#3*\else\NAT@cmt#3\fi\NAT@@close
          #1 \NAT@@close
          \if * #3 * \else
            \textsuperscript {#3}
          \fi
        \else
          #1
        \fi
        \endgroup
      }
    %
    % 将 author-year 式 `\citep` 引用的页码置于括号外并改为上标：
    \cs_set:Npn \NAT@cite #1#2#3
      {
        \ifNAT@swa
          \NAT@@open
          \if * #2 * \else #2 \NAT@spacechar \fi
          % #1\if*#3*\else\NAT@cmt#3\fi\NAT@@close\else#1\fi\endgroup}
          #1 \NAT@@close
          \if * #3 * \else
            \unskip \kern \p@
            \textsuperscript {#3}
          \fi
        \else
          #1
        \fi
        \endgroup
      }
    %
    % 为了将参考文献加入目录和 pdf 书签，重新定义 `natbib` 的 `\bibsection`
    % 另外如果调用了 `chapterbib` 或者使用了 `sectionbib` 参数，
    % 需要使用节标题 `\section`。
    \cs_new:Npn \__ustc_bib_heading_section:
      {
        \group_begin:
          \ctexset { section / numbering = false }
          \section { \bibname }
        \group_end:
      }
    \IfPackageLoadedTF { chapterbib }
      { \cs_set_eq:NN \bibsection \__ustc_bib_heading_section: }
      {
        \@ifxundefined \NAT@sectionbib
          { \cs_set:Npn \bibsection { \__ustc_bib_heading:n { \bibname } } }
          { \cs_set:Npn \bibsection { \__ustc_bib_heading_section: } }
      }
  }
\ExplSyntaxOff

% 在 filehook 中无法使用 `\patchcmd`，所以只能手动重定义。
% `\NAT@citexnum` 的定义中有 `:` 字符，在 LaTeX3 中会被错误地处理为命令的一部分，
% 所以这里关闭 LaTeX3 语法。
\@nameuse{__ustc_at_end_package:nn}{natbib}{
  \def\NAT@citexnum[#1][#2]#3{%
    \NAT@reset@parser
    \NAT@sort@cites{#3}%
    \NAT@reset@citea
    \@cite{\def\NAT@num{-1}\let\NAT@last@yr\relax\let\NAT@nm\@empty
      \@for\@citeb:=\NAT@cite@list\do
      {\@safe@activestrue
      \edef\@citeb{\expandafter\@firstofone\@citeb\@empty}%
      \@safe@activesfalse
      \@ifundefined{b@\@citeb\@extra@b@citeb}{%
        {\reset@font\bfseries?}
          \NAT@citeundefined\PackageWarning{natbib}%
        {Citation `\@citeb' on page \thepage \space undefined}}%
      {\let\NAT@last@num\NAT@num\let\NAT@last@nm\NAT@nm
        \NAT@parse{\@citeb}%
        \ifNAT@longnames\@ifundefined{bv@\@citeb\@extra@b@citeb}{%
          \let\NAT@name=\NAT@all@names
          \global\@namedef{bv@\@citeb\@extra@b@citeb}{}}{}%
        \fi
        \ifNAT@full\let\NAT@nm\NAT@all@names\else
          \let\NAT@nm\NAT@name\fi
        \ifNAT@swa
        \@ifnum{\NAT@ctype>\@ne}{%
          \@citea
          \NAT@hyper@{\@ifnum{\NAT@ctype=\tw@}{\NAT@test{\NAT@ctype}}{\NAT@alias}}%
        }{%
          \@ifnum{\NAT@cmprs>\z@}{%
          \NAT@ifcat@num\NAT@num
            {\let\NAT@nm=\NAT@num}%
            {\def\NAT@nm{-2}}%
          \NAT@ifcat@num\NAT@last@num
            {\@tempcnta=\NAT@last@num\relax}%
            {\@tempcnta\m@ne}%
          \@ifnum{\NAT@nm=\@tempcnta}{%
            \@ifnum{\NAT@merge>\@ne}{}{\NAT@last@yr@mbox}%
          }{%
            \advance\@tempcnta by\@ne
            \@ifnum{\NAT@nm=\@tempcnta}{%
              % 在顺序编码制下，`natbib` 只有在三个以上连续文献引用才会使用连接号，
              % 这里修改为允许两个引用使用连接号。
              % 参考 https://tex.stackexchange.com/a/86991/82731 。
              %
              % \ifx\NAT@last@yr\relax
              %   \def@NAT@last@yr{\@citea}%
              % \else
              %   \def@NAT@last@yr{--\NAT@penalty}%
              % \fi
              \def@NAT@last@yr{-\NAT@penalty}%
            }{%
              \NAT@last@yr@mbox
            }%
          }%
          }{%
          \@tempswatrue
          \@ifnum{\NAT@merge>\@ne}{\@ifnum{\NAT@last@num=\NAT@num\relax}{\@tempswafalse}{}}{}%
          \if@tempswa\NAT@citea@mbox\fi
          }%
        }%
        \NAT@def@citea
        \else
          \ifcase\NAT@ctype
            \ifx\NAT@last@nm\NAT@nm \NAT@yrsep\NAT@penalty\NAT@space\else
              \@citea \NAT@test{\@ne}\NAT@spacechar\NAT@mbox{\NAT@super@kern\NAT@@open}%
            \fi
            \if*#1*\else#1\NAT@spacechar\fi
            \NAT@mbox{\NAT@hyper@{{\citenumfont{\NAT@num}}}}%
            \NAT@def@citea@box
          \or
            \NAT@hyper@citea@space{\NAT@test{\NAT@ctype}}%
          \or
            \NAT@hyper@citea@space{\NAT@test{\NAT@ctype}}%
          \or
            \NAT@hyper@citea@space\NAT@alias
          \fi
        \fi
      }%
      }%
        \@ifnum{\NAT@cmprs>\z@}{\NAT@last@yr}{}%
        \ifNAT@swa\else
          % 将 numeric 式 `\citet` 引用的页码置于括号外并改为上标。
          %
          % \@ifnum{\NAT@ctype=\z@}{%
          %   \if*#2*\else\NAT@cmt#2\fi
          % }{}%
          \NAT@mbox{\NAT@@close}%
          \@ifnum{\NAT@ctype=\z@}{%
            \if*#2*\else
              % 仿照 super 模式的 `\NAT@mbox`
              \unskip\nobreak\textsuperscript{#2}%
            \fi
          }{}%
          \NAT@super@kern
        \fi
    }{#1}{#2}%
  }%
  %
  % 将 author-year 式 `\citet` 引用的页码置于括号外并改为上标。
  \def\NAT@citex%
    [#1][#2]#3{%
    \NAT@reset@parser
    \NAT@sort@cites{#3}%
    \NAT@reset@citea
    \@cite{\let\NAT@nm\@empty\let\NAT@year\@empty
      \@for\@citeb:=\NAT@cite@list\do
      {\@safe@activestrue
      \edef\@citeb{\expandafter\@firstofone\@citeb\@empty}%
      \@safe@activesfalse
      \@ifundefined{b@\@citeb\@extra@b@citeb}{\@citea%
        {\reset@font\bfseries ?}\NAT@citeundefined
                  \PackageWarning{natbib}%
        {Citation `\@citeb' on page \thepage \space undefined}\def\NAT@date{}}%
      {\let\NAT@last@nm=\NAT@nm\let\NAT@last@yr=\NAT@year
        \NAT@parse{\@citeb}%
        \ifNAT@longnames\@ifundefined{bv@\@citeb\@extra@b@citeb}{%
          \let\NAT@name=\NAT@all@names
          \global\@namedef{bv@\@citeb\@extra@b@citeb}{}}{}%
        \fi
      \ifNAT@full\let\NAT@nm\NAT@all@names\else
        \let\NAT@nm\NAT@name\fi
      \ifNAT@swa\ifcase\NAT@ctype
        \if\relax\NAT@date\relax
          \@citea\NAT@hyper@{\NAT@nmfmt{\NAT@nm}\NAT@date}%
        \else
          \ifx\NAT@last@nm\NAT@nm\NAT@yrsep
              \ifx\NAT@last@yr\NAT@year
                \def\NAT@temp{{?}}%
                \ifx\NAT@temp\NAT@exlab\PackageWarningNoLine{natbib}%
                {Multiple citation on page \thepage: same authors and
                year\MessageBreak without distinguishing extra
                letter,\MessageBreak appears as question mark}\fi
                \NAT@hyper@{\NAT@exlab}%
              \else
                % \unskip
                %
                % 如果用全角符号，`\unskip` 会破坏“（张三，1984，1985）” 年份之间逗号后的空白
                \ifustc@cite@punct@full\else
                  \unskip
                \fi
                \NAT@spacechar
                \NAT@hyper@{\NAT@date}%
              \fi
          \else
            \@citea\NAT@hyper@{%
              \NAT@nmfmt{\NAT@nm}%
              \hyper@natlinkbreak{%
                \NAT@aysep\NAT@spacechar}{\@citeb\@extra@b@citeb
              }%
              \NAT@date
            }%
          \fi
        \fi
      \or\@citea\NAT@hyper@{\NAT@nmfmt{\NAT@nm}}%
      \or\@citea\NAT@hyper@{\NAT@date}%
      \or\@citea\NAT@hyper@{\NAT@alias}%
      \fi \NAT@def@citea
      \else
        \ifcase\NAT@ctype
          \if\relax\NAT@date\relax
            \@citea\NAT@hyper@{\NAT@nmfmt{\NAT@nm}}%
          \else
          \ifx\NAT@last@nm\NAT@nm\NAT@yrsep
              \ifx\NAT@last@yr\NAT@year
                \def\NAT@temp{{?}}%
                \ifx\NAT@temp\NAT@exlab\PackageWarningNoLine{natbib}%
                {Multiple citation on page \thepage: same authors and
                year\MessageBreak without distinguishing extra
                letter,\MessageBreak appears as question mark}\fi
                \NAT@hyper@{\NAT@exlab}%
              \else
                % \unskip
                %
                % 如果用全角符号，`\unskip` 会破坏“张三（1984，1985）” 年份之间逗号后的空白
                \ifustc@cite@punct@full\else
                  \unskip
                \fi
                \NAT@spacechar
                \NAT@hyper@{\NAT@date}%
              \fi
          \else
            \@citea\NAT@hyper@{%
              \NAT@nmfmt{\NAT@nm}%
              \hyper@natlinkbreak{\NAT@spacechar\NAT@@open\if*#1*\else#1\NAT@spacechar\fi}%
                {\@citeb\@extra@b@citeb}%
              \NAT@date
            }%
          \fi
          \fi
        \or\@citea\NAT@hyper@{\NAT@nmfmt{\NAT@nm}}%
        \or\@citea\NAT@hyper@{\NAT@date}%
        \or\@citea\NAT@hyper@{\NAT@alias}%
        \fi
        \if\relax\NAT@date\relax
          \NAT@def@citea
        \else
          \NAT@def@citea@close
        \fi
      \fi
      }}\ifNAT@swa\else
        % 将 author-year 式 `\citet` 引用的页码置于括号外并改为上标。
        %
        % \if*#2*\else\NAT@cmt#2\fi
        \if\relax\NAT@date\relax\else
          \NAT@@close
        \fi
        \if*#2*\else
          \unskip\kern\p@
          \textsuperscript{#2}%
        \fi
      \fi}{#1}{#2}}
}
\ExplSyntaxOn


% ### `nomencl` 宏包

\PassOptionsToPackage { notocbasic } { nomencl }

\__ustc_at_end_package:nn { nomencl }
  {
    \tl_set_eq:NN \nomname \l__ustc_notation_name_tl
    \skip_zero:N \nomitemsep
    \dim_set:Nn \nomlabelwidth { 2.8 cm }
    \cs_set:Npn \thenomenclature
      {
        \cs_if_exist:NF \listofnlsname
          { \cs_new_nopar:Npn \listofnlsname { \nomname } }
        \legacy_if:nTF { @nomencl@tocbasic }
          {
            \cs_set_eq:NN \list@fname \listofnlsname
            \cs_set_nopar:Npn \@currext { nls }
            \tocbasic@listhead { \list@fname }
          }
          {
            \__ustc_chapter:w { \l__ustc_notation_name_tl }
          }
        \nompreamble
        \legacy_if:nTF { @nomentbl }
          {
            \cs_set_eq:NN \itemOrig \item
            \cs_set_nopar:Npn \item { \cs_gset_nopar:Npn \item { \\ } }
            \exp_args:No \longtable \@nomtableformat
          }
          {
            \list { }
              {
                \dim_set_eq:NN \labelwidth \nom@tempdim
                \dim_zero:N \labelsep
                \dim_set_eq:NN \leftmargin \labelwidth
                \skip_set_eq:NN \itemsep \nomitemsep
                \cs_set_eq:NN \makelabel \nomlabel
              }
          }
      }
  }


% ### `siunitx` 宏包

\__ustc_at_end_package:nn { siunitx }
  {
    % 兼容 v3.0.0 之前的 siunitx（补上 v3 中新增的命令名）。
    \@ifpackagelater { siunitx } { 2021-05-17 }
      { }
      {
        \cs_if_exist:NF \unit
          { \cs_new_eq:NN \unit \si }
        \cs_if_exist:NF \qty
          { \cs_new_eq:NN \qty \SI }
        \cs_if_exist:NF \qtylist
          { \cs_new_eq:NN \qtylist \SIlist }
        \cs_if_exist:NF \qtyrange
          { \cs_new_eq:NN \qtyrange \SIrange }
      }
    \cs_new:Npn \__ustc_set_siunitx_language:
      {
        \bool_if:NTF \l__ustc_language_chinese_bool
          {
            \sisetup
              {
                list-final-separator =
                  {
                    \TextOrMath { \space } { \  }
                    \text { 和 }
                    \TextOrMath { \space } { \  }
                  } ,
                list-pair-separator =
                  {
                    \TextOrMath { \space } { \  }
                    \text { 和 }
                    \TextOrMath { \space } { \  }
                  } ,
                range-phrase = { \text { ～ } } ,
              }
          }
          {
            \sisetup
              {
                list-final-separator =
                  {
                    \TextOrMath { \space } { \  }
                    \text { and }
                    \TextOrMath { \space } { \  }
                  } ,
                list-pair-separator =
                  {
                    \TextOrMath { \space } { \  }
                    \text { and }
                    \TextOrMath { \space } { \  }
                  } ,
                range-phrase =
                  {
                    \TextOrMath { \space } { \  }
                    \text { to }
                    \TextOrMath { \space } { \  }
                  } ,
              }
          }
      }
    \__ustc_set_siunitx_language:
    \tl_put_right:Nn \l__ustc_language_hook_tl { \__ustc_set_siunitx_language: }
  }


% ### `threeparttable` 宏包

% 设置 `threeparttable` 表注的默认字号。
\__ustc_at_end_package:nn { threeparttable }
  {
    \AtBeginEnvironment { tablenotes }
      { \__ustc_caption_font: }
  }
