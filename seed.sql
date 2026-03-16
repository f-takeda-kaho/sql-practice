BEGIN;

-- =========================
-- Types
-- =========================
INSERT INTO types (name) VALUES
('ノーマル'),('ほのお'),('みず'),('くさ'),('でんき'),('こおり'),
('かくとう'),('どく'),('じめん'),('ひこう'),('エスパー'),
('むし'),('いわ'),('ゴースト'),('ドラゴン'),('あく'),('はがね'),('フェアリー');


-- =========================
-- Regions
-- =========================
INSERT INTO regions (name,climate,population) VALUES
('カントー','温暖',1000000),
('ジョウト','温暖',800000),
('ホウエン','熱帯',900000),
('シンオウ','寒冷',700000),
('イッシュ','温暖',1200000);


-- =========================
-- Locations
-- =========================
INSERT INTO locations (name,region_id,location_type,difficulty_level)
SELECT
'エリア' || g,
((g%5)+1),
CASE
WHEN g%3=0 THEN '森'
WHEN g%3=1 THEN '洞窟'
ELSE '草原'
END,
(g%10)+1
FROM generate_series(1,30) g;


-- =========================
-- Trainers（日本語35人）
-- =========================
INSERT INTO trainers (name,age,gender,hometown,region_id,money)
SELECT name,15+(random()*15)::int,
CASE WHEN random()>0.5 THEN '男' ELSE '女' END,
'町',
((random()*4)+1)::int,
5000
FROM (
SELECT unnest(ARRAY[
'サトシ','カスミ','タケシ','ヒカリ','コウキ','ハルカ','ユウキ','ダイゴ',
'シロナ','レッド','グリーン','ブルー','ゴウ','セレナ','リーリエ',
'マオ','スイレン','カキ','マーマネ','ネモ','ペパー','ボタン',
'アオイ','ハルト','ナンジャモ','チリ','ポピー','アオキ',
'グルーシャ','オモダカ','チャンピオン','レンジャー','研究員','ベテラントレーナー','少年'
]) AS name
) t;


-- =========================
-- Pokemon（70体 日本語）
-- =========================
INSERT INTO pokemon
(name,generation,base_hp,base_attack,base_defense,
base_sp_attack,base_sp_defense,base_speed)
SELECT
name,
1+(random()*8)::int,
40+(random()*80)::int,
40+(random()*80)::int,
40+(random()*80)::int,
40+(random()*80)::int,
40+(random()*80)::int,
40+(random()*80)::int
FROM (
SELECT unnest(ARRAY[
'フシギダネ','フシギソウ','フシギバナ',
'ヒトカゲ','リザード','リザードン',
'ゼニガメ','カメール','カメックス',
'キャタピー','トランセル','バタフリー',
'ピカチュウ','ライチュウ',
'サンド','サンドパン',
'ニドラン','ニドリーナ','ニドクイン',
'ロコン','キュウコン',
'プリン','プクリン',
'ズバット','ゴルバット',
'ナゾノクサ','クサイハナ','ラフレシア',
'ディグダ','ダグトリオ',
'ニャース','ペルシアン',
'コダック','ゴルダック',
'マンキー','オコリザル',
'ガーディ','ウインディ',
'ニョロモ','ニョロゾ','ニョロボン',
'ケーシィ','ユンゲラー','フーディン',
'ワンリキー','ゴーリキー','カイリキー',
'マダツボミ','ウツドン','ウツボット',
'メノクラゲ','ドククラゲ',
'イシツブテ','ゴローン','ゴローニャ',
'ポニータ','ギャロップ',
'ヤドン','ヤドラン',
'コイル','レアコイル',
'パウワウ','ジュゴン',
'ベトベター','ベトベトン','シェルダー','パルシェン','ゴース','ゴースト','ゲンガー'
]) AS name
) p;


-- =========================
-- Pokemon Types
-- =========================
INSERT INTO pokemon_types (pokemon_id,type_id,slot)
SELECT id,(random()*17+1)::int,1
FROM pokemon;


