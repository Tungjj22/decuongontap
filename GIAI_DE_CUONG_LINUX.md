# GIẢI ĐỀ CƯƠNG ÔN TẬP LINUX

Tài liệu giải theo đúng thứ tự đề cương: Câu 1–68 ở các trang 1–4 và 10 câu ở trang 5.

## Cách sử dụng

- Mở Terminal và nhập từng lệnh theo thứ tự.
- Các lệnh có `sudo` cần quyền quản trị. Nếu đang đăng nhập bằng `root`, có thể bỏ `sudo`.
- Các câu thay đổi phân vùng, quota, địa chỉ mạng, dịch vụ mạng và bootloader nên làm trong **máy ảo có snapshot**, không làm trên máy đang dùng.
- Đề có một số nội dung thuộc Linux/RHEL đời cũ (RPM, PORTMAP, LILO). Trên Ubuntu hiện nay, tên gói/lệnh có thể khác. Tài liệu ghi chú tại từng câu.
- Trong các câu có `xx`, thay `xx` bằng số được đề yêu cầu. Trong câu có `192.168.xx.yy`, thay bằng địa chỉ IP thật của máy được phép truy cập.

---

# PHẦN I – QUẢN LÝ NGƯỜI DÙNG, NHÓM VÀ QUYỀN

## Câu 1. Trong home directory của root tạo thư mục `baitap`

**Thực hiện:**
```bash
sudo mkdir -p /root/baitap
```
Nếu đang đăng nhập root:
```bash
mkdir -p /root/baitap
```

**Giải thích:** `/root` là thư mục chính của người dùng root. `mkdir` tạo thư mục; `-p` không báo lỗi nếu thư mục đã tồn tại.

**Kiểm tra:**
```bash
ls -ld /root/baitap
```

## Câu 2. Xem `/etc/passwd`, đếm người dùng do hệ thống tạo và kiểm tra UID=100

**Xem nội dung:**
```bash
cat /etc/passwd
```

Mỗi dòng có các trường, ngăn cách bởi dấu `:`. Trường thứ 3 là UID.

**Đếm tài khoản hệ thống:** Trên Ubuntu/Debian thông thường, tài khoản hệ thống có UID nhỏ hơn 1000:
```bash
awk -F: '$3 < 1000 {n++} END {print n+0}' /etc/passwd
```
Trên một số bản Linux cũ, ngưỡng có thể là 500. Khi làm bài, ghi rõ ngưỡng theo hệ điều hành đang dùng.

**Kiểm tra có UID=100 hay không:**
```bash
awk -F: '$3 == 100 {print; found=1} END {if (!found) print "Khong co UID=100"}' /etc/passwd
```

**Kiểm tra riêng:**
```bash
grep -E '^[^:]+:[^:]*:100:' /etc/passwd
```

## Câu 3. Đếm người dùng có UID=100 và GID=100, ghi vào `/root/baitap/dsuser`

**Thực hiện:**
```bash
sudo awk -F: '$3 == 100 && $4 == 100 {print}' /etc/passwd | sudo tee /root/baitap/dsuser
```

**Đếm số người dùng thỏa mãn:**
```bash
awk -F: '$3 == 100 && $4 == 100 {n++} END {print n+0}' /etc/passwd
```

**Giải thích:** `$3` là UID, `$4` là GID. Điều kiện `&&` nghĩa là đồng thời thỏa mãn cả hai.

**Kiểm tra nội dung file:**
```bash
sudo cat /root/baitap/dsuser
```

## Câu 4. Xem `/etc/group` và đếm nhóm do hệ thống tạo

**Xem danh sách nhóm:**
```bash
cat /etc/group
```

**Đếm nhóm hệ thống trên Ubuntu/Debian (GID nhỏ hơn 1000):**
```bash
awk -F: '$3 < 1000 {n++} END {print n+0}' /etc/group
```

**Kiểm tra GID và tên nhóm:**
```bash
awk -F: '$3 < 1000 {print $1, $3}' /etc/group
```

## Câu 5. Tạo các nhóm `hocvien`, `admin`, `user`

```bash
sudo groupadd hocvien
sudo groupadd admin
sudo groupadd user
```

Nếu báo nhóm đã tồn tại thì không cần tạo lại.

**Kiểm tra:**
```bash
getent group hocvien admin user
```

## Câu 6. Tạo hv1, hv2, hv3 thuộc hocvien; user1, user2 thuộc user; mật khẩu 123456

```bash
sudo useradd -m -g hocvien hv1
sudo useradd -m -g hocvien hv2
sudo useradd -m -g hocvien hv3

sudo useradd -m -g user user1
sudo useradd -m -g user user2
```

Đặt mật khẩu cho từng người dùng:
```bash
sudo passwd hv1
sudo passwd hv2
sudo passwd hv3
sudo passwd user1
sudo passwd user2
```
Khi được hỏi, nhập `123456` hai lần cho từng tài khoản. Linux có thể cảnh báo mật khẩu yếu trong môi trường thực hành.

**Kiểm tra:**
```bash
id hv1
id hv2
id hv3
id user1
id user2
```

## Câu 7. Hủy người dùng hv3 trong nhóm hocvien

```bash
sudo userdel -r hv3
```

**Giải thích:** `userdel` xóa tài khoản; `-r` xóa cả thư mục home và mail spool của tài khoản đó.

**Kiểm tra:**
```bash
getent passwd hv3
```
Nếu không có kết quả thì tài khoản đã bị xóa.

## Câu 8. Cấp quyền cho `dsuser`: chủ sở hữu đọc/ghi, nhóm đọc, người khác không có quyền

```bash
sudo chmod 640 /root/baitap/dsuser
```

**Giải thích:** `6 = đọc + ghi`, `4 = đọc`, `0 = không quyền`; vì vậy `640` đúng với yêu cầu.

**Kiểm tra:**
```bash
ls -l /root/baitap/dsuser
stat -c '%A %a %n' /root/baitap/dsuser
```
Kết quả quyền dạng số cần là `640`.

## Câu 9. Đặt quyền mặc định: chủ đọc/ghi, nhóm đọc, người khác không quyền; thử tạo file và thư mục

Đặt umask:
```bash
umask 027
```

**Giải thích:** Với file mới thường có quyền cơ sở 666, trừ umask 027 còn 640. Với thư mục mới thường có quyền cơ sở 777, trừ umask 027 còn 750.

**Thử tạo:**
```bash
touch file_thu.txt
mkdir thu_muc
```

**Kiểm tra:**
```bash
ls -l file_thu.txt
ls -ld thu_muc
umask
```
Kết quả thường thấy: file `640`, thư mục `750`. Umask chỉ áp dụng cho tiến trình/phiên shell hiện tại; muốn dùng lâu dài cần đặt trong file cấu hình đăng nhập.

## Câu 10. Đăng nhập user1 và thử truy cập `dsuser`

File đang ở `/root/baitap/dsuser`. Thư mục `/root` thường không cho user thường đi xuyên qua, vì vậy user1 có thể không truy cập được dù quyền file cho phép đọc theo nhóm.

