<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Form Staff - Lab 5</title>

<style>
    body {
    
        font-family: 'Segoe UI', sans-serif;
        background-image: url('https://jetta.vgmtreasurechest.com/soundtracks/atelier-totori/08%20Booklet%20pg%2010-11.jpg');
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
    
    /* Background zoom animation */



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

    input, select {
        width: 100%;
        padding: 10px;
        border-radius: 10px;
        border: 2px solid #c8a6ff;
        outline: none;
        background: #ffffffcc;
        font-size: 14px;
        transition: 0.3s;
    }

    input:focus, select:focus {
        border-color: #9d79ff;
        box-shadow: 0 0 8px #c5b1ff;
    }

    .small-input {
        width: auto;
        display: inline-block;
        margin-right: 6px;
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
    <h2>👤 Staff Information</h2>

    <c:url value="/save" var="url"/>
    <form action="${url}" method="post">

        <label>Fullname:</label>
        <input name="fullname">

        <label>Birthday (MM/dd/yyyy):</label>
        <input name="birthday">

        <label>Gender:</label>
        <div style="text-align:left;">
            <input type="radio" class="small-input" name="gender" value="true"> Male
            <input type="radio" class="small-input" name="gender" value="false"> Female
        </div>

        <label>Hobbies:</label>
        <div style="text-align:left;">
            <input type="checkbox" class="small-input" name="hobbies" value="R"> Reading
            <input type="checkbox" class="small-input" name="hobbies" value="Traveling"> Traveling
            <input type="checkbox" class="small-input" name="hobbies" value="M"> Music
        </div>

        <label>Country:</label>
        <select name="country">
            <option value="VN">Vietnam</option>
            <option value="US" selected>United States</option>
        </select>

        <label>Salary:</label>
        <input name="salary">

        <button>Submit</button>
    </form>

    <h3 class="msg">${message}</h3>
</div>

</body>
</html>
