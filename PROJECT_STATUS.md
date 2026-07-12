# ShiftSwift Project - Setup Complete ✅

## Project Status: SUCCESSFULLY RUNNING 🚀

### Backend Server ✅
- **Status**: Running Successfully
- **URL**: http://localhost:8080
- **Technology**: Spring Boot 3.5.16 with Java 17
- **Database**: H2 (In-Memory Database)
- **Features**:
  - JWT-based Authentication
  - User Management
  - Department Management
  - Shift Management
  - Attendance Tracking
  - Leave Request Management

**Build Details:**
- ✅ Maven build completed successfully
- ✅ Application started on port 8080
- ✅ H2 console available at: http://localhost:8080/h2-console

### Frontend Server ✅
- **Status**: Running Successfully
- **URL**: http://localhost:3000
- **Technology**: HTML5, CSS3, JavaScript (Vanilla)
- **Framework**: Bootstrap 5

**Features:**
- Login & Registration
- Dashboard
- User Management
- Department Management
- Shift Management
- Attendance Tracking
- Leave Management

---

## How to Access the Website

### 1. Open the Frontend in Your Browser
```
http://localhost:3000
```

### 2. Default Login Credentials
```
Username: admin
Password: admin123
```

### 3. Register a New Account (Optional)
You can also register a new user through the registration page.

---

## Available Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login and receive JWT token

### Users (Admin Only)
- `GET /api/users` - Get all users
- `GET /api/users/{id}` - Get user by ID

### Departments
- `GET /api/departments` - Get all departments
- `POST /api/departments` - Create department
- `PUT /api/departments/{id}` - Update department
- `DELETE /api/departments/{id}` - Delete department

### Shifts
- `GET /api/shifts` - Get all shifts
- `POST /api/shifts` - Create shift
- `PUT /api/shifts/{id}` - Update shift
- `DELETE /api/shifts/{id}` - Delete shift

### Attendance
- `POST /api/attendance/checkin?userId={id}` - Check in
- `POST /api/attendance/checkout?attendanceId={id}` - Check out
- `GET /api/attendance` - Get attendance records

### Leave Requests
- `POST /api/leaves?userId={id}` - Create leave request
- `GET /api/leaves` - Get leave requests
- `PUT /api/leaves/{id}?status={status}` - Update leave status

---

## H2 Database Console

You can view and browse the H2 database:
```
URL: http://localhost:8080/h2-console
JDBC URL: jdbc:h2:mem:shiftswift
Username: sa
Password: (leave blank)
```

---

## Project Structure

```
C:\Users\shrey\Downloads\Shiftswift\
├── Backend/
│   ├── src/main/java/com/example/demo/
│   │   ├── config/          (Security & Data Configuration)
│   │   ├── controller/      (REST Endpoints)
│   │   ├── dto/             (Data Transfer Objects)
│   │   ├── exception/       (Exception Handling)
│   │   ├── models/          (JPA Entities)
│   │   ├── repository/      (Database Access)
│   │   ├── security/        (JWT & Authentication)
│   │   └── service/         (Business Logic)
│   ├── pom.xml             (Maven Configuration)
│   └── target/demo-0.0.1-SNAPSHOT.jar (Runnable JAR)
│
└── Frontend/
    ├── index.html          (Home Page)
    ├── login.html          (Login Page)
    ├── dashboard.html      (Main Dashboard)
    ├── users.html
    ├── departments.html
    ├── shifts.html
    ├── attendance.html
    ├── leaves.html
    ├── css/style.css
    └── js/
        ├── config.js       (Configuration - Backend URL)
        ├── api.js          (API Communication)
        ├── auth.js         (Authentication Logic)
        ├── app.js          (Main Application Logic)
        └── utils.js        (Utilities)
```

---

## Configuration Files Modified

1. **Backend/src/main/resources/application.properties**
   - Changed from MySQL to H2 Database
   - Configured H2 console

2. **Backend/pom.xml**
   - Updated Java version to 17 (compatible with Spring Boot 3.5.16)
   - Removed MySQL connector (using H2 instead)

---

## Troubleshooting

### If Backend is not running
```bash
cd C:\Users\shrey\Downloads\Shiftswift\Backend
java -jar target\demo-0.0.1-SNAPSHOT.jar
```

### If Frontend is not running
```bash
cd C:\Users\shrey\Downloads\Shiftswift\Frontend
python -m http.server 3000
```

### Clear Browser Cache
If you see old content, clear your browser cache or use Ctrl+Shift+Delete

### Check Backend Health
Visit: http://localhost:8080/api/auth/register (should return 405 or similar, not connection error)

---

## Next Steps

1. ✅ Open http://localhost:3000 in your browser
2. ✅ Login with credentials: admin / admin123
3. ✅ Explore the dashboard and features
4. ✅ Create departments, shifts, and manage attendance
5. ✅ Test the full workflow

---

## Notes

- Backend database is reset each time the application restarts (H2 in-memory)
- CORS is enabled for cross-origin requests between frontend and backend
- JWT tokens expire after 24 hours (configurable)
- All data is stored in memory for this development setup

---

**Project Setup Completed Successfully!** 🎉🎉🎉