**Chuyển sang user1:**
```bash
su - user1
```

**Thử đọc:**
```bash
cat /root/baitap/dsuser
```

**Thoát về tài khoản trước:**
```bash
exit
```

**Kiểm tra quyền các thư mục cha:**
```bash
namei -l /root/baitap/dsuser
```
Kết luận phải dựa trên quyền thực tế của file, nhóm sở hữu và các thư mục cha. Đề chưa yêu cầu thay đổi quyền `/root`.

## Câu 11. Kiểm tra `/home` có phải mount point riêng không; nếu không thì tạo partition và mount

**Kiểm tra:**
```bash
findmnt /home
df -hT /home
lsblk -f
```

Nếu `/home` không nằm trên phân vùng riêng, đề yêu cầu tạo phân vùng mới. Phần tạo phân vùng phụ thuộc ổ đĩa còn trống và tên thiết bị trên máy, không thể điền cố định `/dev/sdb1` cho mọi máy.

**Các bước tổng quát trong máy ảo:**
1. Chụp snapshot máy ảo và bảo đảm có ổ đĩa phụ/dung lượng trống.
2. Xác định đúng ổ đĩa:
   ```bash
   lsblk
   ```
3. Dùng công cụ phân vùng phù hợp với hệ thống, ví dụ:
   ```bash
   sudo fdisk /dev/sdb
   ```
   Tạo phân vùng mới trong phần dung lượng trống, ghi lại thay đổi rồi thoát.
4. Định dạng phân vùng mới (chỉ thay `/dev/sdb1` bằng phân vùng vừa tạo):
   ```bash
   sudo mkfs.ext4 /dev/sdb1
   ```
5. Sao lưu dữ liệu `/home` trước khi mount phân vùng mới. Không mount đè lên `/home` khi chưa sao lưu dữ liệu.
6. Mount thử:
   ```bash
   sudo mount /dev/sdb1 /home
   ```
7. Kiểm tra:
   ```bash
   findmnt /home
   df -hT /home
   ```

Muốn tự mount sau khi khởi động lại phải cấu hình `/etc/fstab` bằng UUID. Không tự ý chép một dòng fstab mẫu khi chưa biết UUID và loại filesystem của máy.

## Câu 12. Tạo nhóm hocvien, admin và các tài khoản theo đề

```bash
sudo groupadd hocvien
sudo groupadd admin

sudo useradd -m -g hocvien hv1
sudo useradd -m -g hocvien hv2
sudo useradd -m -g hocvien hv3

sudo useradd -m -g admin admin1
sudo useradd -m -g admin admin2

sudo passwd hv1
sudo passwd hv2
sudo passwd hv3
sudo passwd admin1
sudo passwd admin2
```
Đặt mật khẩu `123456` cho mỗi tài khoản khi được hỏi.

**Kiểm tra:**
```bash
id hv1
id hv2
id hv3
id admin1
id admin2
```

## Câu 13. Đặt mô tả cho admin1 và admin2

```bash
sudo usermod -c "Người dùng quản trị hệ thống" admin1
sudo usermod -c "Người dùng quản trị hệ thống" admin2
```

**Kiểm tra:**
```bash
getent passwd admin1
getent passwd admin2
```
Mô tả nằm ở trường thứ 5 của kết quả.

## Câu 14. Cấu hình quota cho `/home`, giới hạn mỗi user hocvien 10 KB

Quota cần filesystem hỗ trợ và được bật trên phân vùng chứa `/home`. Cách cấu hình cụ thể phụ thuộc filesystem. Ví dụ dưới đây dành cho phân vùng **ext4**.

**Kiểm tra filesystem chứa /home:**
```bash
findmnt -no SOURCE,FSTYPE,OPTIONS /home
```

Với ext4, cần bật tùy chọn quota `usrquota` khi mount phân vùng `/home`, sau đó remount hoặc khởi động lại. Việc chỉnh `/etc/fstab` phải dựa đúng dòng đang có; không thay thế tùy tiện các tùy chọn hiện tại.

Cài công cụ quota trên Ubuntu/Debian:
```bash
sudo apt update
sudo apt install quota
```

Sau khi đã bật quota và khởi tạo quota database theo hướng dẫn của bản Linux đang dùng, cấp giới hạn cho từng user:
```bash
sudo setquota -u hv1 10 10 0 0 /home
sudo setquota -u hv2 10 10 0 0 /home
sudo setquota -u hv3 10 10 0 0 /home
```
Hai số `10 10` là soft limit và hard limit theo KB trong ví dụ này. Giới hạn 10 KB rất nhỏ, phù hợp bài thực hành chứ không phù hợp sử dụng thật.

**Kiểm tra:**
```bash
sudo quota -u hv1
sudo quota -u hv2
sudo quota -u hv3
sudo repquota -u /home
```

## Câu 15. Cấp quota 20 KB cho mỗi user nhóm admin

```bash
sudo setquota -u admin1 20 20 0 0 /home
sudo setquota -u admin2 20 20 0 0 /home
```

**Kiểm tra:**
```bash
sudo quota -u admin1
sudo quota -u admin2
sudo repquota -u /home
```

## Câu 16. Khi vượt quota thì thông báo và sau một tuần hủy dữ liệu

Quota Linux có cơ chế soft limit, hard limit và thời gian ân hạn (grace period). Khi vượt soft limit, hệ thống có thể cho dùng tiếp trong thời gian ân hạn và cảnh báo; hết thời gian thì không cho ghi vượt giới hạn. **Quota không tự động xóa dữ liệu sau một tuần.**

Xem thời gian ân hạn:
```bash
sudo repquota -ug /home
```

Thiết lập thời gian ân hạn theo công cụ quota của hệ thống (ví dụ):
```bash
sudo edquota -t
```
Trong màn hình chỉnh sửa, đặt thời gian grace cho block là `7days` nếu filesystem/quota hỗ trợ. Lưu và thoát theo trình soạn thảo đang mở.

**Kiểm tra:**
```bash
sudo repquota -ug /home
```

**Lưu ý theo đúng khả năng của Linux:** phần “hủy dữ liệu sau một tuần” không được thực hiện tự động bởi quota. Không nên tự động xóa file người dùng vì có nguy cơ mất dữ liệu; đề bài cần giảng viên cung cấp thêm cách xử lý nếu bắt buộc phải có chức năng xóa.

## Câu 17. Đăng nhập hv1 và lưu dữ liệu vượt 10 KB

```bash
su - hv1
```

Tạo file thử lớn hơn 10 KB:
```bash
dd if=/dev/zero of="$HOME/test10k.dat" bs=1024 count=20
```

**Kiểm tra:**
```bash
du -k "$HOME/test10k.dat"
quota -u hv1
```
Nếu quota đã bật và áp đúng filesystem, thao tác ghi có thể bị cảnh báo hoặc bị từ chối khi vượt hard limit. Thoát:
```bash
exit
```

## Câu 18. Đăng nhập admin1 và lưu dữ liệu vượt 20 KB

