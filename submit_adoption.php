<?php
// Enable error reporting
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
} catch(PDOException $e) {
    header("Location: meetdog2.html?status=error");
    exit();
}

// Process form submission
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Prepare data for insertion
    $data = [
        'dog_id' => $_POST['dog_id'],
        'first_name' => $_POST['first_name'],
        'last_name' => $_POST['last_name'],
        'email' => $_POST['email'],
        'phone' => $_POST['phone'],
        'address' => $_POST['address'],
        'city' => $_POST['city'],
        'state' => $_POST['state'],
        'zip' => $_POST['zip'],
        'housing' => $_POST['housing'],
        'landlord' => $_POST['landlord'] ?? null,
        'family_members' => $_POST['family_members'],
        'children_ages' => $_POST['children_ages'] ?? null,
        'current_pets' => $_POST['current_pets'] ?? null,
        'work_schedule' => $_POST['work_schedule'],
        'exercise_plan' => $_POST['exercise_plan'],
        'experience' => $_POST['experience'],
        'why_adopt' => $_POST['why_adopt'],
        'reference1' => $_POST['reference1'],
        'reference2' => $_POST['reference2'],
        'veterinarian' => $_POST['veterinarian'] ?? null,
        'additional_info' => $_POST['additional_info'] ?? null,
        'status' => 'pending'
    ];

    // Insert data
    try {
        $sql = "INSERT INTO adoption_applications 
                (dog_id, first_name, last_name, email, phone, address, city, state, zip, 
                 housing, landlord, family_members, children_ages, current_pets, 
                 work_schedule, exercise_plan, experience, why_adopt, reference1, 
                 reference2, veterinarian, additional_info, status, submitted_at)
                VALUES 
                (:dog_id, :first_name, :last_name, :email, :phone, :address, :city, :state, :zip, 
                 :housing, :landlord, :family_members, :children_ages, :current_pets, 
                 :work_schedule, :exercise_plan, :experience, :why_adopt, :reference1, 
                 :reference2, :veterinarian, :additional_info, :status, NOW())";
        
        $stmt = $conn->prepare($sql);
        $stmt->execute($data);
        
        // Success - redirect with success message
        header("Location: meetdog2.html?status=success");
        exit();
    } catch(PDOException $e) {
        // Error - redirect with error message
        error_log("Database error: " . $e->getMessage());
        header("Location: meetdog2.html?status=error");
        exit();
    }
} else {
    // If accessed directly, redirect to form
    header("Location: meetdog2.html");
    exit();
}
?>