-- ================================================
-- สร้าง Database ใหม่
-- ================================================
CREATE DATABASE IF NOT EXISTS internships CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE internships;

-- ================================================
-- 1. student
-- ================================================
CREATE TABLE student (
    stdid       VARCHAR(11)  PRIMARY KEY,
    stdname     VARCHAR(100) NOT NULL,
    email       VARCHAR(100),
    phone       VARCHAR(15)
);

-- ================================================
-- 2. teacher
-- ================================================
CREATE TABLE teacher (
    tchID   VARCHAR(10)  PRIMARY KEY,
    tchname VARCHAR(100) NOT NULL,
    email   VARCHAR(100),
    phone   VARCHAR(15)
);

-- ================================================
-- 3. staff
-- ================================================
CREATE TABLE staff (
    staffid   VARCHAR(10)  PRIMARY KEY,
    staffname VARCHAR(100) NOT NULL,
    email     VARCHAR(100),
    phone     VARCHAR(15),
    tchID     VARCHAR(10),
    FOREIGN KEY (tchID) REFERENCES teacher(tchID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ================================================
-- 4. company
-- ================================================
CREATE TABLE company (
    companyid   VARCHAR(100) PRIMARY KEY,
    companyname VARCHAR(100) NOT NULL,
    email       VARCHAR(100),
    address     VARCHAR(200)
);

-- ================================================
-- 5. internship_request (รวมคอลัมน์เพิ่มเติมไว้เลย)
-- ================================================
CREATE TABLE internship_request (
    requestid        VARCHAR(10)  PRIMARY KEY,
    stdid            VARCHAR(11),
    companyid        VARCHAR(100),
    company_position VARCHAR(100),
    coordinator_name VARCHAR(100),
    company_tel      VARCHAR(20),
    duration         VARCHAR(50),
    start_date       DATE,
    end_date         DATE,
    internship_type  VARCHAR(50),
    student_year     TINYINT,
    student_major    VARCHAR(150),
    status           VARCHAR(50),
    tchID            VARCHAR(10),

    FOREIGN KEY (stdid)     REFERENCES student(stdid)   ON DELETE CASCADE  ON UPDATE CASCADE,
    FOREIGN KEY (companyid) REFERENCES company(companyid) ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (tchID)     REFERENCES teacher(tchID)   ON DELETE SET NULL ON UPDATE CASCADE
);

-- ================================================
-- 6. status_log
-- ================================================
CREATE TABLE status_log (
    logid     INT AUTO_INCREMENT PRIMARY KEY,
    requestid VARCHAR(10),
    stdid     VARCHAR(11),
    status    VARCHAR(50),
    staffID   VARCHAR(10),
    FOREIGN KEY (requestid) REFERENCES internship_request(requestid) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (stdid)     REFERENCES student(stdid)                ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (staffID)   REFERENCES staff(staffid)                ON DELETE SET NULL ON UPDATE CASCADE
);

-- ================================================
-- INSERT student
-- ================================================
INSERT INTO student (stdid, stdname, email, phone) VALUES
('67101010312','กิตติพงศ์ ศรีสุข',   'kittipong.s@g.swu.ac.th', '0865291743'),
('67101010487','พิมพ์ชนก วัฒนะ',     'pimchanok.w@g.swu.ac.th', '0941836205'),
('67101010521','ธนกฤต จันทรา',       'thanakrit.c@g.swu.ac.th', '0827619534'),
('67101010398','ณัฐธิดา บุญมี',      'nattida.b@g.swu.ac.th',   '0918473620'),
('67101010445','ปวีณา ทองดี',        'paveena.t@g.swu.ac.th',   '0895627138'),
('67101010588','ศุภชัย อินทร์แก้ว',  'supachai.i@g.swu.ac.th',  '0951738246'),
('67101010367','วราภรณ์ ศรีคำ',      'waraporn.s@g.swu.ac.th',  '0836492751'),
('67101010402','นพดล ศรีวิชัย',      'nopadon.s@g.swu.ac.th',   '0873129645'),
('67101010574','ชลธิชา ใจดี',        'chonticha.j@g.swu.ac.th', '0928451736'),
('67101010355','อิทธิพล แก้วทอง',    'ittipol.k@g.swu.ac.th',   '0962718453');

-- ================================================
-- INSERT teacher
-- ================================================
INSERT INTO teacher (tchID, tchname, email, phone) VALUES
('123','อาจารย์ ดร. ดิษฐ์ สุทธิวงศ์',                      'dit@g.swu.ac.th',        '0815550581'),
('124','อาจารย์ ดร. ฐิติ อติชาติชยากร',                     'thitik@g.swu.ac.th',     '026495000'),
('125','ผู้ช่วยศาสตราจารย์ ดร. วิภากร วัฒนสินธุ์',          'vipakorn@g.swu.ac.th',   '026495000'),
('126','อาจารย์ ดร. โชคธำรงค์ จงจอหอ',                     'chokthamrong@g.swu.ac.th','026495000'),
('127','อาจารย์โชติมา วัฒนะ',                               'chotimaw@g.swu.ac.th',   NULL),
('128','ผู้ช่วยศาสตราจารย์ ดร. ดุษฎี สีวังคำ',              'dussadee@g.swu.ac.th',   '026495000'),
('129','ผู้ช่วยศาสตราจารย์ ดร. ศศิพิมล ประพินพงศกร',        'sasipimol@g.swu.ac.th',  NULL),
('130','อาจารย์ ดร. ศุมรรษตรา แสนวา',                      'sumattra@g.swu.ac.th',   '0856179617');

-- ================================================
-- INSERT staff
-- ================================================
INSERT INTO staff (staffid, staffname, email, phone, tchID) VALUES
('STF001','อนุชา แสงทอง',   'anucha.staff@gmail.com',  '0819257346','123'),
('STF002','ศิริพร พูนสุข',  'siriporn.staff@gmail.com','0956824137','124'),
('STF003','วิทยา จันทร์ดี', 'witthaya.staff@gmail.com','0893175624','124'),
('STF004','กัญญา วงศ์ดี',   'kanya.staff@gmail.com',   '0937461825','124');

-- ================================================
-- INSERT company
-- ================================================
INSERT INTO company (companyid, companyname, email, address) VALUES
('0107546000156','MFEC Public Co., Ltd.',              '028217999',                                    '349 อาคารเอสเจ อินฟินิท วัน บิสซิเนส คอมเพล็กซ์ กรุงเทพฯ'),
('0105534078773','CDG Group',                          'corporate.brandingandcommunications@cdg.co.th','202 อาคารซีดีจี เฮาส์ กรุงเทพฯ'),
('0105473000036','Yip In Tsoi & Co., Ltd.',            'info@yipintsoi.com',                           '523 ถนนมหาพฤฒาราม กรุงเทพฯ'),
('0105529045455','Datapro Computer Systems Co., Ltd.', '027145995',                                    'ถนนศรีนครินทร์ กรุงเทพฯ'),
('0105545020976','Onelink Technology Co.,Ltd.',        'cs@onelink.co.th',                             'ถนนประดิษฐ์มนูธรรม กรุงเทพฯ'),
('0107565000549','G-ABLE Co., Ltd.',                   'contactcenter@g-able.com',                     'ถนนนนทรี กรุงเทพฯ'),
('0105538124621','Dataone Asia (Thailand) Co., Ltd.',  'dataoneinfo@d1asia.co.th',                     'พระราม 3 กรุงเทพฯ'),
('0105533030645','Professional Computer Co., Ltd.',    'helpdesk@pccth.com',                           'คลองเตย กรุงเทพฯ'),
('0105532053773','NTT Solutions (Thailand) Limited',   '022367227',                                    'รัชดาภิเษก กรุงเทพฯ'),
('0105495001213','IBM Thailand Co., Ltd.',             '022730041',                                    'ถนนพหลโยธิน กรุงเทพฯ');

-- ================================================
-- INSERT internship_request (พร้อมข้อมูลครบ)
-- ================================================
INSERT INTO internship_request
    (requestid, stdid, companyid, company_position, coordinator_name, company_tel, duration, start_date, end_date, internship_type, student_year, student_major, status, tchID)
VALUES
('5839201746','67101010312','0107546000156','นักพัฒนาซอฟต์แวร์',  'คุณสมชาย ใจดี',   '02-821-7999','4 เดือน','2026-05-01','2026-08-31','ฝึกงานรายวิชา',4,'สารสนเทศศึกษา','กำลังดำเนินการ','123'),
('7491026358','67101010312','0105534078773','นักวิเคราะห์ระบบ',    'คุณวิภา รักงาน',  '02-200-2002','3 เดือน','2026-05-01','2026-07-31','สหกิจศึกษา',    4,'สารสนเทศศึกษา','อนุมัติ',        '123'),
('3629184750','67101010487','0105473000036','ผู้ช่วยบรรณารักษ์',   'คุณนภา สวัสดี',   '02-300-3003','4 เดือน','2026-06-01','2026-09-30','ฝึกงานรายวิชา',3,'สารสนเทศศึกษา','ปฏิเสธ',         '124'),
('9182746503','67101010521','0105529045455','นักพัฒนาเว็บ',        'คุณธีระ มั่นใจ',  '02-714-5995','6 เดือน','2026-05-15','2026-11-15','สหกิจศึกษา',    4,'สารสนเทศศึกษา','กำลังดำเนินการ','125'),
('4759201836','67101010398','0105534078773','นักจัดการข้อมูล',     'คุณพรรณี ตั้งใจ', '02-200-2002','4 เดือน','2026-05-01','2026-08-31','สหกิจศึกษา',    4,'สารสนเทศศึกษา','อนุมัติ',        '124'),
('8201746395','67101010445','0107565000549','ผู้ช่วยวิศวกรระบบ',   'คุณอนันต์ ขยันดี','02-500-5005','2 เดือน','2026-06-01','2026-07-31','ฝึกงานรายวิชา',3,'สารสนเทศศึกษา','กำลังดำเนินการ','126'),
('1937465028','67101010588','0105545020976','นักพัฒนาแอปพลิเคชัน','คุณกมล สุขใจ',    '02-600-6006','3 เดือน','2026-05-01','2026-07-31','สหกิจศึกษา',    4,'สารสนเทศศึกษา','อนุมัติ',        '125'),
('6502918473','67101010367','0105538124621','นักจดหมายเหตุ',       'คุณศิริ ดีงาม',   '02-700-7007','4 เดือน','2026-06-01','2026-09-30','ฝึกงานรายวิชา',3,'สารสนเทศศึกษา','ปฏิเสธ',         '126'),
('2847591036','67101010402','0105533030645','ผู้ช่วย IT Support',  'คุณมานะ ใฝ่รู้',  '02-800-8008','5 เดือน','2026-05-01','2026-09-30','สหกิจศึกษา',    4,'สารสนเทศศึกษา','กำลังดำเนินการ','127'),
('7392018456','67101010574','0105495001213','นักวิเคราะห์ข้อมูล',  'คุณลัดดา สดใส',   '02-273-0041','3 เดือน','2026-05-01','2026-07-31','สหกิจศึกษา',    4,'สารสนเทศศึกษา','อนุมัติ',        '128'),
('5618293740','67101010355','0105532053773','นักพัฒนาระบบ',        'คุณชาญ ฉลาดดี',   '02-236-7227','6 เดือน','2026-05-15','2026-11-15','สหกิจศึกษา',    4,'สารสนเทศศึกษา','กำลังดำเนินการ','129');

-- ================================================
-- INSERT status_log
-- ================================================
INSERT INTO status_log (requestid, stdid, status) VALUES
('5839201746','67101010312','กำลังดำเนินการ'),
('7491026358','67101010312','อนุมัติ'),
('3629184750','67101010487','ปฏิเสธ'),
('9182746503','67101010521','กำลังดำเนินการ'),
('4759201836','67101010398','อนุมัติ'),
('8201746395','67101010445','กำลังดำเนินการ'),
('1937465028','67101010588','อนุมัติ'),
('6502918473','67101010367','ปฏิเสธ'),
('2847591036','67101010402','กำลังดำเนินการ'),
('7392018456','67101010574','อนุมัติ'),
('5618293740','67101010355','กำลังดำเนินการ');

-- ตรวจสอบผลลัพธ์
SELECT r.requestid, s.stdname, c.companyname, r.status, r.start_date, r.end_date
FROM internship_request r
LEFT JOIN student s ON r.stdid     = s.stdid
LEFT JOIN company c ON r.companyid = c.companyid;
