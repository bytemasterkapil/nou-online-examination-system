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
<%@page import="java.sql.ResultSet"%>
<%@page import="dbpack.DbManager"%>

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
      /*this css is for nav top*/

      .isDisabled{
          
          color: currentColor;
          cursor:not-allowed;
          opacity: 0.5;
  text-decoration: none;
  pointer-events: none;
  
      }
      
.main-top .profile{
  height:50px;
  width:100%;
  border:1px solid green;
  background-color:#FFFFFF;
  }

  .main-top .profile ul{
  text-decoration: none;
  color:#FFA700;
  }
  .main-top .profile ul li{
    text-decoration: none;
    display: inline;
/*    padding-right: 25px;
    padding-left: 12px;
    margin-right: 20px;
    margin-left: 12px;*/
    border-right:double red;
    font-size: 15px;

  }
  .main-top .profile ul li  img{
    border-radius: 50%;
    height: 30px;
    width: 30px;
    padding-top: 5px;
    
    
  }
  
  
  @media (max-width: 1240px){
    .main-top .profile{
      height:50px;
  width:calc(100%-280px);
    }




  }

  @media (main-width: 700px){
    .main-top .profile{
      font-size: 16px;
    }
    .main-top .profile ul li{
      font-size: 12px;
    }

    
}
.profile-view
  {
    width: 100%;
    min-height: 100vh;
    
  
  }
  .profile-view .pf-photo{
    width: 250px;
    
    float: left;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    

  }
  .profile-view .pf-details{
    
    
    min-height: 100vh;
    
  }
  
       table {
 width: 60%;
 border-collapse: collapse;

}

th, td {
 border: 1px solid black;
 padding: 8px;
 text-align: left;
}

th {
 background-color: #8B0000;
 color: #fff
}

tr:nth-child(even) {
 background-color: #f2f2f2;
}

tr:hover {
 background-color: #ddd;
}
.delbt{
    color: #fff;
    background: red;
    width: 100%
}

@media screen and (max-width: 600px) {
            table, th, td {
                width: 100%;
                display: block;
                text-align: left;
            }

            th, td {
                padding: 8px;
            }
        }
  
  
  </style>

</head>
<body>
  <div class="container">
      <jsp:include page="header.jsp"/>
      
    <section class="main">
      <div class=main-top>
        <div class="profile">
            <%
            String rollno=session.getAttribute("rollno").toString();
            DbManager dm=new DbManager();
            ResultSet rs=dm.select("select * from studentinfo where rollno='"+rollno+"'");
            
            if(rs.next()){
                
              
                    
            %>
            
        <ul>
          
          <li style="color: #FF2907; margin-right: 20px;
    margin-left: 12px;"><%=rs.getString("name")%></li><!--name-->
          <li><%=rs.getString("emailaddress")%></li><!--email-->
          <li style="margin-right: 20px; margin-left: 12px;">
              <img src="../image/student1.png" alt="profile avatar">
          </li>
          <li style="margin-right: 20px;
    margin-left: 12px;"><%=rs.getString("contactno")%></li><!--contactno-->
          <li style="margin-left: 12px;"><%=rs.getString("program")%>   <%=rs.getString("branch")%></li><!--course name-->
        </ul>
            
                
         <%
            }%>


      </div>
      </div>
      <br>
      

      <div class="profile-view">
        <div class="pf-photo">
          <img src="../image/k2.jpg" alt="student image" width="220" height="300" style="border-radius: 50%;">
          
        </div>

        <div class="pf-details">
            
          <h3 style="text-align: center;">
            <i class="fa fa-user"></i>  About Us
          </h3>
          <br>

          <table style="margin: 0 auto">
            <thead>
                
               <tr>
                
                 <th>Roll no</th>
                 <th><%=rs.getString("rollno")%></th>
                
           
               </tr>
            </thead>
            
            <tbody>
              
            <tr>
                               
                           </tr>
                           <tr>
                               <td>Name</td>
                               <td><%=rs.getString("name")%></td>
                           </tr>
                           <tr>
                               <td>Father Name</td>
                               <td><%=rs.getString("fname")%></td>
                           </tr>
                           <tr>
                               <td>Mother Name</td>
                               <td><%=rs.getString("mname")%></td>
                           </tr>
                           <tr>
                               <td>Gender</td>
                               <td><%=rs.getString("gender")%></td>
                           </tr>
                           <tr>
                               <td>Address</td>
                               <td><%=rs.getString("address")%></td>
                           </tr>
                           <tr>
                               <td>Program</td>
                               <td><%=rs.getString("Program")%></td>
                           </tr>
                           <tr>
                               <td>Branch</td>
                               <td><%=rs.getString("branch")%></td>
                           </tr>
                           <tr>
                               <td>Year</td>
                               <td><%=rs.getString("year")%></td>
                           </tr>
                           <tr>
                               <td>Contact Number</td>
                               <td><%=rs.getString("contactno")%></td>
                           </tr>
                           <tr>
                               <td>Email Address</td>
                               <td><%=rs.getString("emailaddress")%></td>
                           </tr>
                           <tr>
                               <td>Reg.Date</td>
                               <td><%=rs.getString("regdate")%></td>
                           </tr>
                           <tr>
                               <td></td>
                               <td>
                                   <button style="width: 100%;height: 32px;background: #FFFFFF;">
                                       <a disabled="disabled" class="isDisabled" href="update.jsp?rollno=<%=rs.getString("rollno")%>" style="color:red;font-weight: 700;">
                                           Update
                                       </a>
                                   </button>
                               </td>
                           </tr>
                           
                           
                           
            
            
            
                
                
         
            </tbody>
           </table>
           





        </div>


      </div>


        
        
        
    </section>
  </div>
</body>
</html>


<%

    }

%>