```bash
su - admin1
dd if=/dev/zero of="$HOME/test20k.dat" bs=1024 count=30
```

**Kiểm tra:**
```bash
du -k "$HOME/test20k.dat"
quota -u admin1
```
Nếu quota được cấu hình đúng, kết quả sẽ thể hiện dung lượng đã dùng và giới hạn. Thoát:
```bash
exit
```

## Câu 19. Lặp lại yêu cầu quyền mặc định của Câu 9

```bash
umask 027
touch file_cau19.txt
mkdir thu_muc_cau19
```

**Kiểm tra:**
```bash
stat -c '%a %n' file_cau19.txt thu_muc_cau19
```
Thông thường file là `640`, thư mục là `750`.

## Câu 20. Theo dõi và thống kê sử dụng tài nguyên hệ thống của User

Xem các tiến trình của một user:
```bash
ps -u hv1
```

Xem CPU và RAM theo thời gian thực của user:
```bash
top -u hv1
```

Xem dung lượng thư mục home:
```bash
sudo du -sh /home/hv1
```

Xem thông tin quota:
```bash
sudo quota -u hv1
```

**Kiểm tra:** chạy lần lượt các lệnh trên và đối chiếu tên user, tiến trình, mức dùng CPU/RAM và dung lượng thư mục.

---

# PHẦN II – PHÂN VÙNG, MẠNG VÀ DỊCH VỤ

## Câu 21. Chia đĩa thành các partition `/`, `/var`, `/usr`, `/swap`, `/home`

Đây là thao tác cài đặt/phân vùng đĩa. Nên thực hiện trong máy ảo mới hoặc ổ đĩa thử nghiệm vì chọn nhầm ổ có thể xóa toàn bộ dữ liệu.

Khi cài Linux, chọn phân vùng thủ công và tạo các mount point:
- `/` : phân vùng gốc.
- `/var` : dữ liệu thay đổi thường xuyên của hệ thống.
- `/usr` : chương trình và thư viện.
- `swap` : vùng hoán đổi, không phải thư mục mount thông thường.
- `/home` : dữ liệu người dùng.

**Kiểm tra sau khi cài:**
```bash
lsblk -f
df -hT
swapon --show
```

Đề không cho dung lượng từng phân vùng nên không thể xác định chính xác kích thước cần chia.

## Câu 22. Xem bảng routing, lưu vào `/root/routing`, tìm default gateway và địa chỉ đường mạng

```bash
ip route
```

Lưu kết quả:
```bash
ip route | sudo tee /root/routing
```

**Kiểm tra file:**
```bash
sudo cat /root/routing
```

Cách đọc:
- Dòng bắt đầu bằng `default via ...` cho biết default gateway.
- Dòng dạng `192.168.x.0/24 dev ...` cho biết địa chỉ đường mạng và độ dài prefix.

Có thể xem thêm:
```bash
ip route show
```

## Câu 23. Tìm tập tin ping và ping hai địa chỉ

Tìm vị trí lệnh:
```bash
which ping
```
Hoặc:
```bash
command -v ping
```

Kiểm tra kết nối:
```bash
ping -c 4 172.29.8.2
ping -c 4 172.29.8.10
```

**Kiểm tra:** Nếu có dòng trả lời `bytes from ...` là có phản hồi. Nếu báo timeout hoặc unreachable thì kết nối chưa thành công. Kết quả còn phụ thuộc mạng và máy đích có cho phép ping hay không.

## Câu 24. Xóa default gateway, thử ping rồi thêm lại

Xem gateway hiện tại:
```bash
ip route
```

Xóa default route:
```bash
sudo ip route del default
```

Thử:
```bash
ping -c 4 172.29.8.2
ping -c 4 172.29.8.10
```

Thêm lại gateway (thay bằng gateway và card mạng thật của máy):
```bash
sudo ip route add default via 192.168.10.1
```

**Kiểm tra:**
```bash
ip route
ping -c 4 172.29.8.2
```
Nếu máy có đường mạng nội bộ trực tiếp đến địa chỉ đích thì ping có thể vẫn được khi xóa default gateway. Không nên kết luận mọi ping đều phải mất.

## Câu 25. Xóa địa chỉ đường mạng, thử ping rồi thêm lại

Xem bảng route:
```bash
ip route
```

Ví dụ nếu route mạng là `192.168.10.0/24` trên `eth0`:
```bash
sudo ip route del 192.168.10.0/24 dev eth0
```

Thử ping hai địa chỉ:
```bash
ping -c 4 172.29.8.2
ping -c 4 172.29.8.10
```

Thêm lại route (thay mạng và card mạng theo kết quả máy thật):
```bash
sudo ip route add 192.168.10.0/24 dev eth0
```

**Kiểm tra:**
```bash
ip route
```
Không dùng nguyên ví dụ nếu mạng/card mạng máy bạn khác.

## Câu 26. Thay đổi tên máy tính bằng các cách khác nhau

Đổi tên lâu dài trên hệ thống dùng systemd:
```bash
sudo hostnamectl set-hostname maylinux
```

Xem tên:
```bash
hostname
hostnamectl
cat /etc/hostname
```

Đổi tạm thời (có thể mất sau khi khởi động lại):
```bash
sudo hostname tenmaytam
```

**Kiểm tra:**
```bash
hostname
```

## Câu 27. Thay đổi địa chỉ IP bằng các cách khác nhau

Xem card mạng và IP hiện tại:
```bash
ip addr
```

Cách tạm thời bằng `ip` (thay `eth0` bằng tên card mạng thực tế):
```bash
sudo ip addr add 192.168.10.20/24 dev eth0
```

Xóa địa chỉ vừa thêm:
```bash
sudo ip addr del 192.168.10.20/24 dev eth0
```

Trên máy Linux cũ có thể có `ifconfig`:
```bash
sudo ifconfig eth0 192.168.10.20 netmask 255.255.255.0
```

**Kiểm tra:**
```bash
ip addr show
```
Đây là cách thay đổi tạm thời. Cấu hình lâu dài phụ thuộc NetworkManager, Netplan hoặc công cụ mạng của bản Linux.

## Câu 28. Đặt IP 192.168.10.xx, khởi động lại và xem routing

Thay `xx` bằng số thứ tự máy. Xác định card mạng:
```bash
ip link
```

Ví dụ card mạng là `eth0`, đặt IP tạm thời:
```bash
sudo ip addr flush dev eth0
sudo ip addr add 192.168.10.xx/24 dev eth0
sudo ip link set eth0 up
sudo ip route replace default via 192.168.10.1
```

Thay `xx` bằng số thật, không gõ nguyên chữ `xx`.

**Kiểm tra trước khi khởi động lại:**
```bash
ip addr show eth0
ip route
```

Sau khi khởi động lại:
```bash
ip addr
ip route
```
Nếu cấu hình bằng lệnh `ip addr` thì thường chỉ có hiệu lực tạm thời và có thể mất sau reboot. Để giữ IP cần cấu hình bằng công cụ quản lý mạng của hệ điều hành.

