package com.lab5;

import java.io.IOException;
import java.util.Properties;

import javax.mail.Message;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class SendMailServlet
 */
@WebServlet("/SendMailServlet")
public class Mailer extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Mailer() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		request.getRequestDispatcher("/views/send-mail.jsp").forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		request.setCharacterEncoding("utf-8");
		response.setCharacterEncoding("utf-8");

		final String username = "luunguyenthy@gmail.com";
		final String password = "xvjl jkvr uyaw fler";

	

		Properties props = new Properties () ;
		props.put ("mail.smtp.host", "smtp.gmail.com");
		props.put ("mail.smtp.port", "587");
		props.put ("mail.smtp.auth", "true");
		props.put ("mail.smtp.starttls.enable", "true");
		
		
		Session s = Session. getInstance(props, new javax.mail. Authenticator () {
			@Override
			protected PasswordAuthentication getPasswordAuthentication () {
			return new PasswordAuthentication (username, password) ;
			}
			});
			String toemail = request.getParameter("to");
			String subject = request.getParameter("subject");
			String content = request.getParameter("content");
			try {
			Message msg = new MimeMessage (s);
			msg.setFrom(new InternetAddress (username));
			msg.addRecipient (Message.RecipientType.TO, new InternetAddress(toemail) );
			msg.setSubject (subject);
			msg.setText (content);
			Transport.send(msg);
			} catch (Exception e) {
			    e.printStackTrace();
			    request.setAttribute("message", "Lỗi gửi mail: " + e.getMessage());
			}
  
			// kiểm tra gửi mail
			if (toemail.equalsIgnoreCase("") || subject.equalsIgnoreCase ("") || content.equalsIgnoreCase("")) {
			request.setAttribute ("message", "Vui lòng nhập đay đủ!") ;
			} else {
			request.setAttribute ("message", "Gui email thanh cong!") ;
			}
			request.getRequestDispatcher("/views/send-mail.jsp").forward(request, response);

	}

}
