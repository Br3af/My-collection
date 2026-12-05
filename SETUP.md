# My Collection — ติดตั้งเว็บไซต์ออนไลน์

เว็บนี้ใช้ Supabase สำหรับระบบสมาชิกและฐานข้อมูล และ Vercel สำหรับเผยแพร่เว็บ

## A. สร้างฐานข้อมูล
1. สมัครที่ https://supabase.com/ แล้วสร้าง Project ใหม่
2. เข้า SQL Editor → New query
3. วางเนื้อหาจากไฟล์ `supabase-schema.sql` แล้วกด Run
4. ไปที่ Project Settings → API แล้วคัดลอก Project URL และ anon/public key

## B. เชื่อมต่อเว็บ
1. เปิด `index.html` ด้วยโปรแกรมแก้ไขข้อความ
2. ค้นหา `const URL='YOUR_SUPABASE_URL',KEY='YOUR_SUPABASE_ANON_KEY'`
3. ใส่ Project URL และ anon/public key ของโปรเจกต์ลงไป แล้วบันทึก
4. ใช้เฉพาะ anon/public key ในเว็บ ห้ามใส่ service_role key หรือรหัสผ่านฐานข้อมูล

## C. เผยแพร่ด้วย Vercel
1. สมัครที่ https://vercel.com/ และสร้าง GitHub repository
2. อัปโหลด `index.html` เข้า repository
3. ใน Vercel เลือก Add New → Project แล้ว Import repository
4. กด Deploy จะได้ URL เว็บไซต์ลงท้ายด้วย `.vercel.app`

## ฟังก์ชัน
- สมัครสมาชิก/เข้าสู่ระบบด้วยอีเมลและรหัสผ่าน
- ข้อมูลแยกตามบัญชีผู้ใช้ด้วย Row Level Security
- เพิ่ม แก้ไข ลบรายการของสะสม
- เก็บหมวดหมู่ ซีรีส์ ราคา วันที่ซื้อ สถานะ ลิงก์รูปภาพ และบันทึก
- ค้นหา กรอง เรียงลำดับ สรุปมูลค่ารวม และ Export CSV

## หมายเหตุ
- ต้องตั้งค่า Supabase และ Deploy ด้วยบัญชีของคุณก่อน เว็บจึงจะเป็นลิงก์ออนไลน์ที่ใช้งานได้จริง
- หากเปิดการยืนยันอีเมลใน Supabase ผู้สมัครต้องกดยืนยันอีเมลก่อนเข้าสู่ระบบ
- รูปภาพใช้ URL รูปภาพภายนอก ยังไม่ได้เปิดระบบอัปโหลดไฟล์รูป