## Câu 29. Kiểm tra SSH; nếu chưa có thì cài OpenSSH server

Kiểm tra dịch vụ:
```bash
systemctl status ssh
systemctl status sshd
```

Trên Ubuntu/Debian:
```bash
sudo apt update
sudo apt install openssh-server
sudo systemctl enable --now ssh
```

Trên hệ thống dùng RPM (RHEL/CentOS/Fedora):
```bash
rpm -q openssh-server
sudo rpm -ivh openssh-server-version.rpm
sudo systemctl enable --now sshd
```
Tên file RPM phải đúng với file cài đặt thực tế; không gõ nguyên `version` nếu không có file đó.

**Kiểm tra:**
```bash
systemctl status ssh
systemctl status sshd
ss -tln | grep ':22'
```

## Câu 30. Cấu hình DHCP cấp IP từ 192.168.10.100 đến 192.168.10.150

Ví dụ Ubuntu/Debian dùng ISC DHCP Server.

Cài đặt:
```bash
sudo apt update
sudo apt install isc-dhcp-server
```

Mở file cấu hình:
```bash
sudo nano /etc/dhcp/dhcpd.conf
```

Thêm cấu hình mẫu (điều chỉnh subnet, gateway, DNS theo mạng thực tế):
```conf
subnet 192.168.10.0 netmask 255.255.255.0 {
    range 192.168.10.100 192.168.10.150;
    option routers 192.168.10.1;
    option subnet-mask 255.255.255.0;
    option domain-name-servers 8.8.8.8;
}
```

Chọn card mạng phục vụ DHCP trong file `/etc/default/isc-dhcp-server`, ví dụ:
```conf
INTERFACESv4="eth0"
```

Khởi động lại:
```bash
sudo systemctl restart isc-dhcp-server
```

**Kiểm tra:**
```bash
sudo systemctl status isc-dhcp-server
sudo journalctl -u isc-dhcp-server --no-pager
```
Chỉ bật DHCP server trên mạng/lab mà bạn quản lý. Không chạy DHCP tùy tiện trên mạng trường học hoặc mạng gia đình đang có DHCP khác.

## Câu 31. Kiểm tra và cài NFS bằng rpm nếu chưa có

Kiểm tra gói trên hệ RPM:
```bash
rpm -q nfs-utils
```

Cài từ file RPM đã có:
```bash
sudo rpm -ivh nfs-utils-version.rpm
```

Trên Ubuntu/Debian:
```bash
sudo apt update
sudo apt install nfs-kernel-server nfs-common
```

**Kiểm tra:**
```bash
dpkg -l | grep nfs
```
hoặc:
```bash
rpm -q nfs-utils
```

## Câu 32. Kiểm tra và cài PORTMAP nếu chưa có

PORTMAP là tên dịch vụ cũ. Trên nhiều Linux hiện nay, dịch vụ tương ứng là `rpcbind`.

Kiểm tra:
```bash
systemctl status rpcbind
```

Ubuntu/Debian:
```bash
sudo apt update
sudo apt install rpcbind
sudo systemctl enable --now rpcbind
```

Hệ RPM:
```bash
rpm -q rpcbind
sudo yum install rpcbind
```

**Kiểm tra:**
```bash
systemctl status rpcbind
rpcinfo -p localhost
```

## Câu 33. Export `/usr/share` chỉ cho máy 192.168.xx.yy mount vào `/mnt/share`

Trên NFS Server, mở file:
```bash
sudo nano /etc/exports
```

Thêm dòng (thay `xx.yy` bằng IP máy khách thật):
```conf
/usr/share 192.168.xx.yy(ro,sync)
```

Áp dụng:
```bash
sudo exportfs -ra
sudo systemctl restart nfs-kernel-server
```
Trên hệ RHEL/CentOS, tên dịch vụ thường là `nfs-server`.

Trên máy khách, tạo mount point và mount:
```bash
sudo mkdir -p /mnt/share
sudo mount IP_NFS_SERVER:/usr/share /mnt/share
```

**Kiểm tra trên server:**
```bash
sudo exportfs -v
```
**Kiểm tra trên client:**
```bash
findmnt /mnt/share
ls /mnt/share
```
`ro` nghĩa là chỉ đọc.

## Câu 34. Export `/soft` quyền RW cho mạng 192.168.xx.0/24 vào `/mnt/soft`

Trên server:
```bash
sudo mkdir -p /soft
sudo nano /etc/exports
```

Thêm:
```conf
/soft 192.168.xx.0/24(rw,sync)
```

Áp dụng:
```bash
sudo exportfs -ra
sudo exportfs -v
```

Trên máy khách:
```bash
sudo mkdir -p /mnt/soft
sudo mount IP_NFS_SERVER:/soft /mnt/soft
```

**Kiểm tra:**
```bash
findmnt /mnt/soft
touch /mnt/soft/kiem_tra.txt
ls -l /mnt/soft
```
Thử ghi chỉ thành công nếu quyền thư mục và cấu hình NFS cho phép. Chỉ dùng `rw` trong mạng lab được phép.

## Câu 35. Dùng rpcinfo kiểm tra NFS

```bash
rpcinfo -p localhost
```

Lọc các dòng liên quan NFS:
```bash
rpcinfo -p localhost | grep nfs
```

**Kiểm tra dịch vụ:**
```bash
systemctl status nfs-server
```
Trên Ubuntu có thể tên dịch vụ là `nfs-kernel-server`.

## Câu 36. Dùng rpcinfo kiểm tra PORTMAP

```bash
rpcinfo -p localhost
```

Tìm dịch vụ portmapper:
```bash
rpcinfo -p localhost | grep portmapper
```

**Kiểm tra:**
```bash
systemctl status rpcbind
```

## Câu 37. Kiểm tra và xử lý lỗi trên NFS Server

Kiểm tra dịch vụ:
```bash
sudo systemctl status nfs-server
```
Trên Ubuntu:
```bash
sudo systemctl status nfs-kernel-server
```

Xem log:
```bash
sudo journalctl -u nfs-server --no-pager
sudo journalctl -u nfs-kernel-server --no-pager
```

Kiểm tra file export và áp dụng lại:
```bash
sudo cat /etc/exports
sudo exportfs -rav
sudo exportfs -v
```

Kiểm tra RPC:
```bash
rpcinfo -p localhost
```

Kiểm tra thư mục được chia sẻ:
```bash
ls -ld /soft /usr/share
```

Sau khi sửa lỗi cấu hình, khởi động lại dịch vụ tương ứng và chạy lại các lệnh kiểm tra.

## Câu 38. Liệt kê filesystem đã được mount

```bash
findmnt
```

Hoặc:
```bash
df -hT
```

**Kiểm tra:** xem cột TARGET (điểm mount), SOURCE (thiết bị/nguồn) và FSTYPE (loại filesystem).

## Câu 39. Xem các export directory

```bash
sudo exportfs -v
```

Có thể xem file cấu hình:
```bash
cat /etc/exports
```

