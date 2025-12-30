<%-- 
    Document   : index
    Created on : Sep 9, 2023, 9:55:48 AM
    Author     : Kapil Arya
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

        <link href="css/bootstrap.css" type="text/css" rel="stylesheet"/>
        <link rel="stylesheet" href="css/footer.css" type="text/css">
        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    
        <script src="js/bootstrap.bundle.js"></script>
        <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="keywords" content="Naland Open University,nou,Patna University,Bihar University,Nalanda University,">
    <meta name="description" content="Welcome To Nalanda Open University ">
    <title>Nalanda Open University</title>
    <link rel="stylesheet" href="css/bootstrap.css" type="text/css">
    <link rel="icon" href="image/logo1.png">
    <link rel="stylesheet" href="css/head.css">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <script src="https://kit.fontawesome.com/1cb6d95f2b.js" crossorigin="anonymous"></script>
    
    <link rel="stylesheet" href="css/course.css">
    
    <link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i|Raleway:300,300i,400,400i,500,500i,600,600i,700,700i|Poppins:300,300i,400,400i,500,500i,600,600i,700,700i" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/lity/2.4.1/lity.min.css" integrity="sha512-UiVP2uTd2EwFRqPM4IzVXuSFAzw+Vo84jxICHVbOA1VZFUyr4a6giD9O3uvGPFIuB2p3iTnfDVLnkdY7D/SJJQ==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="stylesheet" href="css/header.css" type="text/css">
    <link href='https://unpkg.com/boxicons@2.0.7/css/boxicons.min.css' rel='stylesheet'>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <link rel="stylesheet" href="css/nav.css" type="text/css">
    <link rel="stylesheet" href="css/card.css" type="text/css">
    <link rel="icon" href="image/logo1 (1).png">
    <style>
        /* Import Google font - Poppins */
