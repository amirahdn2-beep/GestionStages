<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard Admin</title>
    <style>
        * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Inter', 'Segoe UI', sans-serif;
    background: #f1f3f6;
    color: #333;
}

/* ===== NAVBAR ===== */
.navbar {
    background: linear-gradient(135deg, rgb(128, 128, 192), rgb(128, 128, 255));
    color: white;
    padding: 16px 32px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 6px 20px rgba(0,0,0,0.12);
}

.navbar h1 {
    font-size: 22px;
    font-weight: 700;
}

.navbar span {
    margin-right: 15px;
    font-weight: 500;
}

.navbar a {
    color: white;
    text-decoration: none;
    padding: 8px 16px;
    border-radius: 20px;
    background: rgba(255,255,255,0.25);
    transition: 0.3s;
}

.navbar a:hover {
    background: rgba(255,255,255,0.4);
}

/* ===== CONTAINER ===== */
.container {
    max-width: 1400px;
    margin: 40px auto;
    padding: 0 25px;
}

.page-title {
    font-size: 30px;
    font-weight: 700;
    margin-bottom: 25px;
}

/* ===== STATS ===== */
.stats {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 25px;
    margin-bottom: 40px;
}

.stat-card {
    background: white;
    padding: 25px;
    border-radius: 16px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.08);
    text-align: center;
    transition: transform 0.3s;
}

.stat-card:hover {
    transform: translateY(-5px);
}

.stat-card h3 {
    font-size: 36px;
    color: #ff6fae;
    margin-bottom: 10px;
}

.stat-card p {
    font-size: 14px;
    color: #777;
    font-weight: 500;
}

/* ===== TABLE ===== */
table {
    width: 100%;
    background: white;
    border-radius: 16px;
    overflow: hidden;
    box-shadow: 0 10px 30px rgba(0,0,0,0.08);
    border-collapse: collapse;
}

thead {
    background: linear-gradient(135deg, rgb(128, 128, 192), rgb(128, 128, 255));
    color: white;
}

th {
    padding: 18px;
    font-size: 14px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

td {
    padding: 16px;
    border-bottom: 1px solid #eee;
    font-size: 14px;
}

tbody tr {
    transition: background 0.2s;
}

tbody tr:hover {
    background: #f9fafc;
}

/* ===== BADGES ===== */
.badge {
    padding: 6px 14px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 600;
}

.badge-en_attente {
    background: #fff3cd;
    color: #856404;
}

.badge-acceptee {
    background: #d4edda;
    color: #155724;
}

.badge-refusee {
    background: #f8d7da;
    color: #721c24;
}

/* ===== FORM ===== */
select {
    padding: 6px 12px;
    border-radius: 10px;
    border: 1px solid #ddd;
    outline: none;
}

.btn-update {
    padding: 6px 14px;
    background: linear-gradient(135deg, rgb(255, 128, 192), rgb(255, 128, 192));
    color: white;
    border: none;
    border-radius: 20px;
    cursor: pointer;
    font-size: 13px;
    transition: 0.3s;
}

.btn-update:hover {
    opacity: 0.85;
    transform: scale(1.05);
}

/* ===== EMPTY STATE ===== */
.no-candidatures {
    text-align: center;
    padding: 60px;
    background: white;
    border-radius: 16px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.08);
    color: #777;
}
        
    </style>
</head>
<body>
    <div class="navbar">
        <h1>👨‍💼 Dashboard Administrateur</h1>
        <div>
            <span>Admin : ${sessionScope.user.prenom} ${sessionScope.user.nom}</span>
            <a href="${pageContext.request.contextPath}/logout">Déconnexion</a>
        </div>
    </div>
    
    <div class="container">
        <h2 class="page-title">Gestion des Candidatures</h2>
        
        <div class="stats">
            <div class="stat-card">
                <h3>${candidatures.size()}</h3>
                <p>Total Candidatures</p>
            </div>
            <div class="stat-card">
                <h3>
                    <c:set var="enAttente" value="0"/>
                    <c:forEach items="${candidatures}" var="c">
                        <c:if test="${c.statut == 'en_attente'}">
                            <c:set var="enAttente" value="${enAttente + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${enAttente}
                </h3>
                <p>En Attente</p>
            </div>
            <div class="stat-card">
                <h3>
                    <c:set var="acceptees" value="0"/>
                    <c:forEach items="${candidatures}" var="c">
                        <c:if test="${c.statut == 'acceptee'}">
                            <c:set var="acceptees" value="${acceptees + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${acceptees}
                </h3>
                <p>Acceptées</p>
            </div>
            <div class="stat-card">
                <h3>
                    <c:set var="refusees" value="0"/>
                    <c:forEach items="${candidatures}" var="c">
                        <c:if test="${c.statut == 'refusee'}">
                            <c:set var="refusees" value="${refusees + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${refusees}
                </h3>
                <p>Refusées</p>
            </div>
        </div>
        
        <c:choose>
            <c:when test="${empty candidatures}">
                <div class="no-candidatures">
                    <h3>Aucune candidature pour le moment</h3>
                    <p>Les candidatures apparaîtront ici dès que les étudiants postuleront.</p>
                </div>
            </c:when>
            <c:otherwise>
                <table>
                    <thead>
                        <tr>
                            <th>Étudiant</th>
                            <th>Offre</th>
                            <th>Entreprise</th>
                            <th>Date</th>
                            <th>Statut</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${candidatures}" var="cand">
                            <tr>
                                <td>${cand.prenomEtudiant} ${cand.nomEtudiant}</td>
                                <td>${cand.titreOffre}</td>
                                <td>${cand.entreprise}</td>
                                <td>${cand.dateCandidature}</td>
                                <td>
                                    <span class="badge badge-${cand.statut}">
                                        <c:choose>
                                            <c:when test="${cand.statut == 'en_attente'}">En attente</c:when>
                                            <c:when test="${cand.statut == 'acceptee'}">Acceptée</c:when>
                                            <c:when test="${cand.statut == 'refusee'}">Refusée</c:when>
                                        </c:choose>
                                    </span>
                                </td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/admin/update-statut" method="post" style="display: inline;">
                                        <input type="hidden" name="candidatureId" value="${cand.id}">
                                        <select name="statut">
                                            <option value="en_attente" ${cand.statut == 'en_attente' ? 'selected' : ''}>En attente</option>
                                            <option value="acceptee" ${cand.statut == 'acceptee' ? 'selected' : ''}>Acceptée</option>
                                            <option value="refusee" ${cand.statut == 'refusee' ? 'selected' : ''}>Refusée</option>
                                        </select>
                                        <button type="submit" class="btn-update">✓ Mettre à jour</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>