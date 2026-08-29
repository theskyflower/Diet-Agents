/*
 Navicat / MySQL 8.0 compatible meal data increment script

 Purpose:
   Insert more PUBLIC meal choices directly into the existing meal_item table.

 Notes:
   1. All JSON tags come from diet_slot_option in diet_db.sql.
   2. No table or temporary table is created by this script.
   3. Run this script once after diet_db.sql has created the meal_item table.
*/

SET NAMES utf8mb4;

START TRANSACTION;

INSERT INTO meal_item (
  source_type,
  owner_user_id,
  name,
  meal_time,
  mood,
  scene,
  health_goal,
  cuisine,
  taste,
  convenience,
  created_at,
  updated_at
) VALUES
('PUBLIC', NULL, '燕麦牛奶坚果碗', JSON_ARRAY('早餐', '早午餐', '加餐'), JSON_ARRAY('疲惫', '平静'), JSON_ARRAY('工作', '校园', '家里'), JSON_ARRAY('减脂', '低糖', '均衡', '补能'), JSON_ARRAY('轻食', '西餐'), JSON_ARRAY('清淡', '奶香'), JSON_ARRAY('快速', '一人食', '少餐具', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '小米南瓜粥', JSON_ARRAY('早餐', '晚餐', '夜宵', '三餐'), JSON_ARRAY('疲惫', '没胃口', '低落', '压力大'), JSON_ARRAY('家里', '加班', '独处'), JSON_ARRAY('清淡', '养胃', '易消化', '暖胃'), JSON_ARRAY('粥汤', '家常'), JSON_ARRAY('清淡', '甜'), JSON_ARRAY('快速', '一人食', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '豆浆全麦鸡蛋', JSON_ARRAY('早餐', '早午餐'), JSON_ARRAY('疲惫', '平静'), JSON_ARRAY('工作', '校园', '通勤'), JSON_ARRAY('高蛋白', '低油', '均衡', '补能'), JSON_ARRAY('家常', '快餐'), JSON_ARRAY('清淡', '咸鲜'), JSON_ARRAY('快速', '外带方便', '少餐具', '适合边走边吃'), NOW(), NOW()),
('PUBLIC', NULL, '鸡蛋蔬菜三明治', JSON_ARRAY('早餐', '早午餐', '加餐'), JSON_ARRAY('疲惫', '开心'), JSON_ARRAY('工作', '校园', '通勤', '旅行'), JSON_ARRAY('减脂', '高蛋白', '均衡'), JSON_ARRAY('轻食', '西餐', '快餐'), JSON_ARRAY('清淡', '咸鲜'), JSON_ARRAY('快速', '外带方便', '一人食', '适合边走边吃'), NOW(), NOW()),
('PUBLIC', NULL, '紫薯酸奶杯', JSON_ARRAY('早餐', '下午茶', '加餐'), JSON_ARRAY('焦虑', '低落', '想放松'), JSON_ARRAY('工作', '校园', '家里', '独处'), JSON_ARRAY('减脂', '低油', '低盐', '均衡'), JSON_ARRAY('轻食', '甜品'), JSON_ARRAY('甜', '奶香'), JSON_ARRAY('快速', '外带方便', '一人食', '少餐具'), NOW(), NOW()),
('PUBLIC', NULL, '皮蛋瘦肉粥', JSON_ARRAY('早餐', '午餐', '晚餐', '夜宵'), JSON_ARRAY('疲惫', '没胃口'), JSON_ARRAY('工作', '校园', '家里', '加班'), JSON_ARRAY('养胃', '补能', '易消化', '暖胃'), JSON_ARRAY('粤菜', '粥汤'), JSON_ARRAY('咸鲜', '鲜香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '鲜虾云吞面', JSON_ARRAY('早餐', '午餐', '晚餐', '夜宵'), JSON_ARRAY('疲惫', '没胃口', '想放松'), JSON_ARRAY('工作', '校园', '家里', '旅行'), JSON_ARRAY('高蛋白', '补能', '暖胃'), JSON_ARRAY('粤菜', '小吃', '粉面'), JSON_ARRAY('清淡', '咸鲜', '鲜香'), JSON_ARRAY('快速', '一人食', '少餐具'), NOW(), NOW()),
('PUBLIC', NULL, '牛肉肠粉', JSON_ARRAY('早餐', '早午餐', '午餐'), JSON_ARRAY('疲惫', '开心'), JSON_ARRAY('工作', '校园', '旅行'), JSON_ARRAY('高蛋白', '低油', '补能'), JSON_ARRAY('粤菜', '小吃'), JSON_ARRAY('咸鲜', '酱香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '豆腐脑配烧饼', JSON_ARRAY('早餐', '早午餐'), JSON_ARRAY('疲惫', '平静'), JSON_ARRAY('工作', '校园', '通勤'), JSON_ARRAY('高蛋白', '补能', '暖胃'), JSON_ARRAY('小吃', '家常'), JSON_ARRAY('咸鲜', '酱香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '全麦牛油果吐司', JSON_ARRAY('早餐', '早午餐', '下午茶'), JSON_ARRAY('平静', '开心', '想放松'), JSON_ARRAY('工作', '周末', '家里'), JSON_ARRAY('减脂', '低盐', '均衡'), JSON_ARRAY('轻食', '西餐'), JSON_ARRAY('清淡', '咸鲜'), JSON_ARRAY('快速', '一人食', '少餐具'), NOW(), NOW()),

-- 清淡、家常与营养正餐
('PUBLIC', NULL, '清蒸鲈鱼套餐', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('平静', '没胃口'), JSON_ARRAY('工作', '家里', '周末'), JSON_ARRAY('减脂', '清淡', '高蛋白', '低油', '低盐'), JSON_ARRAY('粤菜', '海鲜', '家常'), JSON_ARRAY('清淡', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '白灼虾时蔬饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('平静', '想放松'), JSON_ARRAY('工作', '家里', '运动后'), JSON_ARRAY('减脂', '高蛋白', '低油', '均衡'), JSON_ARRAY('粤菜', '海鲜', '轻食'), JSON_ARRAY('清淡', '鲜香'), JSON_ARRAY('快速', '一人食', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '香菇滑鸡饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '平静'), JSON_ARRAY('工作', '校园', '家里'), JSON_ARRAY('高蛋白', '均衡', '补能'), JSON_ARRAY('粤菜', '家常', '快餐'), JSON_ARRAY('咸鲜', '鲜香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '冬瓜薏米排骨汤', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '没胃口', '烦躁'), JSON_ARRAY('家里', '周末', '独处'), JSON_ARRAY('清淡', '养胃', '降火', '低油'), JSON_ARRAY('粤菜', '粥汤', '家常'), JSON_ARRAY('清淡', '鲜香'), JSON_ARRAY('慢享', '多人共享', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '西兰花炒牛肉', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('平静', '疲惫'), JSON_ARRAY('工作', '家里', '运动后'), JSON_ARRAY('减脂', '高蛋白', '低糖', '均衡', '增肌'), JSON_ARRAY('家常', '轻食'), JSON_ARRAY('咸鲜', '蒜香'), JSON_ARRAY('快速', '一人食', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '番茄炖牛腩', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '低落', '压力大', '想放松'), JSON_ARRAY('家里', '周末', '聚餐'), JSON_ARRAY('高蛋白', '均衡', '补能', '暖胃'), JSON_ARRAY('家常', '粥汤'), JSON_ARRAY('酸甜', '番茄味', '鲜香'), JSON_ARRAY('慢享', '多人共享', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '香煎三文鱼藜麦饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('平静', '想奖励自己'), JSON_ARRAY('工作', '周末', '运动后'), JSON_ARRAY('减脂', '高蛋白', '低糖', '均衡'), JSON_ARRAY('轻食', '西餐', '海鲜'), JSON_ARRAY('清淡', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '黑椒牛肉意面', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '开心', '想奖励自己'), JSON_ARRAY('工作', '周末', '聚餐'), JSON_ARRAY('高蛋白', '均衡', '补能'), JSON_ARRAY('西餐', '粉面'), JSON_ARRAY('咸鲜', '酱香'), JSON_ARRAY('慢享', '堂食舒服', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '菌菇豆腐煲', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('焦虑', '没胃口', '想放松'), JSON_ARRAY('家里', '周末', '独处'), JSON_ARRAY('清淡', '养胃', '低油', '低盐', '易消化'), JSON_ARRAY('素食', '家常', '粥汤'), JSON_ARRAY('清淡', '鲜香'), JSON_ARRAY('慢享', '一人食', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '虾仁滑蛋饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '没胃口'), JSON_ARRAY('工作', '校园', '家里'), JSON_ARRAY('高蛋白', '低油', '均衡', '易消化'), JSON_ARRAY('粤菜', '海鲜', '家常'), JSON_ARRAY('清淡', '鲜香'), JSON_ARRAY('快速', '一人食', '少餐具'), NOW(), NOW()),

-- 川湘、东北、鲁闽与地方家常菜
('PUBLIC', NULL, '宫保鸡丁饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('开心', '疲惫'), JSON_ARRAY('工作', '校园', '家里'), JSON_ARRAY('高蛋白', '均衡', '补能'), JSON_ARRAY('川菜', '家常', '快餐'), JSON_ARRAY('微辣', '酸甜', '酱香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '鱼香肉丝饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('开心', '想奖励自己'), JSON_ARRAY('工作', '校园', '家里'), JSON_ARRAY('均衡', '补能'), JSON_ARRAY('川菜', '家常', '快餐'), JSON_ARRAY('微辣', '酸甜', '酱香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '水煮牛肉', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('烦躁', '开心', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '夜宵'), JSON_ARRAY('高蛋白', '补能'), JSON_ARRAY('川菜'), JSON_ARRAY('中辣', '麻辣', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '酸菜鱼', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('开心', '想放松', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '加班'), JSON_ARRAY('高蛋白', '补能'), JSON_ARRAY('川菜', '海鲜'), JSON_ARRAY('中辣', '咸鲜', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '回锅肉盖饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '想奖励自己'), JSON_ARRAY('工作', '校园', '加班'), JSON_ARRAY('补能'), JSON_ARRAY('川菜', '家常', '快餐'), JSON_ARRAY('中辣', '酱香', '油香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '青椒炒肉', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '平静'), JSON_ARRAY('工作', '家里', '加班'), JSON_ARRAY('高蛋白', '均衡', '补能'), JSON_ARRAY('湘菜', '家常'), JSON_ARRAY('辣', '咸鲜', '烟火气'), JSON_ARRAY('快速', '一人食', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '剁椒鱼头', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('开心', '想奖励自己'), JSON_ARRAY('周末', '聚餐'), JSON_ARRAY('高蛋白', '均衡'), JSON_ARRAY('湘菜', '海鲜'), JSON_ARRAY('中辣', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '小炒黄牛肉', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '开心'), JSON_ARRAY('工作', '聚餐', '加班'), JSON_ARRAY('高蛋白', '补能', '增肌'), JSON_ARRAY('湘菜', '家常'), JSON_ARRAY('辣', '鲜香', '烟火气'), JSON_ARRAY('快速', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '东北乱炖', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '低落', '想放松'), JSON_ARRAY('家里', '周末', '聚餐'), JSON_ARRAY('均衡', '补能', '暖胃'), JSON_ARRAY('东北菜', '家常'), JSON_ARRAY('咸鲜', '酱香'), JSON_ARRAY('慢享', '多人共享', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '锅包肉', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('开心', '想奖励自己'), JSON_ARRAY('周末', '聚餐'), JSON_ARRAY('补能'), JSON_ARRAY('东北菜'), JSON_ARRAY('酸甜', '油香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '地三鲜', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('平静', '疲惫'), JSON_ARRAY('工作', '家里', '聚餐'), JSON_ARRAY('均衡', '补能'), JSON_ARRAY('东北菜', '素食', '家常'), JSON_ARRAY('咸鲜', '酱香', '油香'), JSON_ARRAY('快速', '多人共享', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '鲁味黄焖鸡', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '平静'), JSON_ARRAY('工作', '校园', '家里'), JSON_ARRAY('高蛋白', '均衡', '补能'), JSON_ARRAY('鲁菜', '家常', '快餐'), JSON_ARRAY('咸鲜', '酱香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '葱烧海参', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('开心', '想奖励自己'), JSON_ARRAY('周末', '聚餐'), JSON_ARRAY('高蛋白', '低糖', '补能'), JSON_ARRAY('鲁菜', '海鲜'), JSON_ARRAY('咸鲜', '酱香', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '沙茶牛肉饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '开心'), JSON_ARRAY('工作', '校园', '旅行'), JSON_ARRAY('高蛋白', '均衡', '补能'), JSON_ARRAY('闽南菜', '快餐'), JSON_ARRAY('咸鲜', '酱香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '闽南卤肉饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '想奖励自己'), JSON_ARRAY('工作', '校园', '旅行'), JSON_ARRAY('补能'), JSON_ARRAY('闽南菜', '小吃', '快餐'), JSON_ARRAY('咸鲜', '酱香', '油香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),

-- 云南、新疆与亚洲风味
('PUBLIC', NULL, '云南过桥米线', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('疲惫', '没胃口', '想放松'), JSON_ARRAY('工作', '校园', '旅行'), JSON_ARRAY('均衡', '补能', '暖胃'), JSON_ARRAY('云南菜', '粉面', '粥汤'), JSON_ARRAY('鲜香', '咸鲜'), JSON_ARRAY('快速', '堂食舒服', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '云南汽锅鸡', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '没胃口', '低落'), JSON_ARRAY('家里', '周末', '旅行'), JSON_ARRAY('清淡', '高蛋白', '低油', '暖胃'), JSON_ARRAY('云南菜', '粥汤'), JSON_ARRAY('清淡', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '新疆大盘鸡', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('开心', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '旅行'), JSON_ARRAY('高蛋白', '补能'), JSON_ARRAY('新疆菜'), JSON_ARRAY('中辣', '酱香', '油香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '新疆羊肉抓饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '开心'), JSON_ARRAY('工作', '旅行', '聚餐'), JSON_ARRAY('高蛋白', '补能'), JSON_ARRAY('新疆菜', '快餐'), JSON_ARRAY('咸鲜', '油香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '新疆烤羊肉串', JSON_ARRAY('晚餐', '夜宵'), JSON_ARRAY('开心', '想放松', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '夜宵'), JSON_ARRAY('高蛋白', '补能'), JSON_ARRAY('新疆菜', '烧烤'), JSON_ARRAY('辣', '鲜香', '烟火气'), JSON_ARRAY('慢享', '多人共享', '适合边走边吃'), NOW(), NOW()),
('PUBLIC', NULL, '日式照烧鸡饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '平静'), JSON_ARRAY('工作', '校园', '家里'), JSON_ARRAY('高蛋白', '均衡', '补能'), JSON_ARRAY('日料', '快餐'), JSON_ARRAY('甜', '咸鲜', '酱香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '三文鱼寿司拼盘', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('开心', '想放松', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '旅行'), JSON_ARRAY('高蛋白', '低油', '均衡'), JSON_ARRAY('日料', '海鲜'), JSON_ARRAY('清淡', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '韩式石锅拌饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '开心'), JSON_ARRAY('工作', '校园', '聚餐'), JSON_ARRAY('均衡', '补能'), JSON_ARRAY('韩餐'), JSON_ARRAY('微辣', '酱香', '烟火气'), JSON_ARRAY('快速', '堂食舒服', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '韩式部队锅', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('低落', '压力大', '想放松', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '夜宵'), JSON_ARRAY('补能', '暖胃'), JSON_ARRAY('韩餐', '火锅'), JSON_ARRAY('中辣', '咸鲜', '烟火气'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '泰式冬阴功汤', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('烦躁', '没胃口', '想放松'), JSON_ARRAY('周末', '聚餐', '旅行'), JSON_ARRAY('低油', '易消化', '均衡'), JSON_ARRAY('东南亚菜', '海鲜', '粥汤'), JSON_ARRAY('辣', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '海南鸡饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '平静'), JSON_ARRAY('工作', '校园', '旅行'), JSON_ARRAY('高蛋白', '低油', '均衡', '补能'), JSON_ARRAY('东南亚菜', '快餐'), JSON_ARRAY('清淡', '咸鲜', '鲜香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '越南牛肉河粉', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('疲惫', '没胃口'), JSON_ARRAY('工作', '旅行', '独处'), JSON_ARRAY('高蛋白', '低油', '补能', '暖胃'), JSON_ARRAY('东南亚菜', '粉面'), JSON_ARRAY('清淡', '鲜香'), JSON_ARRAY('快速', '堂食舒服', '一人食'), NOW(), NOW()),

-- 西餐、轻食与控能量选择
('PUBLIC', NULL, '意式番茄肉酱面', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '开心', '压力大', '想放松'), JSON_ARRAY('工作', '周末', '家里'), JSON_ARRAY('高蛋白', '均衡', '补能'), JSON_ARRAY('西餐', '粉面'), JSON_ARRAY('酸甜', '番茄味', '酱香'), JSON_ARRAY('快速', '堂食舒服', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '奶油蘑菇意面', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('低落', '想放松', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '独处'), JSON_ARRAY('补能'), JSON_ARRAY('西餐', '粉面'), JSON_ARRAY('奶香', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '牛排时蔬套餐', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('开心', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '运动后'), JSON_ARRAY('高蛋白', '低糖', '均衡', '增肌'), JSON_ARRAY('西餐'), JSON_ARRAY('咸鲜', '酱香'), JSON_ARRAY('慢享', '堂食舒服', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '玛格丽特披萨', JSON_ARRAY('午餐', '晚餐', '下午茶'), JSON_ARRAY('开心', '想放松', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '旅行'), JSON_ARRAY('补能'), JSON_ARRAY('西餐', '快餐'), JSON_ARRAY('酸甜', '番茄味', '奶香'), JSON_ARRAY('慢享', '外带方便', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '墨西哥鸡肉卷', JSON_ARRAY('午餐', '晚餐', '加餐'), JSON_ARRAY('疲惫', '开心'), JSON_ARRAY('工作', '校园', '通勤', '旅行'), JSON_ARRAY('高蛋白', '均衡', '补能'), JSON_ARRAY('西餐', '轻食', '快餐'), JSON_ARRAY('微辣', '咸鲜', '酱香'), JSON_ARRAY('快速', '外带方便', '少餐具', '适合边走边吃'), NOW(), NOW()),
('PUBLIC', NULL, '牛肉汉堡', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('开心', '想奖励自己'), JSON_ARRAY('工作', '周末', '聚餐'), JSON_ARRAY('高蛋白', '补能'), JSON_ARRAY('西餐', '快餐'), JSON_ARRAY('咸鲜', '酱香', '油香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '低脂金枪鱼全麦卷', JSON_ARRAY('早餐', '午餐', '晚餐', '加餐'), JSON_ARRAY('平静', '想放松'), JSON_ARRAY('工作', '校园', '运动后', '通勤'), JSON_ARRAY('减脂', '高蛋白', '低油', '控碳水'), JSON_ARRAY('轻食', '海鲜'), JSON_ARRAY('清淡', '咸鲜'), JSON_ARRAY('快速', '外带方便', '一人食', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '鹰嘴豆藜麦沙拉', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('平静', '想放松'), JSON_ARRAY('工作', '家里', '运动后'), JSON_ARRAY('减脂', '低油', '低盐', '低糖', '均衡'), JSON_ARRAY('轻食', '素食'), JSON_ARRAY('清淡', '酸甜'), JSON_ARRAY('快速', '一人食', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '豆腐杂粮饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('平静', '疲惫'), JSON_ARRAY('工作', '校园', '家里'), JSON_ARRAY('减脂', '高蛋白', '低油', '低糖', '均衡'), JSON_ARRAY('轻食', '素食', '家常'), JSON_ARRAY('清淡', '咸鲜'), JSON_ARRAY('快速', '一人食', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '素菜麻辣烫', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('烦躁', '开心', '想奖励自己'), JSON_ARRAY('工作', '校园', '加班'), JSON_ARRAY('均衡'), JSON_ARRAY('川菜', '素食', '小吃'), JSON_ARRAY('麻辣', '鲜香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),

-- 火锅、烧烤与聚餐
('PUBLIC', NULL, '番茄菌菇火锅', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('开心', '想放松'), JSON_ARRAY('周末', '聚餐'), JSON_ARRAY('清淡', '均衡', '暖胃'), JSON_ARRAY('火锅', '素食'), JSON_ARRAY('酸甜', '番茄味', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '潮汕牛肉火锅', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('开心', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '旅行'), JSON_ARRAY('高蛋白', '均衡', '补能'), JSON_ARRAY('粤菜', '火锅'), JSON_ARRAY('清淡', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '清汤椰子鸡火锅', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('焦虑', '想放松', '开心'), JSON_ARRAY('周末', '聚餐', '家里'), JSON_ARRAY('清淡', '高蛋白', '低油', '暖胃'), JSON_ARRAY('火锅', '粤菜'), JSON_ARRAY('清淡', '甜', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '蒜蓉烤生蚝', JSON_ARRAY('晚餐', '夜宵'), JSON_ARRAY('开心', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '夜宵'), JSON_ARRAY('高蛋白', '低糖', '补能'), JSON_ARRAY('海鲜', '烧烤'), JSON_ARRAY('蒜香', '鲜香', '烟火气'), JSON_ARRAY('慢享', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '烤鸡翅蔬菜串', JSON_ARRAY('晚餐', '夜宵'), JSON_ARRAY('开心', '想放松', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '夜宵'), JSON_ARRAY('高蛋白', '均衡', '补能'), JSON_ARRAY('烧烤'), JSON_ARRAY('微辣', '酱香', '烟火气'), JSON_ARRAY('慢享', '多人共享', '适合边走边吃'), NOW(), NOW()),
('PUBLIC', NULL, '川味烤鱼', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('开心', '想放松', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '夜宵'), JSON_ARRAY('高蛋白', '补能'), JSON_ARRAY('川菜', '海鲜', '烧烤'), JSON_ARRAY('中辣', '麻辣', '鲜香'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '蒜香小龙虾', JSON_ARRAY('晚餐', '夜宵'), JSON_ARRAY('开心', '想放松', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '夜宵'), JSON_ARRAY('高蛋白', '补能'), JSON_ARRAY('海鲜', '小吃'), JSON_ARRAY('蒜香', '鲜香', '烟火气'), JSON_ARRAY('慢享', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '川味串串香', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('烦躁', '开心', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '夜宵'), JSON_ARRAY('均衡', '补能'), JSON_ARRAY('川菜', '火锅', '小吃'), JSON_ARRAY('麻辣', '鲜香', '烟火气'), JSON_ARRAY('慢享', '堂食舒服', '多人共享'), NOW(), NOW()),

-- 粉面、米饭与快捷主食
('PUBLIC', NULL, '砂锅米线', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('疲惫', '没胃口', '低落'), JSON_ARRAY('工作', '校园', '加班'), JSON_ARRAY('均衡', '补能', '暖胃'), JSON_ARRAY('云南菜', '粉面', '粥汤'), JSON_ARRAY('微辣', '鲜香'), JSON_ARRAY('快速', '堂食舒服', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '兰州牛肉面', JSON_ARRAY('早餐', '午餐', '晚餐', '夜宵'), JSON_ARRAY('疲惫', '没胃口'), JSON_ARRAY('工作', '校园', '旅行', '加班'), JSON_ARRAY('高蛋白', '补能', '暖胃'), JSON_ARRAY('粉面', '小吃'), JSON_ARRAY('清淡', '咸鲜', '鲜香'), JSON_ARRAY('快速', '少排队', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '重庆小面', JSON_ARRAY('早餐', '午餐', '晚餐', '夜宵'), JSON_ARRAY('烦躁', '疲惫', '开心'), JSON_ARRAY('工作', '校园', '旅行'), JSON_ARRAY('补能', '暖胃'), JSON_ARRAY('川菜', '粉面', '小吃'), JSON_ARRAY('中辣', '麻辣', '烟火气'), JSON_ARRAY('快速', '少排队', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '桂林米粉', JSON_ARRAY('早餐', '午餐', '晚餐'), JSON_ARRAY('疲惫', '没胃口'), JSON_ARRAY('工作', '校园', '旅行'), JSON_ARRAY('均衡', '补能'), JSON_ARRAY('粉面', '小吃'), JSON_ARRAY('微辣', '咸鲜', '鲜香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '酸辣粉', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('烦躁', '开心', '想奖励自己'), JSON_ARRAY('校园', '旅行', '夜宵'), JSON_ARRAY('补能'), JSON_ARRAY('川菜', '粉面', '小吃'), JSON_ARRAY('中辣', '酸甜', '麻辣'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '扬州炒饭', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('疲惫', '开心'), JSON_ARRAY('工作', '校园', '家里', '加班'), JSON_ARRAY('均衡', '补能'), JSON_ARRAY('江浙菜', '家常', '快餐'), JSON_ARRAY('咸鲜', '鲜香', '油香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '咖喱鸡肉饭', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '开心', '想放松'), JSON_ARRAY('工作', '校园', '家里'), JSON_ARRAY('高蛋白', '均衡', '补能'), JSON_ARRAY('东南亚菜', '快餐'), JSON_ARRAY('咖喱味', '鲜香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '韩式泡菜炒饭', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('疲惫', '开心'), JSON_ARRAY('工作', '校园', '加班'), JSON_ARRAY('均衡', '补能'), JSON_ARRAY('韩餐', '快餐'), JSON_ARRAY('辣', '咸鲜', '烟火气'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '鸡丝凉面', JSON_ARRAY('午餐', '晚餐', '夜宵'), JSON_ARRAY('烦躁', '没胃口'), JSON_ARRAY('工作', '校园', '夜宵'), JSON_ARRAY('高蛋白', '低油', '补能'), JSON_ARRAY('粉面', '小吃'), JSON_ARRAY('微辣', '咸鲜', '蒜香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '老北京炸酱面', JSON_ARRAY('午餐', '晚餐'), JSON_ARRAY('疲惫', '平静'), JSON_ARRAY('工作', '校园', '家里'), JSON_ARRAY('均衡', '补能'), JSON_ARRAY('粉面', '家常'), JSON_ARRAY('咸鲜', '酱香'), JSON_ARRAY('快速', '一人食', '少餐具'), NOW(), NOW()),

-- 粥汤、加餐与甜品
('PUBLIC', NULL, '海鲜粥', JSON_ARRAY('早餐', '午餐', '晚餐', '夜宵'), JSON_ARRAY('疲惫', '没胃口', '低落'), JSON_ARRAY('家里', '加班', '独处'), JSON_ARRAY('清淡', '高蛋白', '易消化', '暖胃'), JSON_ARRAY('粤菜', '海鲜', '粥汤'), JSON_ARRAY('清淡', '鲜香'), JSON_ARRAY('慢享', '一人食', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '银耳莲子羹', JSON_ARRAY('早餐', '下午茶', '夜宵', '加餐'), JSON_ARRAY('焦虑', '低落', '压力大', '想放松'), JSON_ARRAY('家里', '周末', '独处'), JSON_ARRAY('清淡', '低油', '低盐', '降火'), JSON_ARRAY('粥汤', '甜品'), JSON_ARRAY('甜', '清淡'), JSON_ARRAY('快速', '一人食', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '低糖红豆汤', JSON_ARRAY('早餐', '下午茶', '夜宵', '加餐'), JSON_ARRAY('疲惫', '想放松'), JSON_ARRAY('工作', '家里', '独处'), JSON_ARRAY('低油', '低盐', '低糖', '补能'), JSON_ARRAY('粥汤', '甜品'), JSON_ARRAY('甜', '清淡'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '水果酸奶坚果杯', JSON_ARRAY('早餐', '下午茶', '加餐'), JSON_ARRAY('焦虑', '低落', '想放松'), JSON_ARRAY('工作', '校园', '运动后', '通勤'), JSON_ARRAY('减脂', '低油', '均衡', '补能'), JSON_ARRAY('轻食', '甜品'), JSON_ARRAY('酸甜', '奶香'), JSON_ARRAY('快速', '外带方便', '少餐具', '适合边走边吃'), NOW(), NOW()),
('PUBLIC', NULL, '烤红薯', JSON_ARRAY('早餐', '下午茶', '夜宵', '加餐'), JSON_ARRAY('疲惫', '低落'), JSON_ARRAY('工作', '校园', '通勤', '旅行'), JSON_ARRAY('低油', '低盐', '补能', '易消化'), JSON_ARRAY('小吃', '素食'), JSON_ARRAY('甜', '烟火气'), JSON_ARRAY('快速', '外带方便', '少餐具', '适合边走边吃'), NOW(), NOW()),
('PUBLIC', NULL, '玉米鸡蛋杯', JSON_ARRAY('早餐', '下午茶', '加餐'), JSON_ARRAY('疲惫', '平静'), JSON_ARRAY('工作', '校园', '运动后'), JSON_ARRAY('减脂', '高蛋白', '低油', '均衡'), JSON_ARRAY('轻食', '快餐'), JSON_ARRAY('清淡', '咸鲜'), JSON_ARRAY('快速', '外带方便', '少餐具', '适合备餐'), NOW(), NOW()),
('PUBLIC', NULL, '茶叶蛋配香蕉', JSON_ARRAY('早餐', '下午茶', '加餐'), JSON_ARRAY('疲惫', '没胃口'), JSON_ARRAY('工作', '校园', '通勤', '旅行'), JSON_ARRAY('高蛋白', '低油', '补能'), JSON_ARRAY('小吃', '快餐'), JSON_ARRAY('咸鲜', '甜'), JSON_ARRAY('快速', '外带方便', '少餐具', '适合边走边吃'), NOW(), NOW()),
('PUBLIC', NULL, '越南鲜虾春卷', JSON_ARRAY('午餐', '下午茶', '加餐'), JSON_ARRAY('平静', '没胃口'), JSON_ARRAY('工作', '周末', '旅行'), JSON_ARRAY('减脂', '高蛋白', '低油', '均衡'), JSON_ARRAY('东南亚菜', '海鲜', '小吃'), JSON_ARRAY('清淡', '鲜香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '蒸饺拼盘', JSON_ARRAY('早餐', '午餐', '晚餐', '夜宵'), JSON_ARRAY('疲惫', '开心'), JSON_ARRAY('工作', '校园', '家里'), JSON_ARRAY('均衡', '补能'), JSON_ARRAY('小吃', '家常'), JSON_ARRAY('咸鲜', '鲜香'), JSON_ARRAY('快速', '外带方便', '多人共享'), NOW(), NOW()),
('PUBLIC', NULL, '烤冷面', JSON_ARRAY('早餐', '下午茶', '晚餐', '夜宵'), JSON_ARRAY('开心', '想奖励自己'), JSON_ARRAY('校园', '旅行', '夜宵'), JSON_ARRAY('补能'), JSON_ARRAY('东北菜', '小吃'), JSON_ARRAY('酸甜', '酱香', '烟火气'), JSON_ARRAY('快速', '外带方便', '适合边走边吃'), NOW(), NOW()),
('PUBLIC', NULL, '低糖抹茶酸奶', JSON_ARRAY('早餐', '下午茶', '加餐'), JSON_ARRAY('焦虑', '低落', '想放松'), JSON_ARRAY('工作', '校园', '独处'), JSON_ARRAY('减脂', '低油', '低盐', '低糖'), JSON_ARRAY('日料', '轻食', '甜品'), JSON_ARRAY('甜', '奶香'), JSON_ARRAY('快速', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '芒果西米露', JSON_ARRAY('下午茶', '夜宵', '加餐'), JSON_ARRAY('开心', '想放松', '想奖励自己'), JSON_ARRAY('周末', '聚餐', '旅行'), JSON_ARRAY('补能'), JSON_ARRAY('粤菜', '甜品'), JSON_ARRAY('甜', '奶香'), JSON_ARRAY('慢享', '外带方便', '一人食'), NOW(), NOW()),
('PUBLIC', NULL, '红豆糯米团', JSON_ARRAY('早餐', '下午茶', '加餐'), JSON_ARRAY('低落', '想放松'), JSON_ARRAY('工作', '校园', '旅行'), JSON_ARRAY('补能'), JSON_ARRAY('日料', '甜品', '小吃'), JSON_ARRAY('甜'), JSON_ARRAY('快速', '外带方便', '少餐具', '适合边走边吃'), NOW(), NOW());

SELECT ROW_COUNT() AS inserted_meal_count;

COMMIT;