**Kiểm tra:** đối chiếu thư mục được export và máy/mạng được phép truy cập.

## Câu 40. Theo dõi và thống kê tài nguyên hệ thống của User

Câu này trùng nội dung Câu 20. Dùng:
```bash
ps -u user_name
top -u user_name
sudo du -sh /home/user_name
sudo quota -u user_name
```
Thay `user_name` bằng tài khoản cần theo dõi.

---

# PHẦN III – SHELL SCRIPT VÀ QUẢN TRỊ

## Câu 41. Viết script `newwho`: kiểm tra user có trong `/etc/passwd`, rồi kiểm tra khả năng đăng nhập telnet

Tạo file:
```bash
nano newwho
```

Nội dung:
```bash
#!/bin/bash

read -p "Nhap ten user: " ten

if grep -q "^${ten}:" /etc/passwd; then
    echo "User $ten co ton tai."

    shell=$(getent passwd "$ten" | cut -d: -f7)

    if [ "$shell" = "/sbin/nologin" ] || [ "$shell" = "/usr/sbin/nologin" ] || [ "$shell" = "/bin/false" ]; then
        echo "User khong duoc phep dang nhap shell."
    else
        echo "Tai khoan co shell dang nhap."
        echo "Kha nang dang nhap Telnet con phu thuoc dich vu Telnet cua may."
    fi
else
    echo "User $ten khong ton tai."
fi
```

Chạy:
```bash
chmod +x newwho
./newwho
```

**Kiểm tra:** thử nhập một user có thật (ví dụ `root`) và một tên không có. Script kiểm tra tài khoản và shell đăng nhập; đề không nêu rõ cách xác định lịch sử user đã từng telnet vào máy.

## Câu 42. Viết tập tin lệnh thực hiện các phép toán số nguyên

Tạo file:
```bash
nano pheptoan.sh
```

Nội dung:
```bash
#!/bin/bash

read -p "Nhap so nguyen thu nhat: " a
read -p "Nhap so nguyen thu hai: " b

echo "Tong: $((a + b))"
echo "Hieu: $((a - b))"
echo "Tich: $((a * b))"

if [ "$b" -ne 0 ]; then
    echo "Thuong: $((a / b))"
    echo "Chia lay du: $((a % b))"
else
    echo "Khong the chia cho 0."
fi
```

Chạy:
```bash
chmod +x pheptoan.sh
./pheptoan.sh
```

**Kiểm tra:** nhập `10` và `3`, kết quả lần lượt là tổng 13, hiệu 7, tích 30, thương nguyên 3, dư 1.

## Câu 43. Chọn phép toán giữa hai số và cho phép lặp

Tạo file:
```bash
nano menu_toan.sh
```

Nội dung:
```bash
#!/bin/bash

while true
do
    echo "===== MENU PHEP TOAN ====="
    echo "1. Cong"
    echo "2. Tru"
    echo "3. Nhan"
    echo "4. Chia"
    echo "0. Thoat"

    read -p "Chon: " chon

    if [ "$chon" -eq 0 ]; then
        echo "Ket thuc chuong trinh."
        break
    fi

    read -p "Nhap so a: " a
    read -p "Nhap so b: " b

    case $chon in
        1) echo "Ket qua: $((a + b))" ;;
        2) echo "Ket qua: $((a - b))" ;;
        3) echo "Ket qua: $((a * b))" ;;
        4)
            if [ "$b" -eq 0 ]; then
                echo "Khong the chia cho 0."
            else
                echo "Ket qua: $((a / b))"
            fi
            ;;
        *) echo "Lua chon khong hop le." ;;
    esac
    echo
done
```

Chạy:
```bash
chmod +x menu_toan.sh
./menu_toan.sh
```

**Kiểm tra:** thực hiện nhiều phép tính liên tiếp, chọn `0` để thoát.

## Câu 44. Tính tổng n số tự nhiên đầu tiên

Tạo `tong_n.sh`:
```bash
#!/bin/bash

read -p "Nhap n: " n
tong=0

for ((i=1; i<=n; i++))
do
    tong=$((tong + i))
done

echo "Tong 1 den $n la: $tong"
```

Chạy:
```bash
chmod +x tong_n.sh
./tong_n.sh
```

**Kiểm tra:** nhập `5`, kết quả phải là `15`.

## Câu 45. Tính chu vi tam giác khi biết tọa độ ba đỉnh

Tạo `chuvi_tamgiac.sh`:
```bash
#!/bin/bash

read -p "Nhap xA yA: " xA yA
read -p "Nhap xB yB: " xB yB
read -p "Nhap xC yC: " xC yC

AB=$(awk -v x1="$xA" -v y1="$yA" -v x2="$xB" -v y2="$yB" 'BEGIN {print sqrt((x2-x1)^2+(y2-y1)^2)}')
BC=$(awk -v x1="$xB" -v y1="$yB" -v x2="$xC" -v y2="$yC" 'BEGIN {print sqrt((x2-x1)^2+(y2-y1)^2)}')
CA=$(awk -v x1="$xC" -v y1="$yC" -v x2="$xA" -v y2="$yA" 'BEGIN {print sqrt((x2-x1)^2+(y2-y1)^2)}')

awk -v ab="$AB" -v bc="$BC" -v ca="$CA" 'BEGIN {printf "Chu vi tam giac: %.2f\n", ab+bc+ca}'
```

Chạy:
```bash
chmod +x chuvi_tamgiac.sh
./chuvi_tamgiac.sh
```

**Kiểm tra:** nhập A(0,0), B(3,0), C(0,4), chu vi phải bằng `12.00`.

## Câu 46. Viết chương trình tạo user thay cho `useradd` và `passwd`

Tạo `tao_user.sh`:
```bash
#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "Hay chay bang sudo: sudo $0"
    exit 1
fi

read -p "Nhap ten user can tao: " ten

if id "$ten" >/dev/null 2>&1; then
    echo "User da ton tai."
    exit 1
fi

useradd -m "$ten"
if [ $? -eq 0 ]; then
    echo "Tao user thanh cong. Hay dat mat khau:"
    passwd "$ten"
else
    echo "Tao user that bai."
fi
```

Chạy:
```bash
chmod +x tao_user.sh
sudo ./tao_user.sh
```

**Kiểm tra:**
```bash
id ten_user
getent passwd ten_user
```
Thay `ten_user` bằng tên vừa tạo.

## Câu 47. Kiểm tra user tồn tại và in thông tin

Tạo `kiemtra_user.sh`:
```bash
#!/bin/bash

read -p "Nhap ten user: " ten

if id "$ten" >/dev/null 2>&1; then
    echo "User ton tai."
    id "$ten"
    getent passwd "$ten"
else
    echo "User khong ton tai."
fi
```

Chạy:
```bash
chmod +x kiemtra_user.sh
./kiemtra_user.sh
```

**Kiểm tra:** nhập `root` và một tên user không tồn tại.

## Câu 48. Đếm và liệt kê kết nối ESTABLISHED trên máy cục bộ

