<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - Gestion de Stages</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #1E2761 0%, #2F3C7E 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            width: 100%;
        }

        .header {
            text-align: center;
            margin-bottom: 50px;
            color: white;
        }

        .header h1 {
            font-size: 36px;
            margin-bottom: 10px;
        }

        .header p {
            font-size: 18px;
            opacity: 0.9;
        }

        .cards-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 30px;
            margin-bottom: 30px;
        }

        .card {
            background: white;
            border-radius: 12px;
            padding: 40px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.3);
        }

        .card-header {
            text-align: center;
            margin-bottom: 30px;
            border-bottom: 3px solid #F96167;
            padding-bottom: 15px;
        }

        .card-header h2 {
            font-size: 24px;
            color: #1E2761;
            margin-bottom: 5px;
        }

        .card-header .icon {
            font-size: 40px;
            margin-bottom: 10px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #2F3C7E;
            font-weight: bold;
            font-size: 14px;
        }

        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            border: 2px solid #CADCFC;
            border-radius: 6px;
            font-size: 14px;
            transition: border-color 0.3s;
        }

        input[type="email"]:focus,
        input[type="password"]:focus {
            outline: none;
            border-color: #F96167;
            box-shadow: 0 0 0 3px rgba(249, 97, 103, 0.1);
        }

        button {
            width: 100%;
            padding: 12px;
            background: #F96167;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
        }

        button:hover {
            background: #E85155;
        }

        .error {
            background: #FFE5E5;
            color: #C00;
            padding: 15px;
            border-radius: 6px;
            margin-bottom: 20px;
            text-align: center;
            display: none;
        }

        .error.show {
            display: block;
        }

        .admin-card {
            border-top: 4px solid #1E2761;
        }

        .admin-card .card-header {
            border-bottom-color: #1E2761;
        }

        .admin-card button {
            background: #1E2761;
        }

        .admin-card button:hover {
            background: #16205a;
        }

        .insfp-card {
            border-top: 4px solid #2F3C7E;
        }

        .insfp-card .card-header {
            border-bottom-color: #2F3C7E;
        }

        .insfp-card button {
            background: #2F3C7E;
        }

        .insfp-card button:hover {
            background: #1f2a52;
        }

        .student-card {
            border-top: 4px solid #F96167;
        }

        .student-card .card-header {
            border-bottom-color: #F96167;
        }

        .student-card button {
            background: #F96167;
        }

        .student-card button:hover {
            background: #E85155;
        }

        .info-text {
            text-align: center;
            color: #666;
            font-size: 13px;
            margin-top: 15px;
        }

        @media (max-width: 768px) {
            .header h1 {
                font-size: 28px;
            }

            .cards-container {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .card {
                padding: 30px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🎓 Gestion de Stages</h1>
            <p>Choisissez votre profil pour vous connecter</p>
        </div>

        <div class="cards-container">
            <!-- CARTE 1: ENTREPRISE (ADMIN) -->
            <div class="card admin-card">
                <div class="card-header">
                    <div class="icon">🏢</div>
                    <h2>Entreprise</h2>
                    <p style="color: #999; font-size: 13px; margin-top: 5px;">Gestion des candidatures</p>
                </div>

                <form method="POST" action="${pageContext.request.contextPath}/login">
                    <% if (request.getAttribute("error") != null) { %>
                        <div class="error show"><%= request.getAttribute("error") %></div>
                    <% } %>

                    <div class="form-group">
                        <label for="email-admin">Email</label>
                        <input type="email" id="email-admin" name="email" required placeholder="admin@entreprise.com">
                    </div>

                    <div class="form-group">
                        <label for="password-admin">Mot de passe</label>
                        <input type="password" id="password-admin" name="password" required placeholder="••••••••">
                    </div>

                    <button type="submit">Se connecter</button>

                    <div class="info-text">
                        👤 Accès réservé aux entreprises
                    </div>
                </form>
            </div>

            <!-- CARTE 2: INSFP RAHMANIA -->
            <div class="card insfp-card">
                <div class="card-header">
                    <div class="icon">📚</div>
                    <h2>INSFP Rahmania</h2>
                    <p style="color: #999; font-size: 13px; margin-top: 5px;">Gestion des offres</p>
                </div>

                <form method="POST" action="${pageContext.request.contextPath}/login">
                    <% if (request.getAttribute("error") != null) { %>
                        <div class="error show"><%= request.getAttribute("error") %></div>
                    <% } %>

                    <div class="form-group">
                        <label for="email-insfp">Email</label>
                        <input type="email" id="email-insfp" name="email" required placeholder="admin@insfp.dz">
                    </div>

                    <div class="form-group">
                        <label for="password-insfp">Mot de passe</label>
                        <input type="password" id="password-insfp" name="password" required placeholder="••••••••">
                    </div>

                    <button type="submit">Se connecter</button>

                    <div class="info-text">
                        📖 Accès réservé à l'institut
                    </div>
                </form>
            </div>

            <!-- CARTE 3: ÉTUDIANT -->
            <div class="card student-card">
                <div class="card-header">
                    <div class="icon">👨‍🎓</div>
                    <h2>Étudiant</h2>
                    <p style="color: #999; font-size: 13px; margin-top: 5px;">Consulter les offres</p>
                </div>

                <form method="POST" action="${pageContext.request.contextPath}/login">
                    <% if (request.getAttribute("error") != null) { %>
                        <div class="error show"><%= request.getAttribute("error") %></div>
                    <% } %>

                    <div class="form-group">
                        <label for="email-student">Email</label>
                        <input type="email" id="email-student" name="email" required placeholder="etudiant@email.com">
                    </div>

                    <div class="form-group">
                        <label for="password-student">Mot de passe</label>
                        <input type="password" id="password-student" name="password" required placeholder="••••••••">
                    </div>

                    <button type="submit">Se connecter</button>

                    <div class="info-text">
                        🎓 Accès réservé aux étudiants
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>