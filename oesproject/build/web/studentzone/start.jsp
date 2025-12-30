<%-- 
    Document   : adminhome
    Created on : Sep 16, 2023, 2:38:09 PM
    Author     : kapil arya
--%>
<%@page import="dbpack.Exam"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="dbpack.DbManager"%>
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
</head>
<body>
  <div class="container">
      <jsp:include page="header.jsp"/>
      
    <section class="main">
                      <h2 style="color:blue;text-align:center;">Attempt Examination</h2>
                      <br>
                    <form class="form-group" method="post" action="calc.jsp">
                        <table class="table table-bordered" style="width:70%;margin: auto;">
                       
                     <%
                       DbManager dm=new DbManager();
                       ResultSet rs=dm.select("select count(*) as tcount from qb");
                       rs.next();
                       Exam.totalques=rs.getInt("tcount");
                       String query="select * from qb where qid='"+Exam.count+"'";
                        rs=dm.select(query);
                        if(rs.next())
                        {
                            %>
                            <tr>
                                <td><%=rs.getInt("qid")%></td>
                                <td><%=rs.getString("question")%></td>
                             
                                    
                            </tr>
                            <tr>
                                <td>
                                    <input type="radio" required name="option" value="<%=rs.getString("opt1")%>"/>
                                </td>
                                <td><%=rs.getString("opt1")%></td>
                            </tr>        
                            <tr>
                                <td>
                                    <input type="radio" required name="option" value="<%=rs.getString("opt2")%>"/>
                                </td>
                                <td><%=rs.getString("opt2")%></td>
                            </tr>     
                             <tr>
                                <td>
                                    <input type="radio" required name="option" value="<%=rs.getString("opt3")%>"/>
                                </td>
                                <td><%=rs.getString("opt3")%></td>
                            </tr>
                             <tr>
                                <td>
                                    <input type="radio" required name="option" value="<%=rs.getString("opt4")%>"/>
                                </td>
                                <td><%=rs.getString("opt4")%></td>
                            </tr>
                            <td colspan="2">
                                
                                <button type="submit" style="background: #FF2907; color: #FFFFFF; width:120px;height: 30px  "   >Submit</button>
                            </td>
                           
                     <% } %> 
                        
                        </table>
                    </form>
        
        
        
        
        
        
    </section>
  </div>
</body>
</html>


<%

    }

%>