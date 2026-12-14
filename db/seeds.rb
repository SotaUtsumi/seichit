genres = ["歴史・史跡", "小説・文学", "アニメ・漫画", "映画・ドラマ", "音楽・その他"]

genres.each do |name|
  Genre.find_or_create_by!(name: name)
end

user1 = User.find_or_create_by!(email: "test1@example.com") do |user|
  user.name = "テスト太郎"
  user.password = "password"
  user.password_confirmation = "password"
  user.introduction = "歴史と文学の舞台を巡るのが好きです。"
end

user2 = User.find_or_create_by!(email: "test2@example.com") do |user|
  user.name = "テスト花子"
  user.password = "password"
  user.password_confirmation = "password"
  user.introduction = "アニメ・映画のロケ地を探しています。"
end


history_genre = Genre.find_by!(name: "歴史・史跡")
anime_genre   = Genre.find_by!(name: "アニメ・漫画")

Spot.find_or_create_by!(title: "テスト聖地：歴史資料館前") do |spot|
  spot.user = user1
  spot.genre = history_genre
  spot.work_name = "幕末歴史紀行"
  spot.address = "東京都千代田区1-1-1"
  spot.body = "物語の序盤で主人公たちが集まった場所のモデルです。静かな雰囲気で散策におすすめです。"
end

Spot.find_or_create_by!(title: "テスト聖地：坂の上の展望台") do |spot|
  spot.user = user2
  spot.genre = anime_genre
  spot.work_name = "星降る町の物語"
  spot.address = "神奈川県鎌倉市2-2-2"
  spot.body = "最終話のラストシーンに登場する展望台です。夕方の時間帯が特に綺麗に見えます。"
end