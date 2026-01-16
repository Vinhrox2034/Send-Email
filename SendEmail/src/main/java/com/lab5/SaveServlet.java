package com.lab5;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

import java.io.IOException;
import java.util.Date;
import com.lab5.Staff;
import org.apache.commons.beanutils.BeanUtils;
import org.apache.commons.beanutils.ConvertUtils;
import org.apache.commons.beanutils.converters.DateConverter;

@WebServlet("/save")
public class SaveServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/views/form.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Staff bean = new Staff();

        try {
            DateConverter dc = new DateConverter(new Date());
            dc.setPattern("MM/dd/yyyy");
            ConvertUtils.register(dc, Date.class);

            BeanUtils.populate(bean, req.getParameterMap());

            req.setAttribute("message",
                    "Received: " + bean.getFullname()
                    + " | " + bean.getCountry()
                    + " | " + bean.getSalary());

        } catch (Exception e) {
            e.printStackTrace();
        }

        req.getRequestDispatcher("/views/form.jsp").forward(req, resp);
    }
}
