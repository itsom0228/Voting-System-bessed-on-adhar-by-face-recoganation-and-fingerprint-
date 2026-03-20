<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - JanNirnay</title>

<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f4f6f9;
}

/* Navbar */
.navbar {
    background: #1e3a8a;
    color: white;
    padding: 15px;
    font-size: 20px;
    font-weight: bold;
}

/* Sidebar */
.sidebar {
    width: 220px;
    height: 100vh;
    background: #111827;
    position: fixed;
    top: 0;
    left: 0;
    padding-top: 60px;
}

.sidebar a {
    display: block;
    color: #cbd5e1;
    padding: 12px 20px;
    text-decoration: none;
}

.sidebar a:hover {
    background: #1f2937;
    color: white;
}

/* Main Content */
.main {
    margin-left: 220px;
    padding: 20px;
}

/* Cards */
.card-container {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
}

.card {
    flex: 1;
    min-width: 220px;
    background: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0px 2px 8px rgba(0,0,0,0.1);
}

.card h2 {
    margin: 0;
    color: #1e3a8a;
}

/* Section */
.section {
    margin-top: 30px;
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
}

table th, table td {
    padding: 10px;
    border: 1px solid #ddd;
}

table th {
    background: #1e3a8a;
    color: white;
}
</style>

</head>

<body>

<!-- Navbar -->
<div class="navbar">
    JanNirnay - Admin Dashboard
</div>

<!-- Sidebar -->
<div class="sidebar">
    <a href="#">Dashboard</a>
    <a href="create-election.jsp">Create Election</a>
    <a href="add-candidate.jsp">Add Candidate</a>
    <a href="view-candidates.jsp">View Candidates</a>
    <a href="view-booths.jsp">Booths</a>
    <a href="results.jsp">Results</a>
    <a href="audit-logs.jsp">Audit Logs</a>
    <a href="logout">Logout</a>
</div>

<!-- Main Content -->
<div class="main">

    <h2>Welcome, Admin 👋</h2>

    <!-- Stats Cards -->
    <div class="card-container">

        <div class="card">
            <h2>${totalVoters}</h2>
            <p>Total Voters</p>
        </div>

        <div class="card">
            <h2>${totalVotes}</h2>
            <p>Total Votes Cast</p>
        </div>

        <div class="card">
            <h2>${votingPercentage}%</h2>
            <p>Voting Percentage</p>
        </div>

        <div class="card">
            <h2>${activeElection}</h2>
            <p>Active Election</p>
        </div>

    </div>

    <!-- Candidate Results -->
    <div class="section">
        <h3>Candidate Vote Count</h3>

        <table>
            <tr>
                <th>Candidate Name</th>
                <th>Votes</th>
            </tr>

            <c:forEach var="c" items="${candidateResults}">
                <tr>
                    <td>${c.name}</td>
                    <td>${c.votes}</td>
                </tr>
            </c:forEach>

        </table>
    </div>

    <!-- Booth Wise Voting -->
    <div class="section">
        <h3>Booth Wise Voting</h3>

        <table>
            <tr>
                <th>Booth Name</th>
                <th>Total Votes</th>
            </tr>

            <c:forEach var="b" items="${boothStats}">
                <tr>
                    <td>${b.boothName}</td>
                    <td>${b.totalVotes}</td>
                </tr>
            </c:forEach>

        </table>
    </div>

    <!-- Live Activity -->
    <div class="section">
        <h3>Live Voting Activity</h3>

        <table>
            <tr>
                <th>Time</th>
                <th>Activity</th>
            </tr>

            <c:forEach var="log" items="${liveLogs}">
                <tr>
                    <td>${log.time}</td>
                    <td>${log.message}</td>
                </tr>
            </c:forEach>

        </table>
    </div>

</div>

</body>
</html>