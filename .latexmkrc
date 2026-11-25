# 全レポート共通の latexmk 設定
# 各 reportXX/.latexmkrc から `do` で読み込まれる

use File::Basename;
use Cwd 'abs_path';

# コンパイルエンジンに LuaLaTeX を使用
$lualatex = 'lualatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';

# デフォルトのビルドモードを LuaLaTeX に設定
$pdf_mode = 4; # 4 = lualatex

# 出力先ディレクトリの設定（各レポートディレクトリ内の out/）
$out_dir = 'out';

# リポジトリルートを TEXINPUTS に追加し、共通の preamble.tex を \input{preamble} で読めるようにする
my $repo_root = dirname(abs_path(__FILE__));
ensure_path('TEXINPUTS', "$repo_root/");
