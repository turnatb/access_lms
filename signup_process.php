<?php
session_start();
require_once 'db_config.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Get common user account fields
    $userID = $conn->real_escape_string($_POST['userID']);
    $password = $_POST['password'];
    $firstName = $conn->real_escape_string($_POST['firstName']);
    $lastName = $conn->real_escape_string($_POST['lastName']);
    $role = $conn->real_escape_string($_POST['role']);
    
    // Hash the password for security
    $hashedPassword = password_hash($password, PASSWORD_DEFAULT);
    
    // Begin transaction
    $conn->begin_transaction();
    
    try {
        // Insert into user_account table
        // Note: Based on the SQL schema, some fields in user_account are INT, 
        // but logically they should be VARCHAR. Adjusting to match schema.
        $sqlUser = "INSERT INTO user_account (UserID, Password, FirstName, LastName, Role, Status) 
                    VALUES ('$userID', '$hashedPassword', '$firstName', '$lastName', '$role', 1)";
        
        if (!$conn->query($sqlUser)) {
            throw new Exception("Error creating user account: " . $conn->error);
        }
        
        // Insert into role-specific tables
        if ($role === 'student') {
            $nsuid = $conn->real_escape_string($_POST['nsuid']);
            $studentName = $firstName . ' ' . $lastName;
            $program = $conn->real_escape_string($_POST['program']);
            
            $sqlStudent = "INSERT INTO student (NSUID, StudentName, Program, UserID) 
                          VALUES ('$nsuid', '$studentName', '$program', '$userID')";
            
            if (!$conn->query($sqlStudent)) {
                throw new Exception("Error creating student record: " . $conn->error);
            }
            
        } elseif ($role === 'faculty') {
            $initial = $conn->real_escape_string($_POST['initial']);
            $facultyName = $conn->real_escape_string($_POST['facultyName']);
            $facultyDescription = $conn->real_escape_string($_POST['facultyDescription']);
            $officeRoom = $conn->real_escape_string($_POST['officeRoom']);
            $deptCode = $conn->real_escape_string($_POST['deptCode']);
            
            $sqlFaculty = "INSERT INTO faculty_instructor (Initial, FacultyName, FacultyDescription, OfficeRoom, DeptCode, UserID) 
                          VALUES ('$initial', '$facultyName', '$facultyDescription', '$officeRoom', '$deptCode', '$userID')";
            
            if (!$conn->query($sqlFaculty)) {
                throw new Exception("Error creating faculty record: " . $conn->error);
            }
            
        } elseif ($role === 'lab_assistant') {
            $nidNumber = $conn->real_escape_string($_POST['nidNumber']);
            $labAssistantName = $conn->real_escape_string($_POST['labAssistantName']);
            $contact = $conn->real_escape_string($_POST['contact']);
            
            $sqlLabAssistant = "INSERT INTO lab_assistant (NIDNumber, LabAssistantName, UserID) 
                               VALUES ('$nidNumber', '$labAssistantName', '$userID')";
            
            if (!$conn->query($sqlLabAssistant)) {
                throw new Exception("Error creating lab assistant record: " . $conn->error);
            }
            
            // Insert contact information if provided
            if (!empty($contact)) {
                $sqlContact = "INSERT INTO lab_assistant_contact (NIDNumber, Contact) 
                              VALUES ('$nidNumber', '$contact')";
                
                if (!$conn->query($sqlContact)) {
                    throw new Exception("Error adding contact information: " . $conn->error);
                }
            }
        }
        
        // Commit transaction
        $conn->commit();
        
        // Redirect to success page or login
        echo "<script>
                alert('Sign up successful! Please login.');
                window.location.href = 'index.php';
              </script>";
        
    } catch (Exception $e) {
        // Rollback transaction on error
        $conn->rollback();
        
        echo "<script>
                alert('Error: " . addslashes($e->getMessage()) . "');
                window.location.href = 'index.php';
              </script>";
    }
    
} else {
    header("Location: index.php");
    exit();
}

$conn->close();
?>
