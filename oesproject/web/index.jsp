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
        <link rel="stylesheet" href="css/style.css" type="text/css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
        <script src="js/bootstrap.bundle.js"></script>
        <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="keywords" content="Naland Open University,nou,Patna University,Bihar University,Nalanda University,">
    <meta name="description" content="Welcome To Nalanda Open University ">
    <title>Nalanda Open University</title>
   
    <link rel="icon" href="image/logo1.png">
    <link rel="stylesheet" href="css/head.css">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <script src="https://kit.fontawesome.com/1cb6d95f2b.js" crossorigin="anonymous"></script>
    
    <link rel="stylesheet" href="css/course.css">
    
    <link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i|Raleway:300,300i,400,400i,500,500i,600,600i,700,700i|Poppins:300,300i,400,400i,500,500i,600,600i,700,700i" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/lity/2.4.1/lity.min.css" integrity="sha512-UiVP2uTd2EwFRqPM4IzVXuSFAzw+Vo84jxICHVbOA1VZFUyr4a6giD9O3uvGPFIuB2p3iTnfDVLnkdY7D/SJJQ==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="stylesheet" href="css/header.css">
    <link href='https://unpkg.com/boxicons@2.0.7/css/boxicons.min.css' rel='stylesheet'>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <link rel="stylesheet" href="css/nav.css" type="text/css">
    <link rel="stylesheet" href="css/card.css" type="text/css">
    <link rel="stylesheet" href="css/stylelog.css">
    <style>
        .cardhover
{
background: linear-gradient(to top,#FFA500 50%,#fff 50%);
background-size: 100% 200%;
background-position: top;
transition: all .5s ease-out;

}
.cardhover:hover{
  background-position: bottom;
  color: white;
}
.pad
{
  padding-left: 52px;
}

.cardhover2
{
background: linear-gradient(to bottom,#FFA500 50%,#fff 50%);
background-size: 100% 200%;
background-position: bottom;
transition: all .5s ease-out;

}
.cardhover2:hover{  
  background-position: top;
  color: white;
}

.h1k{
  text-align: center;
  background-color: aqua;
  border-radius: 2px solid green;
  
  }
  
  /*this is for header*/
 .header-top ul li
  {
 list-style-type:none;
 display:inline;
 display: inline-block;
 margin-left: 45px;
 padding-left: 29px;
 margin-left:  12px;
 
  }
  .header-top ul li a{
      text-decoration:none
  }
  .header-top ul li a:hover{
      color: #6E7ABE;
      text-decoration: underline;
  }
  
  
        
    </style>
    </head>
    <body>
        
            
            <jsp:include page="header.jsp"/>
            <jsp:include page="about.jsp"/>
<!--            <div class="row mt-2">
                    <div class="col-sm-4" style="min-height: 600px; background-color: aqua;"></div>
                    <div class="col-sm-8" style="min-height: 600px; background-color: aliceblue;"></div>
                </div>end of row-->
            
            <jsp:include page="quicklinks.jsp"/>
            <jsp:include page="courseofferedcampus.jsp"/>
            <jsp:include page="studentservices.jsp"/>
            <jsp:include page="newsevent.jsp"/>
            <jsp:include page="faculty.jsp"/>
            
            
            
           
                
               
           
                
                
                
                <jsp:include page="footer.jsp"/>      
           
                
        <script src="js/script.js"></script>
  <script src="js/nav.js"></script>
    </body>
</html>
