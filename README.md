# dev-ops-4.1
Nguyên nhân gây ra lỗi Connection refused
Cô lập không gian mạng (Network Namespace Isolation): Mỗi container trong Docker hoạt động như một máy chủ độc lập với giao diện mạng loopback (localhost / 127.0.0.1) riêng biệt. Khi backend gọi tới jdbc:postgresql://localhost:5432/storex, nó đang tự tìm dịch vụ PostgreSQL chạy ở cổng 5432 bên trong chính container backend, dẫn đến lỗi từ chối kết nối (Connection refused).

Cơ chế mạng mặc định và DNS nội bộ của Docker Compose: Khi khởi chạy file docker-compose.yml, Docker Compose tự động tạo một mạng ảo dạng bridge chung cho cả cụm và đưa tất cả các service (backend và postgres) vào mạng này. Đồng thời, dịch vụ DNS nội bộ được kích hoạt cho phép các container giao tiếp với nhau thông qua tên service thay vì localhost hay địa chỉ IP.

Lỗi định dạng cú pháp YAML phụ trợ: File mẫu ban đầu còn lẫn ký tự Tab ở đầu dòng và thụt lề sai ở các danh sách gạch đầu dòng (-), dễ gây lỗi phân tích cú pháp khi chạy thực tế.