Tạo `ketnoi.sh`:
```bash
#!/bin/bash

echo "Danh sach ket noi ESTABLISHED:"
ss -tan state established

echo
echo -n "So ket noi ESTABLISHED: "
ss -tan state established | tail -n +2 | wc -l
```

Chạy:
```bash
chmod +x ketnoi.sh
./ketnoi.sh
```

**Kiểm tra:** đối chiếu số dòng kết nối với số đếm được in ra.

## Câu 49. Tạo card mạng ảo cục bộ eth0:0

Đề yêu cầu tạo card ảo với IP `192.168.10.xx`, netmask `255.255.255.0`, gateway `192.168.10.1`.

Tạo file tên `addif`:
```bash
#!/bin/bash

sudo ip addr add 192.168.10.xx/24 dev eth0
sudo ip link set eth0 up
sudo ip route replace default via 192.168.10.1
```

Thay `xx` bằng số thứ tự máy. Cách trên gán thêm IP vào card `eth0`; cách đặt tên alias `eth0:0` thuộc công cụ mạng cũ. Trên hệ thống cũ có thể dùng:
```bash
sudo ifconfig eth0:0 192.168.10.xx netmask 255.255.255.0 up
```

**Kiểm tra:**
```bash
ip addr show eth0
ip route
```
Không thêm default gateway nếu máy đã có gateway khác mà chưa hiểu ảnh hưởng của việc thay đổi route.

## Câu 50. Tạo `weekend.sh`: nếu thứ bảy/chủ nhật thì báo và tự đăng xuất

Tạo file:
```bash
nano weekend.sh
```

Nội dung:
```bash
#!/bin/bash

ngay=$(date +%u)

if [ "$ngay" -eq 6 ] || [ "$ngay" -eq 7 ]; then
    echo "Today is weekend. Goodbye!"
    exit
fi
```

Cấp quyền:
```bash
chmod +x weekend.sh
```

Thử chạy:
```bash
./weekend.sh
```

Để chạy khi user đăng nhập, thêm dòng sau vào cuối file `~/.bash_profile` (hoặc `~/.profile` tùy hệ thống):
```bash
/path/day-du/den/weekend.sh
```
Thay bằng đường dẫn thật của file. Khi script chạy trong login shell và gặp cuối tuần, `exit` sẽ kết thúc shell đăng nhập đó.

**Kiểm tra:**
```bash
date +%A
./weekend.sh
```
Ngày hiện tại không phải cuối tuần thì script không in thông báo.

## Câu 51. Viết chương trình tạo user thay cho useradd và passwd

Câu 51 trùng Câu 46. Sử dụng lại file `tao_user.sh` ở Câu 46.

**Chạy và kiểm tra:**
```bash
sudo ./tao_user.sh
id ten_user
getent passwd ten_user
```

## Câu 52. Tìm số lớn nhất trong dãy số nhập vào

Tạo `so_lon_nhat.sh`:
```bash
#!/bin/bash

read -p "Nhap so luong phan tu: " n

if [ "$n" -le 0 ]; then
    echo "So luong phai lon hon 0."
    exit 1
fi

read -p "Nhap so thu 1: " max

for ((i=2; i<=n; i++))
do
    read -p "Nhap so thu $i: " x
    if [ "$x" -gt "$max" ]; then
        max=$x
    fi
done

echo "So lon nhat la: $max"
```

Chạy:
```bash
chmod +x so_lon_nhat.sh
./so_lon_nhat.sh
```

**Kiểm tra:** nhập `5` số `2, 8, 4, 10, 3`, kết quả phải là `10`.

## Câu 53. Tính tổng bình phương của n số tự nhiên đầu tiên

Tạo `tong_binh_phuong.sh`:
```bash
#!/bin/bash

read -p "Nhap n: " n
tong=0

for ((i=1; i<=n; i++))
do
    tong=$((tong + i*i))
done

echo "Tong binh phuong tu 1 den $n la: $tong"
```

Chạy:
```bash
chmod +x tong_binh_phuong.sh
./tong_binh_phuong.sh
```

**Kiểm tra:** nhập `3`, kết quả là `1 + 4 + 9 = 14`.

## Câu 54. Tính diện tích tam giác khi biết tọa độ ba đỉnh

Dùng công thức tọa độ:
`S = |xA(yB-yC) + xB(yC-yA) + xC(yA-yB)| / 2`

Tạo `dientich_tamgiac.sh`:
```bash
#!/bin/bash

read -p "Nhap xA yA: " xA yA
read -p "Nhap xB yB: " xB yB
read -p "Nhap xC yC: " xC yC

awk -v xa="$xA" -v ya="$yA" -v xb="$xB" -v yb="$yB" -v xc="$xC" -v yc="$yC" '
BEGIN {
    s = xa*(yb-yc) + xb*(yc-ya) + xc*(ya-yb)
    if (s < 0) s = -s
    printf "Dien tich tam giac: %.2f\n", s/2
}'
```

Chạy:
```bash
chmod +x dientich_tamgiac.sh
./dientich_tamgiac.sh
```

**Kiểm tra:** A(0,0), B(3,0), C(0,4) thì diện tích là `6.00`.

## Câu 55. Cấu hình GRUB mặc định boot vào Windows

Trước tiên xem các mục khởi động:
```bash
grep -E "^menuentry " /boot/grub/grub.cfg
```

Mở cấu hình:
```bash
sudo nano /etc/default/grub
```

Có thể đặt:
```conf
GRUB_DEFAULT=saved
```

Lưu lại, đặt mục Windows làm mặc định bằng đúng tên mục xuất hiện trong danh sách:
```bash
sudo grub-set-default "Windows Boot Manager (on ...)"
```

Cập nhật GRUB trên Ubuntu:
```bash
sudo update-grub
```

