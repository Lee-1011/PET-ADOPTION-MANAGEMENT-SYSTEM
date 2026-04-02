<?php
// Enable error reporting for development (remove in production)
error_reporting(E_ALL);
ini_set('display_errors', 1);

// Database configuration
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "pawfectmatch_db";

// Create connection
try {
    $conn = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $conn->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
} catch(PDOException $e) {
    error_log("Database connection failed: " . $e->getMessage());
    header("Location: meetcat2.html?status=error&message=" . urlencode("Database connection failed"));
    exit();
}

// Process form submission
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Validate required fields
    $required_fields = ['cat_id', 'first_name', 'last_name', 'email', 'phone', 'address', 'city', 'state', 'zip', 'housing', 'family_members', 'work_schedule', 'environment', 'experience', 'why_adopt', 'reference1', 'reference2'];
    
    $missing_fields = [];
    foreach ($required_fields as $field) {
        if (empty($_POST[$field])) {
            $missing_fields[] = $field;
        }
    }
    
    // Check if landlord is required (when housing is 'rent')
    if ($_POST['housing'] === 'rent' && empty($_POST['landlord'])) {
        $missing_fields[] = 'landlord';
    }
    
    // Check required checkboxes
    $required_checkboxes = ['agree_terms', 'agree_homevisit', 'agree_followup'];
    foreach ($required_checkboxes as $checkbox) {
        if (!isset($_POST[$checkbox])) {
            $missing_fields[] = $checkbox;
        }
    }
    
    if (!empty($missing_fields)) {
        $error_message = "Missing required fields: " . implode(', ', $missing_fields);
        header("Location: meetcat2.html?status=error&message=" . urlencode($error_message));
        exit();
    }
    
    // Validate email format
    if (!filter_var($_POST['email'], FILTER_VALIDATE_EMAIL)) {
        header("Location: meetcat2.html?status=error&message=" . urlencode("Invalid email format"));
        exit();
    }
    
    // Prepare data for insertion
    $data = [
        'cat_id' => (int)$_POST['cat_id'],
        'first_name' => trim($_POST['first_name']),
        'last_name' => trim($_POST['last_name']),
        'email' => trim($_POST['email']),
        'phone' => trim($_POST['phone']),
        'address' => trim($_POST['address']),
        'city' => trim($_POST['city']),
        'state' => trim($_POST['state']),
        'zip' => trim($_POST['zip']),
        'housing' => $_POST['housing'],
        'landlord' => !empty($_POST['landlord']) ? trim($_POST['landlord']) : null,
        'family_members' => (int)$_POST['family_members'],
        'children_ages' => !empty($_POST['children_ages']) ? trim($_POST['children_ages']) : null,
        'current_pets' => !empty($_POST['current_pets']) ? trim($_POST['current_pets']) : null,
        'work_schedule' => trim($_POST['work_schedule']),
        'environment' => trim($_POST['environment']),
        'experience' => trim($_POST['experience']),
        'why_adopt' => trim($_POST['why_adopt']),
        'reference1' => trim($_POST['reference1']),
        'reference2' => trim($_POST['reference2']),
        'veterinarian' => !empty($_POST['veterinarian']) ? trim($_POST['veterinarian']) : null,
        'additional_info' => !empty($_POST['additional_info']) ? trim($_POST['additional_info']) : null,
        'agree_terms' => 1,
        'agree_homevisit' => 1,
        'agree_followup' => 1,
        'status' => 'pending'
    ];
    
    // Insert data
    try {
        $sql = "INSERT INTO cat_adoptions 
                (cat_id, first_name, last_name, email, phone, address, city, state, zip,
                 housing, landlord, family_members, children_ages, current_pets,
                 work_schedule, environment, experience, why_adopt, reference1,
                 reference2, veterinarian, additional_info, agree_terms, agree_homevisit,
                 agree_followup, status, submitted_at)
                VALUES 
                (:cat_id, :first_name, :last_name, :email, :phone, :address, :city, :state, :zip,
                 :housing, :landlord, :family_members, :children_ages, :current_pets,
                 :work_schedule, :environment, :experience, :why_adopt, :reference1,
                 :reference2, :veterinarian, :additional_info, :agree_terms, :agree_homevisit,
                 :agree_followup, :status, NOW())";
        
        $stmt = $conn->prepare($sql);
        $stmt->execute($data);
        
        // Get the inserted record ID
        $application_id = $conn->lastInsertId();
        
        // Success - redirect to meetcat.html
        header("Location: meetcat.html?status=success&id=" . $application_id);
        exit();
        
    } catch(PDOException $e) {
        // Log the error
        error_log("Database error: " . $e->getMessage());
        
        // Check if it's a duplicate email error
        if ($e->getCode() == 23000) {
            $error_message = "An application with this email already exists";
        } else {
            $error_message = "Database error occurred. Please try again.";
        }
        
        header("Location: meetcat2.html?status=error&message=" . urlencode($error_message));
        exit();
    }
    
} else {
    // If accessed directly, redirect to form
    header("Location: meetcat2.html");
    exit();
}
?>