-- =========================
-- Moves（60）
-- =========================
INSERT INTO moves (name,type_id,power,accuracy,pp,category)
SELECT
'わざ' || g,
((g%18)+1),
40+(g%80),
70+(g%30),
15,
CASE
WHEN g%3=0 THEN 'physical'
WHEN g%3=1 THEN 'special'
ELSE 'status'
END
FROM generate_series(1,60) g;


-- =========================
-- Pokemon Moves
-- =========================
INSERT INTO pokemon_moves (pokemon_id,move_id,learn_level,learn_method)
SELECT
((random()*69)+1)::int,
((random()*59)+1)::int,
((random()*50)+1)::int,
'level'
FROM generate_series(1,400);


-- =========================
-- Items
-- =========================
INSERT INTO items (name,item_type,effect,price,sell_price,is_consumable)
SELECT
'アイテム'||g,
'回復',
'HP回復',
200+g*10,
100+g*5,
true
FROM generate_series(1,40) g;


-- =========================
-- Trainer Pokemon
-- =========================
INSERT INTO trainer_pokemon
(trainer_id,pokemon_id,nickname,level,current_hp,experience,captured_location_id)
SELECT
((random()*34)+1)::int,
((random()*69)+1)::int,
'相棒'||g,
5+(random()*50)::int,
100,
g*100,
((random()*29)+1)::int
FROM generate_series(1,200) g;


-- =========================
-- Trainer Items
-- =========================
INSERT INTO trainer_items (trainer_id,item_id,quantity)
SELECT
((random()*34)+1)::int,
((random()*39)+1)::int,
1+(random()*5)::int
FROM generate_series(1,150);


-- =========================
-- Gyms
-- =========================
INSERT INTO gyms (name,location_id,type_specialty,difficulty_level)
SELECT
'ジム'||g,
((g%30)+1),
((g%18)+1),
(g%10)
FROM generate_series(1,10) g;


-- =========================
-- Gym Leaders
-- =========================
INSERT INTO gym_leaders (name,gym_id,age,gender,experience_years)
SELECT
'ジムリーダー'||g,
g,
20+g,
CASE WHEN g%2=0 THEN '男' ELSE '女' END,
5+g
FROM generate_series(1,10) g;


-- =========================
-- Badges
-- =========================
INSERT INTO badges (name,gym_id)
SELECT
'バッジ'||g,
g
FROM generate_series(1,10) g;


-- =========================
-- Trainer Badges
-- =========================
INSERT INTO trainer_badges (trainer_id,badge_id)
SELECT
((random()*34)+1)::int,
((random()*9)+1)::int
FROM generate_series(1,80);


-- =========================
-- Battles
-- =========================
INSERT INTO battles (location_id,battle_type,weather)
SELECT
((random()*29)+1)::int,
'trainer',
CASE
WHEN g%3=0 THEN 'sun'
WHEN g%3=1 THEN 'rain'
ELSE 'normal'
END
FROM generate_series(1,120) g;


-- =========================
-- Battle Participants
-- =========================
INSERT INTO battle_participants (battle_id,trainer_id,team_size)
SELECT
((random()*119)+1)::int,
((random()*34)+1)::int,
1+(random()*5)::int
FROM generate_series(1,240);


-- =========================
-- Battle Results
-- =========================
INSERT INTO battle_results (battle_id,winner_trainer_id,duration_seconds)
SELECT
id,
((random()*34)+1)::int,
60+(random()*600)::int
FROM battles;


-- =========================
-- Evolutions
-- =========================
INSERT INTO pokemon_evolutions (from_pokemon_id,to_pokemon_id,level_required)
SELECT g,g+1,16
FROM generate_series(1,50) g;


-- =========================
-- Encounters
-- =========================
INSERT INTO encounters (pokemon_id,location_id,min_level,max_level,encounter_rate)
SELECT
((random()*69)+1)::int,
((random()*29)+1)::int,
2,
20,
10+(random()*50)::int
FROM generate_series(1,150);

COMMIT;