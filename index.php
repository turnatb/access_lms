<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NSU ACCESS LMS - Home</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="logo">
                <h2>NSU ACCESS LMS</h2>
            </div>
            <div class="nav-buttons">
                <button class="btn btn-primary" onclick="openSignupModal()">Sign Up</button>
                <button class="btn btn-secondary" onclick="openLoginModal()">Login</button>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="main-content">
        <div class="hero-section">
            <h1>Welcome to NSU ACCESS Learning Management System</h1>
            <p>Your gateway to academic excellence and seamless learning experience</p>
        </div>
    </div>

    <!-- Sign Up Modal -->
    <div id="signupModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeSignupModal()">&times;</span>
            <h2>Sign Up</h2>
            <form id="signupForm" method="POST" action="signup_process.php">
                <div class="form-group">
                    <label for="userID">User ID:</label>
                    <input type="text" id="userID" name="userID" required>
                </div>
                <div class="form-group">
                    <label for="password">Password:</label>
                    <input type="password" id="password" name="password" required>
                </div>
                <div class="form-group">
                    <label for="firstName">First Name:</label>
                    <input type="text" id="firstName" name="firstName" required>
                </div>
                <div class="form-group">
                    <label for="lastName">Last Name:</label>
                    <input type="text" id="lastName" name="lastName" required>
                </div>
                <div class="form-group">
                    <label for="role">Role:</label>
                    <select id="role" name="role" required onchange="showRoleFields()">
                        <option value="">Select Role</option>
                        <option value="student">Student</option>
                        <option value="faculty">Faculty</option>
                        <option value="lab_assistant">Lab Assistant</option>
                    </select>
                </div>

                <!-- Student Specific Fields -->
                <div id="studentFields" class="role-fields" style="display:none;">
                    <div class="form-group">
                        <label for="nsuid">NSU ID:</label>
                        <input type="text" id="nsuid" name="nsuid">
                    </div>
                    <div class="form-group">
                        <label for="program">Program:</label>
                        <input type="text" id="program" name="program" placeholder="e.g., CSE, EEE">
                    </div>
                </div>

                <!-- Faculty Specific Fields -->
                <div id="facultyFields" class="role-fields" style="display:none;">
                    <div class="form-group">
                        <label for="initial">Initial:</label>
                        <input type="text" id="initial" name="initial" placeholder="e.g., ABC">
                    </div>
                    <div class="form-group">
                        <label for="facultyName">Faculty Name:</label>
                        <input type="text" id="facultyName" name="facultyName">
                    </div>
                    <div class="form-group">
                        <label for="facultyDescription">Description:</label>
                        <textarea id="facultyDescription" name="facultyDescription" rows="3"></textarea>
                    </div>
                    <div class="form-group">
                        <label for="officeRoom">Office Room:</label>
                        <input type="text" id="officeRoom" name="officeRoom">
                    </div>
                    <div class="form-group">
                        <label for="deptCode">Department Code:</label>
                        <input type="text" id="deptCode" name="deptCode">
                    </div>
                </div>

                <!-- Lab Assistant Specific Fields -->
                <div id="labAssistantFields" class="role-fields" style="display:none;">
                    <div class="form-group">
                        <label for="nidNumber">NID Number:</label>
                        <input type="text" id="nidNumber" name="nidNumber">
                    </div>
                    <div class="form-group">
                        <label for="labAssistantName">Lab Assistant Name:</label>
                        <input type="text" id="labAssistantName" name="labAssistantName">
                    </div>
                    <div class="form-group">
                        <label for="contact">Contact:</label>
                        <input type="text" id="contact" name="contact">
                    </div>
                </div>

                <button type="submit" class="btn btn-submit">Sign Up</button>
            </form>
        </div>
    </div>

    <!-- Login Modal -->
    <div id="loginModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeLoginModal()">&times;</span>
            <h2>Login</h2>
            <form id="loginForm" method="POST" action="login_process.php">
                <div class="form-group">
                    <label for="loginRole">Role:</label>
                    <select id="loginRole" name="loginRole" required onchange="updateLoginLabel()">
                        <option value="">Select Role</option>
                        <option value="student">Student</option>
                        <option value="faculty">Faculty</option>
                        <option value="lab_assistant">Lab Assistant</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="loginID" id="loginIDLabel">ID:</label>
                    <input type="text" id="loginID" name="loginID" required>
                    <small id="loginIDHint" style="color: #666; font-size: 0.85rem;"></small>
                </div>
                <div class="form-group">
                    <label for="loginPassword">Password:</label>
                    <input type="password" id="loginPassword" name="loginPassword" required>
                </div>
                <button type="submit" class="btn btn-submit">Login</button>
            </form>
        </div>
    </div>

    <script src="script.js"></script>
</body>
</html>
