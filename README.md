# 🧮 JSP Servlet Calculator

A web-based calculator built with Java, JSP and Servlets.
The calculations run on the server and the result appears on the same page without reloading.

## Features
- Addition, subtraction, multiplication and division
- Brackets and order of operations (`2+3*4` = `14`)
- Accurate decimal results (`0.1+0.2` = `0.3`)
- Positive/negative toggle, backspace and clear
- Keyboard support (Enter to calculate, Esc to clear)
- Error messages for invalid input and division by zero

## Tech Stack
- Java 17
- Jakarta Servlet and JSP
- Apache Tomcat 10.1
- HTML, CSS and JavaScript

## Project Structure
```
Calculator/
├── src/servlet/
│   ├── Calculate.java          # Evaluates the expression
│   └── CalculateServlet.java   # Handles requests
└── WebContent/
    └── index.jsp               # Calculator page
```

## Getting Started
### Prerequisites
- JDK 17 or newer
- Apache Tomcat 10.1
- Eclipse IDE for Enterprise Java and Web Developers

### Run in Eclipse
1. Clone this repository.
2. In Eclipse, select **File > Import > General > Existing Projects into Workspace**.
3. Choose the `Calculator` folder.
4. Add Tomcat 10.1 under **Window > Preferences > Server > Runtime Environments**.
5. Right-click the project and select **Run As > Run on Server**.
6. Open http://localhost:8080/Calculator/

### Deploy as a WAR file
1. In Eclipse, right-click the project and select **Export > WAR file**.
2. Name it `Calculator.war` and copy it into Tomcat's `webapps` folder.
3. Start Tomcat with `bin/startup.bat` (Windows) or `bin/startup.sh` (Mac/Linux).
4. Open http://localhost:8080/Calculator/

## Screenshot
![Calculator screenshot](screenshots/calculator-screenshot.png)