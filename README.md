# Ôn tập Linux

Repository chứa lời giải đề cương Linux theo thứ tự câu hỏi trong tài liệu ôn tập.

## Nội dung
- `GIAI_DE_CUONG_LINUX.md`: lời giải Câu 1–68 và 10 câu trang 5, có lệnh thực hiện, giải thích và lệnh kiểm tra.
- `scripts/`: các chương trình Shell Script dùng trong những câu thực hành.

## Cách chạy script
```bash
chmod +x scripts/*.sh
bash scripts/pheptoan.sh
```

Một số script cần quyền quản trị, ví dụ:
```bash
sudo bash scripts/tao_user.sh
```

## Lưu ý
Các thao tác phân vùng, quota, thay đổi mạng và bootloader chỉ nên thực hiện trong máy ảo. Thay các địa chỉ IP, tên card mạng và giá trị `xx` theo môi trường thực hành.
