/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

package newpackage;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 *
 * @author user
 */
public class NewClass {
    Connection con=null;
    PreparedStatement ps=null;
    ResultSet rs=null;
    
    public NewClass(){
        try{
        Class.forName("com.mysql.jdbc.Driver");
        con=DriverManager.getConnection("");
        
        }//end of try
        catch(ClassNotFoundException e1){
            e1.printStackTrace();
        }
        catch(SQLException e2){
            e2.printStackTrace();
        
        }
        
    }
    public boolean insertUpdateDelete(String query){
        try{
        ps=con.prepareStatement(query);
        if(ps.executeUpdate()>0){
        return true;
        }
        else{
        return false;
                }
        
        }
        catch(SQLException e1){
            return false;
        
        
        }
        
    }
    
    public ResultSet select(String query){
        try{
        ps=con.prepareStatement(query);
        rs=ps.executeQuery();
        
        
        }
        catch(SQLException e){
            e.printStackTrace();
        
        
        }
        return rs;
    }
    
    
    
    
}





