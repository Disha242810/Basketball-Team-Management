<%@ include file="dbconnect.jsp"%>
<%
String npass=request.getParameter("t1");
String mob;
mob=(String) session.getAttribute("smob");


String query="Update student set password=? where mobile=?";
try{


            PreparedStatement pstmt=conn.prepareStatement(query);
            pstmt.setString(1,npass);
            pstmt.setString(2,mob);
            int row= pstmt.executeUpdate();

            if(row>0){
            response.sendRedirect("dashboard.jsp");
            }
            else {
                out.println("Password Not Upadted.");
            }

        }
        catch (Exception e){
            System.out.println(e.getMessage());
        }
%>