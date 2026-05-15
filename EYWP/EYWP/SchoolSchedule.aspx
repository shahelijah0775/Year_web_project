<%@ Page Title="SchoolSchedule" Language="C#" AutoEventWireup="true" CodeBehind="SchoolSchedule.aspx.cs" Inherits="EYWP.SchoolSchedule" %>


<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>School Schedule</title>
    <style>
        body {
    background-color: lightgoldenrodyellow;
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 20px;
}

h1 {
    text-align: center;
    color: #333;
    margin-bottom: 20px;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin: 20px auto;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

th, td {
    border: 1px solid #333;
    padding: 12px;
    text-align: center;
}

th {
    background-color: #4CAF50;
    color: white;
    font-weight: bold;
    text-transform: uppercase;
}

td:first-child {
    font-weight: bold;
    background-color: #e8e8e8;
}

.english {
    background-color: red;
    color: white;
}

.math {
    background-color: blue;
    color: white;
}

.freeperiod {
    background-color: white;
}

.computers, .webdevelopment {
    background-color: black;
    color: darkgreen;
}

.ulpan {
    background-color: pink;
}

.hinuch, .shelach {
    background-color: orange;
    color: white;
}

.history {
    background-color: brown;
    color: white;
}

.physics {
    background-color: purple;
    color: white;
}

.sports {
    background-color: green;
    color: white;
}
.music {
    background-color : seagreen;
    color: white;
}

    </style>
</head> 
<body>
    <form id="form1" runat="server">
        <div>
            <h1>School Schedule</h1>
            
            <table border="1">
                <thead>
                    <tr>
                        <th>Period</th>
                        <th>Sunday</th>
                        <th>Monday</th>
                        <th>Tuesday</th>
                        <th>Wednesday</th>
                        <th>Thursday</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>0</td>
                        <td class="freeperiod">Free Period</td>
                        <td class="freeperiod">Free Period</td>
                        <td class="freeperiod">Free Period</td>
                        <td class="freeperiod">Free Period</td>
                        <td class="math">Mathematics</td>
                    </tr>
                    <tr>
                        <td>1</td>
                        <td class="freeperiod">Free Period</td>
                        <td class="webdevelopment">Web Development</td>
                        <td class="english">English</td>
                        <td class="computers">Computers</td>
                        <td class="math">Mathematics</td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td class="physics">Physics</td>
                        <td class="webdevelopment">Web Development</td>
                        <td class="ulpan">Ulpan</td>
                        <td class="computers">Computers</td>
                        <td class="ulpan">Ulpan</td>
                    </tr>
                    <tr>
                        <td>3</td>
                        <td class="physics">Physics</td>
                        <td class="webdevelopment">Web Development</td>
                        <td class="ulpan">Ulpan</td>
                        <td class="ulpan">Ulpan</td>
                        <td class="ulpan">Ulpan</td>
                    </tr>
                    <tr>
                        <td>4</td>
                        <td class="math">Mathematics</td>
                        <td class="physics">Physics</td>
                        <td class="computers">Computers</td>
                        <td class="ulpan">Ulpan</td>
                        <td class="ulpan">Ulpan</td>
                    </tr>
                    <tr>
                        <td>5</td>
                        <td class="math">Mathematics</td>
                        <td class="english">English</td>
                        <td class="computers">Computers</td>
                        <td class="math">Mathematics</td>
                        <td class="ulpan">Ulpan</td>
                    </tr>
                    <tr>
                        <td>6</td>
                        <td class="hinuch">Hinuch</td>
                        <td class="english">English</td>
                        <td class="math">Mathematics</td>
                        <td class="computers">Computers</td>
                        <td class="ulpan">Ulpan</td>
                    </tr>
                    <tr>
                        <td>7</td>
                        <td class="english">English</td>
                        <td class="shelach">Shelach</td>
                        <td class="freeperiod">Free Period</td>
                        <td class="computers">Computers</td>
                        <td class="ulpan">Ulpan</td>
                    </tr>
                    <tr>
                        <td>8</td>
                        <td class="english">English</td>
                        <td class="ulpan">Ulpan</td>
                        <td class="ulpan">Ulpan</td>
                        <td class="history">History</td>
                        <td class ="ulpan">Ulpan</td>
                    </tr>
                    <tr>
                        <td>9</td>
                        <td class="music">Music</td>
                        <td class="ulpan">Ulpan</td>
                        <td class="history">History</td>
                        <td class="history">History</td>
                        <td class="ulpan">Ulpan</td>
                    </tr>
                    <tr>
                        <td>10</td>
                        <td class="freeperiod">Free Period</td>
                        <td class="ulpan">Ulpan</td>
                        <td class="freeperiod">Free Period</td>
                        <td class="sports">Sports</td>
                        <td class="freeperiod">Free Period</td>
                    </tr>
                    <tr>
                        <td>11</td>
                        <td class="freeperiod">Free Period</td>
                        <td class="freeperiod">Free Period</td>
                        <td class="freeperiod">Free Period</td>
                        <td class="sports">Sports</td>
                        <td class="freeperiod">Free Period</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </form>
</body>
</html>