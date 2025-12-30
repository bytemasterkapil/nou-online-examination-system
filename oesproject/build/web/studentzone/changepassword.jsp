<%-- 
    Document   : adminhome
    Created on : Sep 16, 2023, 2:38:09 PM
    Author     : kapil arya
--%>
<%
    if(session.getAttribute("rollno")==null)
    
    {
        response.sendRedirect("login.jsp");
    
    
    
    }
    else
    {
     
 

%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Student</title>
  <link rel="stylesheet" href="../css/student.css" type="text/css"/>
  <!-- Font Awesome Cdn Link -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"/>
  <style>
       .mainDiv {
    display: flex;
    min-height: 100%;
    align-items: center;
    justify-content: center;
    background-color: #DFE9F5;
    font-family: 'Open Sans', sans-serif;
  }
 .cardStyle {
    width: 500px;
    border-color: white;
    background: #fff;
    padding: 36px 0;
    border-radius: 4px;
    margin: 30px 0;
    box-shadow: 0px 0 2px 0 rgba(0,0,0,0.25);
  }
#signupLogo {
  max-height: 100px;
  margin: auto;
  display: flex;
  flex-direction: column;
}
.formTitle{
  font-weight: 600;
  margin-top: 20px;
  color: #8B0000;
  text-align: center;
}
.inputLabel {
  font-size: 12px;
  color: #555;
  margin-bottom: 6px;
  margin-top: 24px;
}
  .inputDiv {
    width: 70%;
    display: flex;
    flex-direction: column;
    margin: auto;
  }
input {
  height: 40px;
  font-size: 16px;
  border-radius: 4px;
  border: none;
  border: solid 1px #ccc;
  padding: 0 11px;
}
input:disabled {
  cursor: not-allowed;
  border: solid 1px #eee;
}
.buttonWrapper {
  margin-top: 40px;
}
  .submitButton {
    width: 70%;
    height: 40px;
    margin: auto;
    display: block;
    color: #fff;
    background-color: #065492;
    border-color: #065492;
    text-shadow: 0 -1px 0 rgba(0, 0, 0, 0.12);
    box-shadow: 0 2px 0 rgba(0, 0, 0, 0.035);
    border-radius: 4px;
    font-size: 14px;
    cursor: pointer;
  }
.submitButton:disabled,
button[disabled] {
  border: 1px solid #cccccc;
  background-color: #cccccc;
  color: #666666;
}

#loader {
  position: absolute;
  z-index: 1;
  margin: -2px 0 0 10px;
  border: 4px solid #f3f3f3;
  border-radius: 50%;
  border-top: 4px solid #666666;
  width: 14px;
  height: 14px;
  -webkit-animation: spin 2s linear infinite;
  animation: spin 2s linear infinite;
}

@keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
}
  </style>
</head>
<body>
    <script>
        function validate(){
            var oldPassword=document.getElementById("oldPassword");
            if(oldPassword.value=="" oldpassword.value==null){
                alert('please enter old password');
                oldPassword.focus();
                
                
                
            }
            
            else{
                document.getElementById("frmchangepassword").submit();
                
                
                
            }
                    
            
            
        }
        
    </script>
    
    
    
    <div class="container">
      <jsp:include page="header.jsp"/>
      
    <section class="main">
      
        <!--here this is the change password page  now we can code the change password-->
          
          <div class="mainDiv">
  <div class="cardStyle">
      <form action="studentcontroller.jsp" method="post" id="frmchangepassword" onsubmit="event.preventDefault();validate();">
      <input type="hidden" name="page" value="changepassword"/>
        <img src="../image/logo1 (1).png" id="signupLogo"/>
      
      <h2 class="formTitle">
        Change  Password Here
      </h2>
      <div class="inputDiv">
      <label class="inputLabel" for="oldPassword">Old Password</label>
      <input type="password" id="oldPassword" name="oldpassword" required>
    </div>
    <div class="inputDiv">
      <label class="inputLabel" for="password">New Password</label>
      <input type="password" id="newPassword" name="newpassword" required>
    </div>
      
    <div class="inputDiv">
      <label class="inputLabel" for="confirmPassword">Confirm Password</label>
      <input type="password" id="confirmPassword" name="confirmpassword">
    </div>
    
    <div class="buttonWrapper">
      <button type="submit" class="submitButton pure-button pure-button-primary">
        <span>Continue</span>
        
      </button>
    </div>
      
  </form>
  </div>
</div>
        
    </section>
  </div>
      
</body>
</html>


<%

    }

%>