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
    </head>
    <style>
        /* Google Font CDN Link */
@import url("https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700&display=swap");

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}



.outer {
  
  background: -webkit-linear-gradient(left, #FFA500,#8B0000);
  border-radius: 6px;
  padding: 20px 60px 30px 40px;
  box-shadow: 0 5px 10px rgba(0, 0, 0, 0.2);
  
  font-size: 15px;
  font-weight: 500;
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 100vh;
  margin-left: 4rem;
  margin-right: 4rem;
  
  

}


.outer .content1 {
  display: flex;
  align-items: center;
  justify-content: space-between;
}
.outer .content1 .left-side {
  width: 25%;
  height: 100%;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  margin-top: 15px;
  position: relative;
}
.content1 .left-side::before {
  content: "";
  position: absolute;
  height: 70%;
  width: 2px;
  right: -15px;
  top: 50%;
  transform: translateY(-50%);
  background: #afafb6;
}
.content1 .left-side .details {
  margin: 34px;
  text-align: center;
}
.content1 .left-side .details i {
  font-size: 30px;
  color: #3e2093;
  margin-bottom: 5px;
}
.content1 .left-side .details .topic {
  font-size: 18px;
  font-weight: 500;
}
.content1 .left-side .details .text-one,
.content1 .left-side .details .text-two {
  font-size: 14px;
  color:black;
}

.outer .content1 .right-side {
  width: 75%;
  margin-left: 75px;
}
.content1 .right-side .topic-text {
  font-size: 23px;
  font-weight: 600;
  color: #3e2093;
}
.right-side .input-box {
  height: 55px;
  width: 100%;
  margin: 12px 0;
}
.right-side .input-box input,
.right-side .input-box textarea {
  height: 100%;
  width: 100%;
  border: none;
  outline: none;
  font-size: 16px;
  background: #f0f1f8;
  border-radius: 6px;
  padding: 0 15px;
  resize: none;
}
.right-side .message-box {
  min-height: 110px;
}
.right-side .input-box textarea {
  padding-top: 6px;
}
.right-side .button {
  display: inline-block;
  margin-top: 12px;
}
.right-side .button input[type="button"] {
  color: #fff;
  font-size: 18px;
  outline: none;
  border: none;
  padding: 8px 16px;
  border-radius: 6px;
  background: #3e2093;
  cursor: pointer;
  transition: all 0.3s ease;
}
.button input[type="button"]:hover {
  background: #5029bc;
}

@media (max-width: 950px) {
  .outer {
    width: 90%;
    padding: 30px 40px 40px 35px;
  }
  .outer .content1 .right-side {
    width: 75%;
    margin-left: 55px;
  }
}
@media (max-width: 820px) {
  .outer {
    margin: 40px 0;
    height: 100%;
  }
  .outer .content1 {
    flex-direction: column-reverse;
  }
  .outer .content1 .left-side {
    width: 100%;
    flex-direction: row;
    margin-top: 40px;
    justify-content: center;
    flex-wrap: wrap;
  }
  .outer .content1 .left-side::before {
    display: none;
  }
  .outer .content1 .right-side {
    width: 100%;
    margin-left: 0;
  }
}

/* /// */

        
        
    </style>
        
    
    <body>
        
<!--        <script>
            function contact(){
      var name=document.getElementById("name");
      var gender=document.getElementById("gender");
      var address=document.getElementById("address");
      var contactno=document.getElementById("contactno");
      var emailaddress=document.getElementById("emailaddress");
      var enquirytext=document.getElementById("enquirytext");
      if(name.value=="" || name.value==null){
          alert('please enter name');
          name.focus();
      }
      else if(gender.value=="" || gender.value==null){
          alert('please enter the gender');
         gender.focus(); 
          
      }
      else if(address.value==""||address.value==null){
          alert('please enter the address');
          gender.focus();
          
      }
      else if(contactno.value==""||contactno.value==null){
          alert('please enter the contactno');
          contactno.focus();
      }
      else if(emailaddress.value==""||emailaddress.value==null){
          alert('please enter the emailaddress');
          emailaddress.focus();
          
      }
      else if(enquirytext.value==""||enquirytext.value==null){
          alert('please enter the enquiry text');
          enquirytext.focus();
          
      }
      
      
      
      
      else{
          
          document.getElementById("contactuspage").submit();
      }
      
      
  }
            
        </script>
        -->
            
            <jsp:include page="header.jsp"/>
            <!--contact form is start here-->
            <div class="outer">
      <div class="content1">
        <div class="left-side">
          <div class="address details kapil">
            <i class="fas fa-map-marker-alt"></i>
            <div class="topic"style="color:#fff;">Address</div>
            <div class="text-one">3rd Floor, Gandhi Maidan Rd,</div>
            <div class="text-two">Bihar-800001</div> 
          
            
          </div>
          <div class="phone details">
            <i class="fas fa-phone-alt"></i>
            <div class="topic" style="color:#fff;">Phone</div>
            <div class="text-one">+91-0120 2719500</div>
            
          </div>
          <div class="email details">
            <i class="fas fa-envelope"></i>
            <div class="topic" style="color:#fff;">Email</div>
            <div class="text-one">principalnou@gmail.com</div>
          
          </div>
        </div>


        <div class="right-side">
          <div class="topic-text">Send us a message</div>
          <p style="color:#fff;">If you have any query , you can send me message from here.</p>
          <form action="controller.jsp" method="post" id="contactuspage" onsubmit="">
            <input type="hidden" name="page" value="contactus">

            <div class="input-box">
                <input type="text" placeholder="Enter your name" name="name" id="name"/>
            </div>
            <div class="">
                <input type="radio" placeholder="Enter your Gender" name="gender" value="Male" id="gender"/> Male
                <input type="radio" placeholder="Enter your Gender" name="gender" value="Female" id="gender"/> Female

            </div>
            <div class="input-box message-box">
              <textarea placeholder="Enter your Address" name="address" id="address"></textarea>
            </div>
            <div class="input-box">
                <input type="number" placeholder="Enter your Contact No" name="contactno" id="contactno"/>
            </div>

            <div class="input-box">
              <input type="text" placeholder="Enter your email" name="emailaddress" id="emailaddress"/>
            </div>
            <div class="input-box message-box">
                <textarea placeholder="Enter your message" name="enquirytext" id="enquirytext"></textarea>
            </div>
            <div class="button">
                <button class="btn btn-success">Submit</button>
            </div>
          </form>
        </div>
      </div>
    </div>
            

            <!--contact form is end here-->
            <jsp:include page="studentservices.jsp"/>
            <jsp:include page="footer.jsp"/>      
           
                
        <script src="js/script.js"></script>
  <script src="js/nav.js"></script>
    </body>
</html>
