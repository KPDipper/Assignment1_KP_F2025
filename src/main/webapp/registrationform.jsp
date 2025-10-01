<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Form</title>
<style>
  body {
    font-family: Arial, sans-serif;
    background: url("background.jpg") no-repeat center center fixed;
    background-size: cover;
  }
  table { margin: 20px auto; border: 1px solid #ccc; padding: 15px; background: #fff; }
  td { padding: 6px; }
  .note { font-size: 12px; color: red; }
</style>
<script>
  function validateForm() {
    let uid = document.getElementById("userid").value;
    if(!/^[A-Za-z0-9]{5,12}$/.test(uid)) {
      alert("User ID must be 5 to 12 characters (letters/digits)");
      return false;
    }
    let pw = document.getElementById("password").value;
    if(!/^[A-Za-z0-9$%&*]{7,12}$/.test(pw)) {
      alert("Password must be 7 to 12 characters (letters, digits, $ % & *)");
      return false;
    }
    let name = document.getElementById("name").value;
    if(!/^[A-Za-z ]{1,20}$/.test(name)) {
      alert("Name must be alphabets only (max 20)");
      return false;
    }
    let zip = document.getElementById("zip").value;
    if(!/^[0-9]{5}$/.test(zip)) {
      alert("ZIP code must be exactly 5 digits");
      return false;
    }
    let email = document.getElementById("email").value;
    if(!/^[^ ]+@[^ ]+\.[a-z]{2,3}$/.test(email)) {
      alert("Enter a valid email");
      return false;
    }
    if(document.querySelectorAll('input[name="sex"]:checked').length === 0) {
      alert("Please select your gender");
      return false;
    }
    if(document.querySelectorAll('input[name="language"]:checked').length === 0) {
      alert("Please select at least one language");
      return false;
    }
    return true;
  }
</script>
</head>
<body>
  <form action="register" method="post" onsubmit="return validateForm();">
    <table>
      <tr><td colspan="2"><h2>Registration Form</h2></td></tr>
      <tr>
        <td>User ID</td>
        <td><input type="text" id="userid" name="userId" required><span class="note"> Required, 5–12 characters</span></td>
      </tr>
      <tr>
        <td>Password</td>
        <td><input type="password" id="password" name="password" required><span class="note"> Required, 7–12 chars</span></td>
      </tr>
      <tr>
        <td>Name</td>
        <td><input type="text" id="name" name="name" required><span class="note"> Alphabets only</span></td>
      </tr>
      <tr>
        <td>Address</td>
        <td><input type="text" name="address"><span class="note"> Optional</span></td>
      </tr>
      <tr>
        <td>Country</td>
        <td>
          <select name="country" required>
            <option value="">--Select--</option>
            <option>US</option>
            <option>Canada</option>
            <option>England</option>
          </select><span class="note"> Required</span>
        </td>
      </tr>
      <tr>
        <td>ZIP Code</td>
        <td><input type="text" id="zip" name="zip" required><span class="note"> 5 digits only</span></td>
      </tr>
      <tr>
        <td>Email</td>
        <td><input type="text" id="email" name="email" required><span class="note"> Must be valid</span></td>
      </tr>
      <tr>
        <td>Sex</td>
        <td>
          <input type="radio" name="sex" value="Male"> Male
          <input type="radio" name="sex" value="Female"> Female
        </td>
      </tr>
      <tr>
        <td>Language</td>
        <td>
          <input type="checkbox" name="language" value="English"> English
          <input type="checkbox" name="language" value="Non-English"> Non-English
        </td>
      </tr>
      <tr>
        <td>About</td>
        <td><textarea name="about"></textarea><span class="note"> Optional</span></td>
      </tr>
      <tr>
        <td>Pet</td>
        <td><img src="images/dog.jpeg" alt="Pet" width="120"></td>
      </tr>
      <tr>
        <td colspan="2" style="text-align:center;">
          <input type="submit" value="Submit">
        </td>
      </tr>
    </table>
  </form>
</body>
</html>
