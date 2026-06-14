<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>FAQ - AutoCare</title>
    <link rel="stylesheet" type="text/css" href="FAQ.css">
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            const questions = document.querySelectorAll(".faq .question");

            questions.forEach((question) => {
                question.addEventListener("click", function() {
                    this.classList.toggle("active");
                    const answer = this.nextElementSibling;

                    if (answer.style.maxHeight) {
                        answer.style.maxHeight = null;
                    } else {
                        answer.style.maxHeight = answer.scrollHeight + "px";
                    }
                });
            });
        });
    </script>
</head>
<body>
    <header>
        <div class="container">
            <div class="navbar">
                <div class="logo">
                    <span class="logo-icon">⛽</span>
                    Auto<span>Care</span>
                </div>
                <ul class="nav-links">
                    <li><a href="homepage.jsp">Home</a></li>
                    <li><a href="PublicServiceList">Services</a></li>
                    <li><a href="PublicFuelListServlet">Fuel Prices</a></li>
                    <li><a href="AboutUs.html">About</a></li>
                    <li><a href="ContactUs.html">Contact</a></li>
                    <li><a href="FAQ.jsp">FAQ</a></li>
                    <li><a href="Login.jsp" class="btn">Book Now</a></li>
                </ul>
            </div>
        </div>
    </header>
<div class="img">
    <div class="faq">
        <h2>Frequently Asked Questions</h2>
        <div class="question">1. What services do you offer?</div>
        <div class="answer">We offer a wide range of services, including oil changes, brake repair, engine diagnostics, tire replacement, and general maintenance.</div>

        <div class="question">2. How can I book a service appointment?</div>
        <div class="answer">You can book an appointment through our website, by calling us, or visiting our service center directly.</div>

        <div class="question">3. Do you use genuine parts for repairs?</div>
        <div class="answer">Yes, we use only genuine and high-quality parts for all repairs and replacements.</div>
        
        <div class="question">4. What payment methods do you accept?</div>
        <div class="answer">We accept cash, credit/debit cards, and online payments.</div>

        <div class="question">5. Is there a warranty on repairs?</div>
        <div class="answer">Yes, we offer a warranty on parts and labor for all repairs. Please contact us for specific warranty terms.</div>

        <div class="question">6. Can I reschedule or cancel my appointment?</div>
        <div class="answer">Yes, you can reschedule or cancel your appointment by contacting us at least 24 hours in advance.</div>

        <div class="question">7. How long does a standard service take?</div>
        <div class="answer">A standard service usually takes between 1-2 hours, but the time may vary depending on your vehicle's condition.</div>

        <div class="question">8. Do you offer pick-up and drop-off services?</div>
        <div class="answer">Yes, we offer convenient pick-up and drop-off services for your vehicle within a specified area.</div>

        <!-- New Questions Added -->
        <div class="question">9. Can I get a quote for services before booking?</div>
        <div class="answer">Yes, you can request a quote through our website or by calling us directly.</div>

        <div class="question">10. What are your operating hours?</div>
        <div class="answer">We are open from Monday to Saturday, 8:00 AM to 6:00 PM. We are closed on Sundays.</div>
    </div>
</div>
   <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-column">
                    <div class="logo" style="color: white; margin-bottom: 20px;">
                        <span class="logo-icon">⛽</span>
                        Auto<span>Care</span>
                    </div>
                    <p>Your trusted partner for vehicle service and quality fuel. We're committed to keeping your vehicle in top condition.</p>
                    <div class="social-links">
                        <a href="#" class="social-icon">📘</a>
                        <a href="#" class="social-icon">📱</a>
                        <a href="#" class="social-icon">📸</a>
                        <a href="#" class="social-icon">📺</a>
                    </div>
                </div>
                <div class="footer-column">
                    <h3>Quick Links</h3>
                    <ul class="footer-links">
                        <li><a href="#home">Home</a></li>
                        <li><a href="#services">Services</a></li>
                        <li><a href="#fuel">Fuel Prices</a></li>
                        <li><a href="#testimonials">Testimonials</a></li>
                        <li><a href="#contact">Contact</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h3>Services</h3>
                    <ul class="footer-links">
                        <li><a href="#">Oil Change</a></li>
                        <li><a href="#">Brake Service</a></li>
                        <li><a href="#">Tire Service</a></li>
                        <li><a href="#">Engine Repair</a></li>
                        <li><a href="#">AC Service</a></li>
                        <li><a href="#">Car Detailing</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h3>Our Location</h3>
                    
                    <iframe src="https://www.google.com/maps/embed?pb=!1m14!1m8!1m3!1d253517.11477427508!2d79.9751129!3d6.8660302!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3ae253677083ef23%3A0x62d7407f3a8805fe!2sAuto%20Care!5e0!3m2!1sen!2ssg!4v1746875902770!5m2!1sen!2ssg" width="400" height="200" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade">
                    </iframe>
                    
                </div>
            </div>
            <div class="copyright">
                <p>&copy; 2025 AutoCare Pro. All Rights Reserved.</p>
            </div>
        </div>
    </footer>

</body>
</html>
