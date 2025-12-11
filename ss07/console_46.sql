create schema session_07_03;
CREATE TABLE post (
                      post_id SERIAL PRIMARY KEY,
                      user_id INT NOT NULL,
                      content TEXT,
                      tags TEXT[],
                      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                      is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE post_like (
                           user_id INT NOT NULL,
                           post_id INT NOT NULL,
                           liked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                           PRIMARY KEY (user_id, post_id)
);
INSERT INTO post (user_id, content, tags, created_at, is_public) VALUES
                                                                     (1, 'Chào mọi người! Đây là bài viết đầu tiên của mình.', ARRAY['chào', 'giới thiệu'], '2025-12-01 08:00:00', TRUE),
                                                                     (2, 'Hôm nay trời đẹp quá!', ARRAY['thời tiết', 'cảm xúc'], '2025-12-01 09:15:00', TRUE),
                                                                     (3, 'Đọc xong cuốn sách "Dế Mèn Phiêu Lưu Ký", rất hay!', ARRAY['sách', 'review'], '2025-12-02 10:30:00', TRUE),
                                                                     (4, 'Ai có tài liệu học SQL không?', ARRAY['học tập', 'SQL'], '2025-12-02 11:45:00', TRUE),
                                                                     (5, 'Tối nay ăn gì nhỉ?', ARRAY['ẩm thực', 'hỏi'], '2025-12-03 12:00:00', TRUE),
                                                                     (1, 'Tôi vừa hoàn thành bài tập Python!', ARRAY['lập trình', 'Python'], '2025-12-03 13:20:00', TRUE),
                                                                     (2, 'Có ai thích nghe nhạc Trịnh không?', ARRAY['âm nhạc', 'Trịnh'], '2025-12-04 14:10:00', TRUE),
                                                                     (3, 'Đi chơi cuối tuần ở Tam Đảo rất vui!', ARRAY['du lịch', 'Tam Đảo'], '2025-12-04 15:30:00', TRUE),
                                                                     (4, 'Mình đang học thiết kế UI/UX.', ARRAY['thiết kế', 'UIUX'], '2025-12-05 16:45:00', TRUE),
                                                                     (5, 'Cần tìm nhóm học chung môn CSDL.', ARRAY['học nhóm', 'CSDL'], '2025-12-05 17:50:00', TRUE),
                                                                     (1, 'Bài viết này để chế độ riêng tư.', ARRAY['cá nhân'], '2025-12-06 08:00:00', FALSE),
                                                                     (2, 'Tâm trạng hôm nay hơi buồn.', ARRAY['cảm xúc'], '2025-12-06 09:10:00', TRUE),
                                                                     (3, 'Chia sẻ bài hát yêu thích.', ARRAY['âm nhạc'], '2025-12-07 10:20:00', TRUE),
                                                                     (4, 'Mẹo học tiếng Anh hiệu quả.', ARRAY['học tập', 'tiếng Anh'], '2025-12-07 11:30:00', TRUE),
                                                                     (5, 'Tôi vừa xem phim "Inside Out".', ARRAY['phim', 'review'], '2025-12-08 12:40:00', TRUE),
                                                                     (1, 'Cập nhật tiến độ dự án nhóm.', ARRAY['dự án', 'nhóm'], '2025-12-08 13:50:00', TRUE),
                                                                     (2, 'Thử nghiệm viết blog cá nhân.', ARRAY['blog', 'viết'], '2025-12-09 14:00:00', TRUE),
                                                                     (3, 'Đang học về PostgreSQL.', ARRAY['CSDL', 'PostgreSQL'], '2025-12-09 15:10:00', TRUE),
                                                                     (4, 'Chia sẻ ảnh chụp hoàng hôn.', ARRAY['ảnh', 'hoàng hôn'], '2025-12-10 16:20:00', TRUE),
                                                                     (5, 'Tổng kết năm 2025 của mình.', ARRAY['tổng kết', '2025'], '2025-12-10 17:30:00', TRUE);

INSERT INTO post_like (user_id, post_id, liked_at) VALUES
                                                       (2, 1, '2025-12-01 08:10:00'),
                                                       (3, 1, '2025-12-01 08:20:00'),
                                                       (1, 2, '2025-12-01 09:30:00'),
                                                       (4, 3, '2025-12-02 10:45:00'),
                                                       (5, 4, '2025-12-02 12:00:00'),
                                                       (2, 5, '2025-12-03 12:15:00'),
                                                       (3, 6, '2025-12-03 13:30:00'),
                                                       (4, 7, '2025-12-04 14:20:00'),
                                                       (5, 8, '2025-12-04 15:45:00'),
                                                       (1, 9, '2025-12-05 17:00:00'),
                                                       (2, 10, '2025-12-05 18:10:00'),
                                                       (3, 12, '2025-12-06 09:30:00'),
                                                       (4, 13, '2025-12-07 10:40:00'),
                                                       (5, 14, '2025-12-07 11:50:00'),
                                                       (1, 15, '2025-12-08 13:00:00'),
                                                       (2, 16, '2025-12-08 14:10:00'),
                                                       (3, 17, '2025-12-09 15:20:00'),
                                                       (4, 18, '2025-12-10 16:30:00'),
                                                       (5, 19, '2025-12-10 17:40:00'),
                                                       (1, 20, '2025-12-10 18:00:00');
--

CREATE EXTENSION pg_trgm;
CREATE EXTENSION btree_gin;
drop index idx_post_content_trgm;

SELECT * FROM pg_extension WHERE extname = 'pg_trgm';
-- Tạo chỉ mục GIN trên biểu thức LOWER(content)
CREATE INDEX idx_post_content_trgm ON post USING gin (content gin_trgm_ops);
EXPLAIN ANALYZE
SELECT * FROM post
WHERE is_public = TRUE AND LOWER(content) LIKE '%du lịch%';
-- sau khi tạo
-- Seq Scan on post  (cost=0.00..1.30 rows=1 width=81) (actual time=0.047..0.047 rows=0.00 loops=1)
--   Filter: (is_public AND (lower(content) ~~ '%du lịch%'::text))
--   Rows Removed by Filter: 20
--   Buffers: shared hit=1
-- Planning:
--   Buffers: shared hit=18
-- Planning Time: 0.815 ms
-- Execution Time: 0.058 ms
-- trước khi tạo
-- Seq Scan on post  (cost=0.00..1.30 rows=1 width=81) (actual time=0.030..0.030 rows=0.00 loops=1)
--   Filter: (is_public AND (lower(content) ~~ '%du lịch%'::text))
--   Rows Removed by Filter: 20
--   Buffers: shared hit=1
-- Planning:
--   Buffers: shared hit=6
-- Planning Time: 0.589 ms
-- Execution Time: 0.039 ms
--
CREATE INDEX idx_post_tags_gin ON post USING GIN (tags);
EXPLAIN ANALYZE
SELECT * FROM post WHERE tags @> ARRAY['travel'];
--trước khi khởi tạo
-- Seq Scan on post  (cost=0.00..1.25 rows=1 width=81) (actual time=0.356..0.356 rows=0.00 loops=1)
--   Filter: (tags @> '{travel}'::text[])
--   Rows Removed by Filter: 20
--   Buffers: shared hit=11
-- Planning:
--   Buffers: shared hit=86
-- Planning Time: 9.887 ms
-- Execution Time: 0.372 ms
-- sau khi khởi tạo
-- Seq Scan on post  (cost=0.00..1.25 rows=1 width=81) (actual time=0.020..0.020 rows=0.00 loops=1)
--   Filter: (tags @> '{travel}'::text[])
--   Rows Removed by Filter: 20
--   Buffers: shared hit=1
-- Planning:
--   Buffers: shared hit=46
-- Planning Time: 1.261 ms
-- Execution Time: 0.033 ms
--
CREATE INDEX idx_post_recent_public
    ON post(created_at DESC)
    WHERE is_public = TRUE;
EXPLAIN ANALYZE
SELECT * FROM post
WHERE is_public = TRUE AND created_at >= NOW() - INTERVAL '7 days';
--trước khi tạo
-- Seq Scan on post  (cost=0.00..1.35 rows=3 width=81) (actual time=0.012..0.015 rows=13.00 loops=1)
--   Filter: (is_public AND (created_at >= (now() - '7 days'::interval)))
--   Rows Removed by Filter: 7
--   Buffers: shared hit=1
-- Planning Time: 0.091 ms
-- Execution Time: 0.027 ms
--sau khi tạo
-- Seq Scan on post  (cost=0.00..1.35 rows=3 width=81) (actual time=0.017..0.020 rows=13.00 loops=1)
--   Filter: (is_public AND (created_at >= (now() - '7 days'::interval)))
--   Rows Removed by Filter: 7
--   Buffers: shared hit=1
-- Planning:
--   Buffers: shared hit=19 read=1
-- Planning Time: 1.019 ms
--Tạo chỉ mục (user_id, created_at DESC)
CREATE INDEX idx_post_user_created ON post(user_id, created_at DESC);
EXPLAIN ANALYZE
SELECT * FROM post
WHERE user_id IN (2, 3, 5)
ORDER BY created_at DESC
LIMIT 50;
--sau khi index
-- Limit  (cost=1.30..1.31 rows=3 width=81) (actual time=0.029..0.030 rows=12.00 loops=1)
--   Buffers: shared hit=1
--   ->  Sort  (cost=1.30..1.31 rows=3 width=81) (actual time=0.028..0.028 rows=12.00 loops=1)
--         Sort Key: created_at DESC
--         Sort Method: quicksort  Memory: 26kB
--         Buffers: shared hit=1
--         ->  Seq Scan on post  (cost=0.00..1.27 rows=3 width=81) (actual time=0.015..0.017 rows=12.00 loops=1)
-- "              Filter: (user_id = ANY ('{2,3,5}'::integer[]))"
--               Rows Removed by Filter: 8
--               Buffers: shared hit=1
-- Planning:
--   Buffers: shared hit=75 read=1 dirtied=2
-- Planning Time: 1.467 ms
-- Execution Time: 0.051 ms
--trước khi index
-- Limit  (cost=1.30..1.31 rows=3 width=81) (actual time=0.021..0.023 rows=12.00 loops=1)
--   Buffers: shared hit=1
--   ->  Sort  (cost=1.30..1.31 rows=3 width=81) (actual time=0.021..0.022 rows=12.00 loops=1)
--         Sort Key: created_at DESC
--         Sort Method: quicksort  Memory: 26kB
--         Buffers: shared hit=1
--         ->  Seq Scan on post  (cost=0.00..1.27 rows=3 width=81) (actual time=0.010..0.013 rows=12.00 loops=1)
-- "              Filter: (user_id = ANY ('{2,3,5}'::integer[]))"
--               Rows Removed by Filter: 8
--               Buffers: shared hit=1
-- Planning:
--   Buffers: shared hit=6
-- Planning Time: 0.663 ms
-- Execution Time: 0.037 ms


