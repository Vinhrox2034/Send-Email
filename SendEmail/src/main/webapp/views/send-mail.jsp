<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title> Mail Sender</title>

<style>
    body {
        font-family: 'Segoe UI', sans-serif;
        background-image: url('https://staticdelivery.nexusmods.com/mods/3729/images/1611/1611-1668169076-165876979.png');
        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;
        margin: 0;
        padding: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        position: relative;
    }

    body::before {
        content: "";
        position: absolute;
        inset: 0;
        background: rgba(120, 70, 200, 0.35);
        backdrop-filter: blur(3px);
    }

    .container {
        position: relative;
        background: rgba(255, 255, 255, 0.82);
        padding: 30px 40px;
        border-radius: 20px;
        width: 420px;
        box-shadow: 0 0 25px rgba(140, 80, 255, 0.6);
        border: 2px solid #caa8ff;
        text-align: center;
        animation: fadeIn 1s ease;
        z-index: 2;
    }

    h2 {
        margin-bottom: 15px;
        color: #7b42ff;
        text-shadow: 0 0 5px #e1c9ff;
        font-weight: 700;
    }

    label {
        display: block;
        margin: 12px 0 5px;
        text-align: left;
        font-weight: 600;
        color: #4b2c73;
    }

    input, textarea {
        width: 100%;
        padding: 10px;
        border-radius: 10px;
        border: 2px solid #c8a6ff;
        outline: none;
        background: #ffffffcc;
        font-size: 14px;
        transition: 0.3s;
    }

    input:focus, textarea:focus {
        border-color: #9d79ff;
        box-shadow: 0 0 8px #c5b1ff;
    }

    textarea {
        height: 90px;
        resize: none;
    }

    button {
        margin-top: 15px;
        padding: 12px 20px;
        width: 100%;
        background: linear-gradient(135deg, #c084ff, #8a63ff);
        border: none;
        border-radius: 14px;
        color: white;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
        box-shadow: 0 0 12px rgba(160, 100, 255, 0.7);
    }

    button:hover {
        transform: scale(1.05);
        box-shadow: 0 0 18px rgba(160, 100, 255, 1);
    }

    .msg {
        margin-top: 20px;
        font-size: 15px;
        color: #FF0000;
        font-weight: 600;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to   { opacity: 1; transform: translateY(0); }
    }
</style>

</head>
<body>

<div class="container">
    <h2>📧  Mail Sender</h2>

    <form action="${pageContext.request.contextPath}/SendMailServlet" method="post">
        <label>From:</label>
        <input name="from">

        <label>To:</label>
        <input name="to">

        <label>Subject:</label>
        <input name="subject">

        <label>Body:</label>
        <textarea name="content"></textarea>

        <button>Send Mail </button>
    </form>

    <h3 class="msg">${message}</h3>
</div>

</body>
</html>