@import url("https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700&display=swap");

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}
.regouter {
  position: relative;
  max-width: 700px;
  width: 100%;
  background: #fff;
  padding: 25px;
  border-radius: 12px;
  box-shadow: 0 0 15px red;
  
  
}
.regouter header {
  font-size: 2rem;
  color: #FFA500;
  font-weight: 500;
  
}
.regouter .form {
  margin-top: 30px;
}
.form .input-box {
  width: 100%;
  margin-top: 20px;
}
.input-box label {
  color: #333;
}
.form :where(.input-box input, .select-box) {
  position: relative;
  height: 50px;
  width: 100%;
  outline: none;
  font-size: 1.6rem;
  color: #707070;
  margin-top: 8px;
  border: 1px solid #ddd;
  border-radius: 6px;
  padding: 0 15px;
}
.input-box input:focus {
  box-shadow: 0 1px 0 rgba(0, 0, 0, 0.1);
}
.form .column {
  display: flex;
  column-gap: 15px;
}
.form .gender-box {
  margin-top: 20px;
  
}
.gender-box h3 {
  color: #333;
  font-size: 1.6rem;
  font-weight: 400;
  margin-bottom: 8px;
  outline: none;
  
}
.form :where(.gender-option, .gender) {
  display: flex;
  align-items: center;
  column-gap: 50px;
  flex-wrap: wrap;
}
.form .gender {
  column-gap: 5px;
}
.gender input {
  accent-color: rgb(130, 106, 251);
}
.form :where(.gender input, .gender label) {
  cursor: pointer;
}
.gender label {
  color: #707070;
}
.address :where(input, .select-box) {
  margin-top: 15px;
}
.select-box select {
  height: 100%;
  width: 100%;
  outline: none;
  border: none;
  color: #707070;
  font-size: 1.6rem;
}
.form button {
  height: 55px;
  width: 100;
  color: #fff;
  font-size: 1rem;
  font-weight: 400;
  margin-top: 30px;
  border: none;
  cursor: pointer;
  transition: all 0.2s ease;
  background: rgb(130, 106, 251);
  font-size: 1.6rem;
  border-radius: 10px;
  
 
}
.form button:hover {
  background: rgb(88, 56, 250);
}
/*Responsive*/
@media screen and (max-width: 500px) {
  .form .column {
    flex-wrap: wrap;
  }
  .form :where(.gender-option, .gender) {
    row-gap: 15px;
  }
}

        
    </style>
    
    
    
    </head>
    <body>
        
      
        
        
            
            <jsp:include page="header.jsp"/>
            <div class="container-fluid">
            <div class="row">
                <div class="col-sm-12" style="display: flex;justify-content:center;background:-webkit-linear-gradient(left, #FFA500,#8B0000)">
                    <section class="regouter">
      
      <header>Registration form</header>
      <form action="controller.jsp" method="post" class="form" id="registration" >
        
        <input type="hidden" name="page" value="registration">
        <div class="input-box">
          <label>Roll No</label>
          <input type="number" placeholder="Enter your Roll No" name="rollno" id="rollno" required/>
        </div>
        <div class="input-box">
          <label>Full Name</label>
          <input type="text" placeholder="Enter full name" name="name"  id="name" required />
        </div>
        <div class="column">
        <div class="input-box">
          <label>Father Name</label>
          <input type="text" placeholder="Enter Father Name" name="fname" id="fname" required />
        </div>
        <div class="input-box">
          <label>Mother Name</label>
          <input type="text" placeholder="Enter Mother Name" name="mname" id="mname" required />
        </div>
        </div>
        <div class="gender-box">
          <h3>Gender</h3>
          <div class="gender-option">
            <div class="gender">
              <input type="radio" id="check-male" name="gender"value="Male" id="gender"/>
              <label for="check-male">male</label>
            </div>
            <div class="gender">
                <input type="radio" id="check-female" name="gender" value="Female" id="gender"/>
              <label for="check-female">Female</label>
            </div>
            <div class="gender">
              <input type="radio" id="check-other" name="gender" value="prefer not to say" id="gender"/>
              <label for="check-other">prefer not to say</label>
            </div>
          </div>
        </div>
        <div class="input-box address">
          <label>Address</label>
          <input type="text" placeholder="Enter address" name="address" id="address" required />
          
        </div>
        <div class="column">
        
        <div class="input-box">

          <div class="column">
            <div class="select-box">
                <select name="program" id="program">
                <option hidden>Select Program</option>
                <option value="B.Tech.">B.tech.</option>
                <option value="M.Tech.">M.Tech.</option>
                <option value="Diploma">Diploma</option>
              </select>
            </div>
          </div>
        </div>

        <div class="input-box">

          <div class="column">
            <div class="select-box">
                <select name="branch" id="branch">
                <option hidden>Select Branch</option>
                <option value="CS">CS</option>
                <option value="IT">IT</option>
                <option value="EC">EC</option>
                <option value="EE">EE</option>

              </select>
            </div>
          </div>
        </div>

        <div class="input-box">

          <div class="column">
            <div class="select-box">
                <select name="year" id="year">
                <option hidden>Select Year</option>
                <option value="First Year">First Year</option>
                <option value="Second Year">Second Year</option>
                <option value="Third Year">Third Year</option>
                <option value="Final Year">Final Year</option>


              </select>
            </div>
          </div>
        </div>
        </div>
        <div class="column">
        <div class="input-box">
          <label>Phone Number</label>
          <input type="number" placeholder="Enter phone number" name="contactno" id="contactno" required />
        </div>

        <div class="input-box">
          <label>Email Address</label>
          <input type="text" placeholder="Enter email address" name="emailaddress" id="emailaddress" required />
        </div>
        </div>

        <div class="column">
          
          <div class="input-box">
            <label>Password</label>
            <input type="password" placeholder="Enter Password" name="password" id="password" required />
          </div>
          <div class="input-box">
            <label>Enter Confirm Password</label>
            <input type="password" placeholder="Enter password"  name="confirmpassword" id="confirmpassword" required />
          </div>
        </div>
        
        
        <button type="submit">Register</button>
      </form>
    </section>
                    
                </div>
                </div><!--end of row-->
            </div>
            
            
            
            
           
                
               
           
                
                
                
                <jsp:include page="footer.jsp"/>      
           
                
        <script src="js/script.js"></script>
  <script src="js/nav.js"></script>
  
        
    </body>
</html>