Trên một số hệ RHEL:
```bash
sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

**Kiểm tra:**
```bash
sudo grub-editenv list
```
Tên mục Windows khác nhau theo máy. Không chép nguyên tên ví dụ nếu không trùng kết quả máy bạn.

## Câu 56. Chuyển GRUB sang LILO, đặt Windows mặc định, chờ 10 giây rồi chuyển lại GRUB

LILO là bootloader cũ, không còn được cài mặc định trên nhiều bản Linux hiện đại. Chỉ làm trên máy ảo/hệ điều hành cũ có hỗ trợ LILO và có phương án khôi phục.

Nếu LILO đã được cài, file cấu hình thường là:
```bash
sudo nano /etc/lilo.conf
```

Trong cấu hình LILO, đặt mục Windows làm mặc định và thời gian chờ 10 giây:
```conf
default=Windows
timeout=100
```
`timeout` của LILO tính theo phần mười giây, vì vậy `100` tương ứng 10 giây. Tên nhãn `Windows` phải trùng nhãn trong cấu hình boot thực tế.

Ghi bootloader:
```bash
sudo lilo
```

Chuyển lại GRUB trên Ubuntu:
```bash
sudo grub-install /dev/sda
sudo update-grub
```
Thay `/dev/sda` bằng đúng ổ đĩa cài bootloader của máy.

**Kiểm tra:**
```bash
sudo grub-install --version
```
Không chạy lệnh cài bootloader trên máy thật nếu chưa xác định đúng ổ đĩa và chưa chuẩn bị cách khôi phục.

## Câu 57. Login root, chuyển từ đồ họa sang text, đổi mật khẩu root

Chuyển sang chế độ text:
```bash
sudo systemctl isolate multi-user.target
```
Trên Linux cũ có thể dùng:
```bash
sudo init 3
```

Đổi mật khẩu root:
```bash
sudo passwd root
```

**Kiểm tra:**
```bash
su - root
whoami
```
Lệnh `whoami` cần in ra `root`. Chuyển lại giao diện đồ họa (nếu máy có):
```bash
sudo systemctl isolate graphical.target
```

## Câu 58. Thực hành who, date, shutdown, reboot, init, man

```bash
who
date
man date
```

Các lệnh tắt/khởi động lại máy cần lưu công việc trước:
```bash
sudo shutdown -h now
sudo reboot
```

Xem chế độ chạy hiện tại:
```bash
who -r
```

Chuyển chế độ text trên hệ dùng systemd:
```bash
sudo systemctl isolate multi-user.target
```

Xem hướng dẫn:
```bash
man who
man shutdown
man reboot
man init
```
Nhấn `q` để thoát trang hướng dẫn. Không chạy `shutdown` hoặc `reboot` khi còn công việc chưa lưu.

## Câu 59. Dùng sed đổi Dog thành dOG, nhưng cat vẫn là cat

```bash
echo "Dog cat" | sed -E 's/([a-z])([A-Z][A-Z]*)/\L\1\U\2/g'
```

**Giải thích:** mẫu tìm một chữ thường theo sau bởi một hoặc nhiều chữ hoa; phần đầu chuyển thường, phần sau chuyển hoa.

**Kiểm tra:**
```bash
echo "Dog cat" | sed -E 's/([a-z])([A-Z][A-Z]*)/\L\1\U\2/g'
```
Kết quả:
```text
dOG cat
```
Đây là cú pháp mở rộng của GNU sed.

## Câu 60. Dùng sed thay 1 thành một, 2 thành hai, 3 thành ba trong `somefile`

```bash
sed -e 's/1/một/g' -e 's/2/hai/g' -e 's/3/ba/g' somefile
```

Lệnh trên in kết quả ra màn hình, không sửa file gốc.

**Kiểm tra:**
```bash
cat somefile
sed -e 's/1/một/g' -e 's/2/hai/g' -e 's/3/ba/g' somefile
```

---

# PHẦN IV – AWK VÀ BIỂU THỨC CHÍNH QUY

Giả sử `payroll.dat` có các cột theo thứ tự:
1. `first_name`
2. `last_name`
3. `hours`
4. `wages`
5. `week`

Mỗi dòng là một bản ghi nhân viên.

## Câu 61. In họ tên nhân viên làm việc tuần 5

```bash
awk '$5 == 5 {print $1, $2}' payroll.dat
```

**Kiểm tra:**
```bash
awk '$5 == 5 {print $1, $2}' payroll.dat
```
Chỉ các dòng có cột thứ 5 bằng 5 được in ra.

## Câu 62. Tính tổng lương Frank Zappa, không tính làm thêm giờ

```bash
awk '$1 == "Frank" && $2 == "Zappa" {tong += $3 * $4} END {print tong+0}' payroll.dat
```

**Giải thích:** tiền lương mỗi dòng = số giờ × mức lương; cộng tất cả các dòng của Frank Zappa.

**Kiểm tra:** xem các dòng của Frank:
```bash
awk '$1 == "Frank" && $2 == "Zappa" {print $1, $2, $3, $4}' payroll.dat
```

## Câu 63. Tính tổng lương có làm thêm giờ hệ số 1,5

Đề không ghi rõ số giờ tiêu chuẩn. Bài dưới đây dùng giả định phổ biến là **trên 40 giờ/tuần thì phần vượt 40 giờ được tính 1,5 lần**.

```bash
awk '{
    if ($3 > 40)
        tong += 40*$4 + ($3-40)*$4*1.5
    else
        tong += $3*$4
}
END {printf "%.2f\n", tong}' payroll.dat
```

**Kiểm tra:** xem các dòng có giờ làm vượt 40:
```bash
awk '$3 > 40 {print $1, $2, $3, $4}' payroll.dat
```

## Câu 64. Tính số giờ làm việc trung bình của Frank Zappa

```bash
awk '$1 == "Frank" && $2 == "Zappa" {tong += $3; dem++} END {if (dem>0) print tong/dem; else print "Khong co du lieu"}' payroll.dat
```

**Kiểm tra:**
```bash
awk '$1 == "Frank" && $2 == "Zappa" {print $3}' payroll.dat
```

## Câu 65. Đếm số lần nhân viên bất kỳ làm thêm giờ

Theo giả định làm thêm là trên 40 giờ/tuần:
```bash
awk '$3 > 40 {dem++} END {print dem+0}' payroll.dat
```

**Kiểm tra:**
```bash
awk '$3 > 40 {print $1, $2, $3}' payroll.dat
```

## Câu 66. Tính mức lương trung bình của tất cả bản ghi

Hiểu `wages` là cột thứ 4:
```bash
awk '{tong += $4; dem++} END {if (dem>0) print tong/dem; else print 0}' payroll.dat
```

**Kiểm tra:**
```bash
awk '{print $4}' payroll.dat
```

## Câu 67. Regex tìm q hoặc Q theo sau bởi ký tự không phải u hoặc U

```bash
grep -Ei 'q[^u]' tenfile
```

**Giải thích:** `-i` không phân biệt chữ hoa/thường; `[^u]` là một ký tự không phải `u`.

**Kiểm tra:** thử với:
```bash
printf "Iraqi\nqueen\nQatar\nquiet\n" > test_regex.txt
grep -Ei 'q[^u]' test_regex.txt
```
Các từ có q theo sau bởi ký tự khác u sẽ được tìm.

## Câu 68. Regex tìm từ có hai chữ x ở bất kỳ vị trí nào

```bash
grep -E 'x.*x' tenfile
```

Nếu cần không phân biệt hoa/thường:
```bash
grep -Ei 'x.*x' tenfile
```

**Kiểm tra:**
```bash
printf "xray\nexample\nextra\nboxx\n" > test_x.txt
grep -E 'x.*x' test_x.txt
```

---

# PHẦN V – 10 CÂU Ở TRANG 5

Cho `X="Hello World"`, `Y=3`, `Z=5`, `S="acegiklnor"`.

## Câu 1. Kết quả các lệnh expr

Lưu ý: trong shell phải dùng dấu backtick `` `...` `` hoặc `$(...)` để thực thi `expr`. Viết rõ bằng `$(...)`:

```bash
X="Hello World"
Y=3
Z=5
S="acegiklnor"

