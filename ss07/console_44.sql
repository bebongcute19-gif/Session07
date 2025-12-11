create schema session_07_01;
set search_path to session_07_01;
CREATE TABLE book (
                      book_id SERIAL PRIMARY KEY,
                      title VARCHAR(255),
                      author VARCHAR(100),
                      genre VARCHAR(50),
                      price DECIMAL(10,2),
                      description TEXT,
                      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO book (title, author, genre, price, description)
VALUES
    ('Đắc Nhân Tâm', 'Dale Carnegie', 'Kỹ năng sống', 120000, 'Cuốn sách kinh điển về nghệ thuật giao tiếp và ứng xử.'),
    ('Harry Potter và Hòn Đá Phù Thủy', 'J.K. Rowling', 'Fantasy', 150000, 'Phần đầu tiên trong loạt truyện Harry Potter.'),
    ('Tuổi Trẻ Đáng Giá Bao Nhiêu', 'Rosie Nguyễn', 'Tự truyện', 95000, 'Hành trình khám phá bản thân của người trẻ.'),
    ('Lược Sử Thời Gian', 'Stephen Hawking', 'Khoa học', 180000, 'Giải thích các khái niệm vật lý vũ trụ cho người không chuyên.'),
    ('Nhà Giả Kim', 'Paulo Coelho', 'Triết lý sống', 110000, 'Câu chuyện về hành trình tìm kiếm vận mệnh của một chàng chăn cừu.'),
    ('Chí Phèo', 'Nam Cao', 'Văn học Việt Nam', 85000, 'Tác phẩm kinh điển phản ánh hiện thực xã hội Việt Nam.'),
    ('Sapiens: Lược Sử Loài Người', 'Yuval Noah Harari', 'Lịch sử', 200000, 'Khám phá lịch sử tiến hóa và phát triển của loài người.'),
    ('1984', 'George Orwell', 'Chính trị - Xã hội', 130000, 'Tiểu thuyết phản địa đàng nổi tiếng về chủ nghĩa toàn trị.'),
    ('Dế Mèn Phiêu Lưu Ký', 'Tô Hoài', 'Thiếu nhi', 70000, 'Cuốn truyện thiếu nhi nổi tiếng của văn học Việt Nam.'),
    ('Sherlock Holmes: Chiếc Nhẫn Đỏ', 'Arthur Conan Doyle', 'Trinh thám', 125000, 'Một trong những vụ án nổi tiếng của Sherlock Holmes.'),
    ('Totto-chan Bên Cửa Sổ', 'Tetsuko Kuroyanagi', 'Giáo dục', 95000, 'Câu chuyện về một ngôi trường đặc biệt ở Nhật Bản.'),
    ('Bố Già', 'Mario Puzo', 'Tiểu thuyết', 140000, 'Tác phẩm kinh điển về thế giới mafia.'),
    ('Không Gia Đình', 'Hector Malot', 'Văn học thiếu nhi', 100000, 'Câu chuyện cảm động về cậu bé Rémi.'),
    ('Chiến Tranh và Hòa Bình', 'Lev Tolstoy', 'Văn học Nga', 250000, 'Tác phẩm đồ sộ về chiến tranh và xã hội Nga.'),
    ('Người Bán Hàng Vĩ Đại Nhất Thế Giới', 'Og Mandino', 'Kinh doanh', 115000, 'Cuốn sách truyền cảm hứng về thành công và nghị lực.'),
    ('Hoàng Tử Bé', 'Antoine de Saint-Exupéry', 'Thiếu nhi', 90000, 'Câu chuyện triết lý qua góc nhìn trẻ thơ.'),
    ('Thép Đã Tôi Thế Đấy', 'Nikolai Ostrovsky', 'Cách mạng', 120000, 'Tiểu thuyết nổi tiếng về tinh thần cách mạng.'),
    ('Giết Con Chim Nhại', 'Harper Lee', 'Văn học Mỹ', 135000, 'Tác phẩm về công lý và phân biệt chủng tộc.'),
    ('Truyện Kiều', 'Nguyễn Du', 'Văn học cổ điển', 95000, 'Kiệt tác văn học Việt Nam với giá trị nhân văn sâu sắc.'),
    ('Những Người Khốn Khổ', 'Victor Hugo', 'Văn học Pháp', 220000, 'Tác phẩm kinh điển về tình yêu, công lý và lòng nhân ái.');

--Tạo các mục phù hợp
create index idx_pro_genre on book (genre);
CREATE EXTENSION pg_trgm;
CREATE EXTENSION btree_gin;
create index idx_pro_author_trgm on book using gin(author gin_trgm_ops);
drop index idx_pro_author_trgm;
EXPLAIN ANALYSE SELECT * FROM book WHERE author ILIKE '%Rowling%';
-- trước khi index
-- Seq Scan on book  (cost=0.00..1.25 rows=1 width=912) (actual time=0.012..0.021 rows=1.00 loops=1)
--   Filter: ((author)::text ~~* '%Rowling%'::text)
--   Rows Removed by Filter: 19
--   Buffers: shared hit=1
-- Planning:
--   Buffers: shared hit=7 dirtied=1
-- Planning Time: 0.550 ms
-- Execution Time: 0.029 ms

-- --sau khi index
-- Seq Scan on book  (cost=0.00..1.25 rows=1 width=912) (actual time=0.015..0.025 rows=1.00 loops=1)
--   Filter: ((author)::text ~~* '%Rowling%'::text)
--   Rows Removed by Filter: 19
--   Buffers: shared hit=1
-- Planning:
--   Buffers: shared hit=77 read=1 dirtied=1
-- Planning Time: 1.136 ms
-- Execution Time: 0.038 ms
drop index idx_pro_genre;
EXPLAIN ANALYSE SELECT * FROM book WHERE genre = 'Fantasy';
-- trước khi index
-- Seq Scan on book  (cost=0.00..1.25 rows=1 width=912) (actual time=0.008..0.009 rows=1.00 loops=1)
--   Filter: ((genre)::text = 'Fantasy'::text)
--   Rows Removed by Filter: 19
--   Buffers: shared hit=1
-- Planning:
--   Buffers: shared hit=6 dirtied=1
-- Planning Time: 0.548 ms
-- Execution Time: 0.017 ms

-- sau khi index
-- Seq Scan on book  (cost=0.00..1.25 rows=1 width=912) (actual time=0.008..0.009 rows=1.00 loops=1)
--   Filter: ((genre)::text = 'Fantasy'::text)
--   Rows Removed by Filter: 19
--   Buffers: shared hit=1
-- Planning:
--   Buffers: shared hit=9
-- Planning Time: 0.080 ms
-- Execution Time: 0.018 ms

--
create index idx_pro_genre on book (genre);
--
CREATE EXTENSION pg_trgm;
CREATE EXTENSION btree_gin;
create index idx_pro_title_trgm on book using gin(title gin_trgm_ops);
--
cluster book using idx_pro_genre;

-- - B-tree hiệu quả nhất cho truy vấn chính xác (=), như với genre.
-- - GIN phù hợp cho tìm kiếm toàn văn, đặc biệt với title và description.
-- - Hash index không được khuyến khích vì:
-- - Không hỗ trợ nhiều loại truy vấn.
-- - Không thể dùng cho ORDER BY, GROUP BY.
-- - Không được WAL-logged (trước PostgreSQL 10), gây rủi ro khi khôi phục.

