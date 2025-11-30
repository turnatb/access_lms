<?php
session_start();
require_once 'db_config.php';

// Enable error reporting for debugging
error_reporting(E_ALL);
ini_set('display_errors', 1);

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $loginID = $conn->real_escape_string($_POST['loginID']);
    $password = $_POST['loginPassword'];
    $role = $conn->real_escape_string($_POST['loginRole']);
    
    // Debug log
    $debugMode = false; // Set to true to see debug info
    
    $userFound = false;
    $userID = null;
    
    // Query based on role to get UserID
    if ($role === 'student') {
        // Login using NSU ID
        $sql = "SELECT s.UserID, s.NSUID, s.StudentName, s.Program 
                FROM student s 
                WHERE s.NSUID = '$loginID'";
        $result = $conn->query($sql);
        
        if ($result->num_rows > 0) {
            $roleData = $result->fetch_assoc();
            $userID = $roleData['UserID'];
            $_SESSION['nsuid'] = $roleData['NSUID'];
            $_SESSION['studentName'] = $roleData['StudentName'];
            $_SESSION['program'] = $roleData['Program'];
            $userFound = true;
        }
        
    } elseif ($role === 'faculty') {
        // Login using Initial
        $sql = "SELECT f.UserID, f.Initial, f.FacultyName, f.FacultyDescription, f.OfficeRoom, f.DeptCode 
                FROM faculty_instructor f 
                WHERE f.Initial = '$loginID'";
        $result = $conn->query($sql);
        
        if ($result->num_rows > 0) {
            $roleData = $result->fetch_assoc();
            $userID = $roleData['UserID'];
            $_SESSION['initial'] = $roleData['Initial'];
            $_SESSION['facultyName'] = $roleData['FacultyName'];
            $_SESSION['facultyDescription'] = $roleData['FacultyDescription'];
            $_SESSION['officeRoom'] = $roleData['OfficeRoom'];
            $_SESSION['deptCode'] = $roleData['DeptCode'];
            $userFound = true;
        }
        
    } elseif ($role === 'lab_assistant') {
        // Login using NID Number
        $sql = "SELECT l.UserID, l.NIDNumber, l.LabAssistantName 
                FROM lab_assistant l 
                WHERE l.NIDNumber = '$loginID'";
        $result = $conn->query($sql);
        
        if ($result->num_rows > 0) {
            $roleData = $result->fetch_assoc();
            $userID = $roleData['UserID'];
            $_SESSION['nidNumber'] = $roleData['NIDNumber'];
            $_SESSION['labAssistantName'] = $roleData['LabAssistantName'];
            $userFound = true;
        }
    }
    
    if ($userFound && $userID) {
        // Get user account information
        $sqlUser = "SELECT * FROM user_account WHERE UserID = '$userID'";
        $resultUser = $conn->query($sqlUser);
        
        if ($resultUser->num_rows > 0) {
            $user = $resultUser->fetch_assoc();
            
            // Debug output (remove in production)
            if ($debugMode) {
                echo "<div style='background: #f0f0f0; padding: 20px; margin: 20px;'>";
                echo "<h3>Debug Information:</h3>";
                echo "UserID found: " . htmlspecialchars($user['UserID']) . "<br>";
                echo "Password from database (first 20 chars): " . htmlspecialchars(substr($user['Password'], 0, 20)) . "...<br>";
                echo "Password hash length: " . strlen($user['Password']) . " characters<br>";
                echo "Input password: " . htmlspecialchars($password) . "<br>";
                echo "Verification result: " . (password_verify($password, $user['Password']) ? 'MATCH' : 'NO MATCH') . "<br>";
                echo "</div>";
                echo "<a href='index.php'>Go back</a>";
                exit();
            }
            
            // Verify password
            if (password_verify($password, $user['Password'])) {
                // Set session variables
                $_SESSION['userID'] = $user['UserID'];
                $_SESSION['firstName'] = $user['FirstName'];
                $_SESSION['lastName'] = $user['LastName'];
                $_SESSION['role'] = $user['Role'];
                $_SESSION['status'] = $user['Status'];
                
                // Redirect based on role
                switch ($user['Role']) {
                    case 'student':
                        header("Location: student_dashboard.php");
                        break;
                    case 'faculty':
                        header("Location: faculty_dashboard.php");
                        break;
                    case 'lab_assistant':
                        header("Location: lab_assistant_dashboard.php");
                        break;
                    default:
                        header("Location: dashboard.php");
                }
                exit();
            } else {
                echo "<script>
                        alert('Invalid password!');
                        window.location.href = 'index.php';
                      </script>";
            }
        } else {
            echo "<script>
                    alert('User account not found!');
                    window.location.href = 'index.php';
                  </script>";
        }
    } else {
        $idType = ($role === 'student') ? 'NSU ID' : (($role === 'faculty') ? 'Initial' : 'NID Number');
        echo "<script>
                alert('$idType not found!');
                window.location.href = 'index.php';
              </script>";
    }
    
} else {
    header("Location: index.php");
    exit();
}

$conn->close();
?>
