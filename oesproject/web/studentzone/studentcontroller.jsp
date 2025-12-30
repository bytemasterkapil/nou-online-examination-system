<%@page import="dbpack.DbManager"%>

<%
    if(request.getParameter("page").equals("changepassword"))
    {
        String oldpassword=request.getParameter("oldpassword");
        String newpassword=request.getParameter("newpassword");
        String userid=session.getAttribute("rollno").toString();
        DbManager dm=new DbManager();
        String query="update login set password='"+newpassword+"' where userid='"+userid+"' and password='"+oldpassword+"' ";
        if(dm.insertUpdateDelete(query)==true){
            response.sendRedirect("logout.jsp");
        }
        else
        {
            out.print("<script>alert('password not change');window.location.href='changepassword.jsp';</script>");
            
        }
        
    }
    else if(request.getParameter("page").equals("update")){
        String rollno=request.getParameter("rollno");
        String name=request.getParameter("name");
        String fname=request.getParameter("fname");
        String mname=request.getParameter("mname");
        String address=request.getParameter("address");
        String contactno=request.getParameter("contactno");
        String emailaddress=request.getParameter("emailaddress");
        DbManager dm=new DbManager();
        String query="update studentinfo set name='"+name+"',fname='"+fname+"',mname='"+mname+"',addresss='"+address+"',contactno='"+contactno+"',emailaddress='"+emailaddress+"'where rollno='"+rollno+"' ";
        if(dm.insertUpdateDelete(query)==true){
            out.print("<script>alert('update is successfull');window.location.href='profile.jsp';</script>");
        
        
        }
        else{
        
            out.print("<script>alert('update is not successfull');window.location.href='profile.jsp';</script>");

        }
        
    
    
    
    
    }
    
    else if(request.getParameter("page").equals("exam"))
  {
      String coursename=request.getParameter("coursename");
      session.setAttribute("coursename", coursename);
      response.sendRedirect("start.jsp");
  }






%>