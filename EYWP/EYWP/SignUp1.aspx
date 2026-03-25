<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="EYWP.SignUp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sign Up — EYWP</title>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;700&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet" />
    <style>
        :root {
            --ink:       #1a1612;
            --paper:     #f7f3ec;
            --accent:    #8B1A1A;
            --accent2:   #c0392b;
            --muted:     #7a7065;
            --border:    #d9d0c0;
            --success-bg:#eaf5ea;
            --success-fg:#1e5c1e;
            --error-bg:  #fdecea;
            --error-fg:  #7a1a1a;
            --input-bg:  #fdfaf5;
            --radius:    6px;
        }

        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            background: var(--paper);
            color: var(--ink);
            font-family: 'DM Sans', sans-serif;
            font-weight: 300;
            min-height: 100vh;
            display: flex;
            align-items: flex-start;
            justify-content: center;
            padding: 60px 20px 80px;
        }

        /* decorative left rule */
        body::before {
            content: '';
            position: fixed;
            top: 0; left: 0;
            width: 4px;
            height: 100%;
            background: var(--accent);
        }

        .card {
            width: 100%;
            max-width: 560px;
            background: #fff;
            border: 1px solid var(--border);
            border-radius: 2px;
            padding: 52px 48px 48px;
            box-shadow: 6px 6px 0 var(--border);
            animation: fadeUp .45s ease both;
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(18px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* ── Header ── */
        .card-header { margin-bottom: 36px; }

        .card-header .eyebrow {
            font-size: .72rem;
            letter-spacing: .18em;
            text-transform: uppercase;
            color: var(--accent);
            margin-bottom: 10px;
            font-weight: 500;
        }

        .card-header h1 {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            font-weight: 700;
            line-height: 1.2;
            color: var(--ink);
        }

        .card-header p {
            margin-top: 10px;
            font-size: .9rem;
            color: var(--muted);
            line-height: 1.6;
        }

        /* ── Section divider ── */
        .divider {
            border: none;
            border-top: 1px solid var(--border);
            margin: 28px 0;
        }

        .section-label {
            font-size: .68rem;
            letter-spacing: .15em;
            text-transform: uppercase;
            color: var(--muted);
            margin-bottom: 16px;
            font-weight: 500;
        }

        /* ── Form fields ── */
        .field { margin-bottom: 18px; }

        .field label {
            display: block;
            font-size: .82rem;
            font-weight: 500;
            color: var(--ink);
            margin-bottom: 6px;
        }

        .field label span.req { color: var(--accent); margin-left: 2px; }

        .field input[type="text"],
        .field input[type="password"],
        .field input[type="email"],
        .field input[type="number"],
        .field select {
            width: 100%;
            padding: 10px 13px;
            background: var(--input-bg);
            border: 1px solid var(--border);
            border-radius: var(--radius);
            font-family: 'DM Sans', sans-serif;
            font-size: .9rem;
            color: var(--ink);
            transition: border-color .18s, box-shadow .18s;
            -webkit-appearance: none;
            appearance: none;
        }

        .field select {
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8' viewBox='0 0 12 8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%237a7065' stroke-width='1.5' fill='none' stroke-linecap='round'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 12px center;
            padding-right: 36px;
        }

        .field input:focus,
        .field select:focus {
            outline: none;
            border-color: var(--accent);
            box-shadow: 0 0 0 3px rgba(139,26,26,.1);
        }

        /* phone row */
        .phone-row { display: flex; gap: 10px; }
        .phone-row .prefix-wrap { width: 110px; flex-shrink: 0; }
        .phone-row .phone-wrap  { flex: 1; }

        /* hobbies */
        .hobbies-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }

        .hobby-item {
            display: flex;
            align-items: center;
            gap: 9px;
            padding: 9px 12px;
            border: 1px solid var(--border);
            border-radius: var(--radius);
            cursor: pointer;
            transition: border-color .15s, background .15s;
            font-size: .88rem;
            font-weight: 400;
            user-select: none;
        }

        .hobby-item:has(input:checked) {
            border-color: var(--accent);
            background: #fdf5f5;
        }

        .hobby-item input[type="checkbox"] {
            accent-color: var(--accent);
            width: 15px;
            height: 15px;
            flex-shrink: 0;
            cursor: pointer;
        }

        /* ── Submit button ── */
        .btn-submit {
            width: 100%;
            padding: 13px;
            margin-top: 8px;
            background: var(--accent);
            color: #fff;
            font-family: 'DM Sans', sans-serif;
            font-size: .92rem;
            font-weight: 500;
            letter-spacing: .04em;
            border: none;
            border-radius: var(--radius);
            cursor: pointer;
            transition: background .18s, transform .1s;
        }

        .btn-submit:hover  { background: var(--accent2); }
        .btn-submit:active { transform: scale(.98); }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="card">

            <div class="card-header">
                <div class="eyebrow">EYWP Platform</div>
                <h1>Create your account</h1>
                <p>Fill in the details below to get started.</p>
            </div>

            <%-- ── Account ── --%>
            <div class="section-label">Account</div>

            <div class="field">
                <label for="username">Username <span class="req">*</span></label>
                <input type="text" id="username" name="username" maxlength="30" placeholder="Choose a username" required />
            </div>

            <div class="field">
                <label for="password">Password <span class="req">*</span></label>
                <input type="password" id="password" name="password" maxlength="15" placeholder="Min 8 chars, upper, digit, special" required />
            </div>

            <div class="field">
                <label for="email">Email <span class="req">*</span></label>
                <input type="email" id="email" name="email" maxlength="50" placeholder="you@example.com" required />
            </div>

            <hr class="divider" />

            <%-- ── Personal ── --%>
            <div class="section-label">Personal details</div>

            <div class="field">
                <label for="fName">First Name <span class="req">*</span></label>
                <input type="text" id="fName" name="fName" maxlength="15" placeholder="Your first name" required />
            </div>

            <div class="field">
                <label for="lName">Last Name <span class="req">*</span></label>
                <input type="text" id="lName" name="lName" maxlength="20" placeholder="Your last name" required />
            </div>

            <div class="field">
                <label for="gender">Gender <span class="req">*</span></label>
                <select id="gender" name="gender" required>
                    <option value="">— Select —</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div class="field">
                <label for="yearBorn">Year of Birth <span class="req">*</span></label>
                <input type="number" id="yearBorn" name="yearBorn" min="1900" max="2099" placeholder="e.g. 1995" required />
            </div>

            <hr class="divider" />

            <%-- ── Contact ── --%>
            <div class="section-label">Contact</div>

            <div class="field">
                <label for="city">City <span class="req">*</span></label>
                <input type="text" id="city" name="city" maxlength="30" placeholder="Your city" required />
            </div>

            <div class="field">
                <label>Phone Number <span class="req">*</span></label>
                <div class="phone-row">
                    <div class="prefix-wrap">
                        <select id="prefix" name="prefix" required>
                            <option value="">Prefix</option>
                            <option value="050">050</option>
                            <option value="052">052</option>
                            <option value="053">053</option>
                            <option value="054">054</option>
                            <option value="055">055</option>
                            <option value="058">058</option>
                        </select>
                    </div>
                    <div class="phone-wrap">
                        <input type="text" id="phone" name="phone" maxlength="7" placeholder="7-digit number" required />
                    </div>
                </div>
            </div>

            <hr class="divider" />

            <%-- ── Hobbies ── --%>
            <div class="section-label">Hobbies</div>

            <div class="field">
                <div class="hobbies-grid">
                    <label class="hobby-item">
                        <input type="checkbox" name="hob1" value="1" /> Reading
                    </label>
                    <label class="hobby-item">
                        <input type="checkbox" name="hob2" value="1" /> Gaming
                    </label>
                    <label class="hobby-item">
                        <input type="checkbox" name="hob3" value="1" /> Cooking
                    </label>
                    <label class="hobby-item">
                        <input type="checkbox" name="hob4" value="1" /> Sports
                    </label>
                    <label class="hobby-item" style="grid-column: span 2;">
                        <input type="checkbox" name="hob5" value="1" /> Music
                    </label>
                </div>
            </div>

            <input type="submit" class="btn-submit" value="Create Account" />

            <%-- Server-side result injected here by litResult in code-behind --%>
            <asp:Literal ID="litResult" runat="server" />

        </div>
    </form>
</body>
</html>
