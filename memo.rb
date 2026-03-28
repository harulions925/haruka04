require "csv" # CSVファイルを扱うためのライブラリを読み込んでいます

puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"

memo_type = gets.to_i # ユーザーの入力値を取得し、数字へ変換しています

# if文を使用して続きを作成していきましょう。
# 「memo_type」の値（1 or 2）によって処理を分岐させていきましょう。

# 新規メモ作成
if memo_type == 1 #新規でメモを作成するために1を入力した場合
    puts "拡張子を除いたファイル名を入力してください。" #ファイル名を入力してから内容を入力してもらう為に表示を出す
    file_name = gets.chomp #ファイル名を改行しないgets.chompを設定する
    puts "メモしたい内容を入力してください。ctrl + Dで保存ができます。" #ファイル名の入力が終わったら表示する
    input_memo = STDIN.read #標準入力をすべて読み出す
    CSV.open("#{file_name}.csv","w") do |csv| #ファイル名を指定して書き込みモードで開く
    csv << [input_memo.chomp] #入力されたデータをcsvに追記する。改行しない
    end

# 既存のメモに追記
elsif memo_type == 2 #既存のメモを編集するために2を入力した場合
    puts "拡張子を除いたファイル名を入力してください。" #2が入力された場合に表示する1行目
    file_name = gets.chomp #ファイル名を改行しないgets.chompを設定する
    puts "編集したい内容を入力してください。完了したらctrl + Dで保存ができます。" #ファイル名の入力が終わったら表示する
    input_memo = STDIN.read #標準入力をすべて読み出す
    CSV.open("#{file_name}.csv","a") do |csv| #ファイル名を指定して追記ありモードで開く
    csv << [input_memo.chomp] #入力されたデータをcsvに追記する。改行しない
    end
else puts "1か2を入力してください。" #1と2以外の数字が入力された場合に表示する。例えば"3"など。
end