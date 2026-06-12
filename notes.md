# Notes

## SNS la gi?

Amazon SNS (Simple Notification Service) la dich vu gui thong bao theo mo hinh publish/subscribe. Trong lab nay, CloudWatch publish thong bao vao SNS Topic, sau do SNS gui email toi subscriber da xac nhan.

## CloudWatch Alarm la gi?

CloudWatch Alarm la co che theo doi metric va chuyen trang thai dua tren dieu kien da cau hinh. Khi dieu kien dung, alarm co the kich hoat action nhu gui thong bao qua SNS.

## CPUUtilization la gi?

CPUUtilization la metric cua EC2 cho biet ty le phan tram CPU dang duoc su dung. Gia tri cao lien tuc co the la dau hieu instance dang bi tai nang hoac ung dung dang xu ly nhieu cong viec.

## Luong hoat dong EC2 -> CloudWatch -> SNS -> Email

1. EC2 tu dong gui metric `CPUUtilization` len CloudWatch.
2. CloudWatch Alarm doc metric `AWS/EC2 CPUUtilization`.
3. Neu Average CPU lon hon `80` trong mot period `300` giay, alarm chuyen sang trang thai `ALARM`.
4. Alarm action publish message vao SNS Topic.
5. SNS gui email toi dia chi trong `var.alert_email` neu subscription da duoc confirm.

## Cau hoi mentor co the hoi

- Vi sao can SNS Topic?
  - SNS giup tach nguon phat canh bao va kenh nhan thong bao. CloudWatch chi can gui toi topic, con SNS quan ly subscriber.

- Vi sao email subscription phai confirm?
  - De dam bao nguoi nhan dong y nhan thong bao va tranh gui email khong mong muon.

- Alarm nay kiem tra metric nao?
  - Alarm kiem tra `CPUUtilization` trong namespace `AWS/EC2`.

- Dieu kien nao lam alarm chuyen sang ALARM?
  - Average CPU lon hon `80%` trong mot period `300` giay voi `evaluation_periods = 1`.

- Vi sao dung `t2.micro`?
  - `t2.micro` phu hop lab va thuong nam trong AWS Free Tier cho tai khoan du dieu kien.

- Vi sao Security Group mo port 22?
  - De co the SSH hoac dung EC2 Instance Connect vao instance khi can test CPU load.

- Trong moi truong production co nen mo SSH `0.0.0.0/0` khong?
  - Khong. Nen gioi han ve public IP cua nguoi quan tri, vi du `x.x.x.x/32`, hoac dung bastion/VPN/SSM Session Manager.

- Neu khong nhan duoc email can kiem tra gi?
  - Kiem tra email confirmation cua SNS, trang thai subscription da confirmed chua, alarm co action tro dung SNS Topic khong, va hop thu spam.

- Sau khi destroy can xac minh gi?
  - Xac minh EC2 instance, SNS Topic, subscription, va CloudWatch Alarm da bi xoa.
