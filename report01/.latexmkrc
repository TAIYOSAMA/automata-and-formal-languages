# リポジトリルートの共通設定を読み込む
do '../.latexmkrc';
# vimtex only reads options written directly in this file (it does not follow `do`),
# so repeat out_dir here; otherwise it looks for main.pdf instead of out/main.pdf
$out_dir = 'out';
