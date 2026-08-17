package vn.edu.eaut.lab7.listener;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@WebListener
public class AppListener implements ServletContextListener, HttpSessionListener {
    private static final Logger logger = LoggerFactory.getLogger(AppListener.class);
    private static final DateTimeFormatter formatter =
            DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        logger.info("=== Ứng dụng khởi động tại: {} ===",
                LocalDateTime.now().format(formatter));
        logger.info("Context Path: {}", sce.getServletContext().getContextPath());
        logger.info("Server Info: {}", sce.getServletContext().getServerInfo());
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        logger.info("=== Ứng dụng dừng tại: {} ===",
                LocalDateTime.now().format(formatter));
    }

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        logger.info("Session được tạo: ID={}, tại: {}",
                se.getSession().getId(),
                LocalDateTime.now().format(formatter));
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        logger.info("Session bị hủy: ID={}, tại: {}",
                se.getSession().getId(),
                LocalDateTime.now().format(formatter));
    }
}