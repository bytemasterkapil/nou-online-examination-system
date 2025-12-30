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
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    
        <script src="js/bootstrap.bundle.js"></script>
        <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="keywords" content="Naland Open University,nou,Patna University,Bihar University,Nalanda University,">
    <meta name="description" content="Welcome To Nalanda Open University ">
    <title>Nalanda Open University</title>
    <link rel="stylesheet" href="css/bootstrap.css" type="text/css">
    <script src="js/bootstrap.bundle.js"></script>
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
    <link rel="stylesheet" href="css/stylelog.css">
    </head>
    <body>
        
        <script>
            function validate(){
                var userid=document.getElementById("userid");
                var password=document.getElementById("password");
                if(userid.value=="" || userid.value==null)
                {
                 alert('please enter userid');
                 userid.focus();
                }
                else if(password.value=="" || password.value==null)
                {
                    alert('please enter password');
                    password.focus();
                }
                else{
                    
                    document.getElementById("frmlogin").submit();
                }
                
            }
        </script>
        
            
            <jsp:include page="header.jsp"/>
            <!--here is the login form-->
            <div class="container-fluid">
                <div class="row" style="background:-webkit-linear-gradient(left, #FFA500,#8B0000)">
                    <div class="logouter">
      <form action="controller.jsp" id="frmlogin" onsubmit="event.preventDefault();validate();" method="post">
       <input type="hidden" name="page" value="login"/>   
        <label for="userid">Username:</label>
        <input type="text" id="userid" placeholder="Username here..." name="userid" />
        <label for="password">Password:</label>
        <input type="password" id="password" placeholder="Password here..." name="password"/>
        <button type="submit">Login</button>
      </form>
      <div class="ear-l"></div>
      <div class="ear-r"></div>
      <div class="panda-face">
        <div class="blush-l"></div>
        <div class="blush-r"></div>
        <div class="eye-l">
          <div class="eyeball-l"></div>
        </div>
        <div class="eye-r">
          <div class="eyeball-r"></div>
        </div>
        <div class="nose"></div>
        <div class="mouth"></div>
      </div>
      <div class="hand-l"></div>
      <div class="hand-r"></div>
      <div class="paw-l"></div>
      <div class="paw-r"></div>
    </div>
                </div>
            </div>
            
            
            
            
                     
               
           
                
            <!--end of login form-->    
                
                <jsp:include page="footer.jsp"/>      
           
                
        <script src="js/script.js"></script>
  <script src="js/nav.js"></script>
  <script src="js/scriptlog.js"></script>
    </body>
</html>