echo "$(expr substr "$X" "$Y" "$Z")"
echo "$(expr substr "$X" "$Z" "$Y")"
echo "$(expr substr "$S" "$Y" "$Z")"
echo "$(expr index "$X" "$S")"
echo "$(expr length "$X")"
echo "$(expr index "$S" "$X")"
```

**Kết quả theo thứ tự:**
```text
llo W
o W
egikl
2
11
3
```

Giải thích ngắn:
- `substr` lấy chuỗi con theo vị trí bắt đầu (đếm từ 1) và độ dài.
- `index` trả về vị trí đầu tiên trong chuỗi thứ nhất có chứa một ký tự bất kỳ thuộc chuỗi thứ hai.
- `length` đếm số ký tự.

## Câu 2. Echo tên user, home directory và thư mục hiện tại trên một dòng

```bash
echo "User: $USER | Home: $HOME | Current directory: $PWD"
```

**Kiểm tra:**
```bash
echo "User: $USER | Home: $HOME | Current directory: $PWD"
```

## Câu 3. Echo câu “the current date and time are” kèm kết quả date

```bash
echo "the current date and time are $(date)"
```

**Kiểm tra:**
```bash
date
echo "the current date and time are $(date)"
```

## Câu 4. Echo lời chào gồm username, location và work

Giả sử hai biến đã được gán:
```bash
location="Ha Noi"
work="Cong ty ABC"
```

Lệnh echo:
```bash
echo "Hello $USER, welcome to $location and $work"
```

**Kiểm tra:**
```bash
echo "$USER"
echo "$location"
echo "$work"
echo "Hello $USER, welcome to $location and $work"
```

## Câu 5. Xem ASCII và dùng \xHH để in Fun!

Xem bảng ASCII:
```bash
man ascii
```

Mã hex:
- F = `46`
- u = `75`
- n = `6e`
- ! = `21`

In chuỗi:
```bash
echo -e '\x46\x75\x6e\x21'
```

Hoặc:
```bash
printf '\x46\x75\x6e\x21\n'
```

**Kiểm tra:** kết quả phải là:
```text
Fun!
```

## Câu 6. Lệnh append tên trong NAME vào greeting.txt làm gì?

```bash
echo Hello $NAME, how are you today? >> greeting.txt
```

Lệnh này in câu chào có nội dung biến `NAME` và **ghi nối thêm** vào cuối file `greeting.txt`. Nếu file chưa có thì shell tạo file mới. Dấu `>>` không xóa nội dung cũ.

**Kiểm tra:**
```bash
cat greeting.txt
```

## Câu 7. Script nhập hai giá trị rồi tính tổng sai ở đâu, sửa thế nào?

Script ban đầu:
```bash
#!/bin/bash
read X Y
SUM=$((X+Y))
echo The sum of $X and $Y is $SUM
```

Phép tính không sai cú pháp, nhưng lệnh `read X Y` không có lời nhắc nên người dùng không biết cần nhập hai số. Có thể sửa:
```bash
#!/bin/bash

read -p "Nhap hai so nguyen: " X Y
SUM=$((X + Y))
echo "The sum of $X and $Y is $SUM"
```

Chạy:
```bash
chmod +x tong_hai_so.sh
./tong_hai_so.sh
```

**Kiểm tra:** nhập `5 7`, kết quả phải là `The sum of 5 and 7 is 12`.

## Câu 8. Câu điều kiện `[ $X > $Y && $Y > $Z ]` sai ở đâu?

Sai vì:
- `>` trong `[ ... ]` được shell hiểu là chuyển hướng ghi, không phải phép so sánh số.
- `&&` phải đặt giữa hai điều kiện riêng, hoặc dùng cú pháp số học `(( ))`.
- Nên đặt biến trong dấu nháy khi dùng test dạng `[ ]`.

Cách sửa dễ đọc:
```bash
if [ "$X" -gt "$Y" ] && [ "$Y" -gt "$Z" ]; then
    echo "X lon hon Y va Y lon hon Z"
fi
```

Hoặc:
```bash
if (( X > Y && Y > Z )); then
    echo "X lon hon Y va Y lon hon Z"
fi
```

**Kiểm tra:**
```bash
X=9
Y=6
Z=3
if [ "$X" -gt "$Y" ] && [ "$Y" -gt "$Z" ]; then echo "Dung"; else echo "Sai"; fi
```

## Câu 9. Điều kiện kiểm tra foo.txt thuộc sở hữu của user và group hiện tại

```bash
if [ -O foo.txt ] && [ -G foo.txt ]; then
    echo "File thuoc user va group hien tai."
else
    echo "File khong dong thoi thuoc user va group hien tai."
fi
```

**Giải thích:** `-O` kiểm tra file thuộc sở hữu của user hiện tại; `-G` kiểm tra file thuộc group hiện tại.

**Kiểm tra:**
```bash
ls -l foo.txt
```

## Câu 10. Kiểm tra NUM nằm trong khoảng 90 đến 100

```bash
if [ "$NUM" -ge 90 ] && [ "$NUM" -le 100 ]; then
    echo "NUM nam trong khoang 90 den 100."
else
    echo "NUM khong nam trong khoang 90 den 100."
fi
```

**Kiểm tra:**
```bash
NUM=95
if [ "$NUM" -ge 90 ] && [ "$NUM" -le 100 ]; then echo "Trong khoang"; else echo "Ngoai khoang"; fi
```

---

# LỆNH KIỂM TRA TỔNG HỢP TRƯỚC KHI NỘP

Chạy các lệnh phù hợp với phần đã thực hành:

```bash
# Thông tin hệ thống
uname -a
hostname
who
date

# Người dùng và nhóm
cat /etc/passwd
cat /etc/group
id hv1
id user1

# Quyền và thư mục
ls -ld /root/baitap
ls -l /root/baitap/dsuser
umask

# Phân vùng và mount
lsblk -f
df -hT
findmnt
swapon --show

# Mạng
ip addr
ip route
ping -c 4 172.29.8.2

# Dịch vụ
systemctl status ssh
systemctl status rpcbind

# NFS
sudo exportfs -v
rpcinfo -p localhost

# Shell script: kiểm tra cú pháp trước khi chạy
bash -n ten_script.sh
```

## Gợi ý đưa bài lên GitHub

Tạo repository với cấu trúc đơn giản:

```text
linux-on-tap/
├── README.md
├── GIAI_DE_CUONG_LINUX.md
└── scripts/
    ├── newwho
    ├── pheptoan.sh
    ├── menu_toan.sh
    ├── tong_n.sh
    ├── chuvi_tamgiac.sh
    ├── tao_user.sh
    ├── kiemtra_user.sh
    ├── ketnoi.sh
    ├── addif
    ├── weekend.sh
    ├── so_lon_nhat.sh
    ├── tong_binh_phuong.sh
    └── dientich_tamgiac.sh
```

Trước khi nộp, thay các giá trị mẫu như `xx`, `eth0`, `192.168.10.1`, `IP_NFS_SERVER` bằng thông tin đúng của máy thực hành. Không đưa mật khẩu thật hoặc dữ liệu cá nhân lên GitHub.
