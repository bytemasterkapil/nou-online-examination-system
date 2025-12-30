<%@page import="dbpack.DbManager"%>
<%
    String id=request.getParameter("id");
    DbManager dm=new DbManager();
    String query="delete from course where id='"+id+"' ";
    if(dm.insertUpdateDelete(query)==true){
        
            out.print("<script>alert('course is successfully delete');window.location.href='course.jsp;'</script>");

    }
    else{
    
        out.print("<script>alert('Course is  not successfull delete');window.location.href='course.jsp;'</script>");
}
    
    



%>