<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Main.aspx.cs" Inherits="EYWP.Main" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Main</title>
    <style>
        :root {
            --crimson: #8B1A1A;
            --bg: #F5F0E8;
            --text: #2C2416;
            --light: #E8E0CC;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            background: var(--bg);
            color: var(--text);
            font-family: 'EB Garamond', Georgia, serif;
            font-size: 18px;
            line-height: 1.75;
            padding: 60px 40px;
        }

        .page { max-width: 860px; margin: 0 auto; }

        .page-title {
            font-family: 'Playfair Display', serif;
            font-size: 2.4rem;
            color: var(--text);
            margin-bottom: 32px;
            display: flex;
            align-items: baseline;
        }

        .page-title .dropcap {
            font-family: 'Playfair Display', serif;
            font-size: 5.5rem;
            color: var(--crimson);
            line-height: 0.8;
            margin-right: 4px;
            flex-shrink: 0;
        }

        .section { margin-bottom: 28px; }

        .section-heading {
            display: flex;
            align-items: baseline;
            margin-bottom: 10px;
            opacity: 0;
            transition: opacity 0.6s;
        }

        .section-heading .dropcap {
            font-family: 'Playfair Display', serif;
            font-size: 3.2rem;
            color: var(--crimson);
            line-height: 0.85;
            margin-right: 2px;
            flex-shrink: 0;
        }

        .section-heading .heading-text {
            font-family: 'Playfair Display', serif;
            font-size: 1.25rem;
            color: var(--text);
            font-weight: 700;
        }

        .subsection-heading {
            display: flex;
            align-items: baseline;
            margin-bottom: 6px;
            margin-top: 16px;
        }

        .subsection-heading .dropcap {
            font-family: 'Playfair Display', serif;
            font-size: 2.2rem;
            color: var(--crimson);
            line-height: 0.85;
            margin-right: 2px;
            flex-shrink: 0;
        }

        .subsection-heading .heading-text {
            font-family: 'EB Garamond', serif;
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--text);
        }

        #typewriter-intro {
            font-size: 1.1rem;
            color: var(--text);
            white-space: pre-wrap;
            margin-bottom: 32px;
            text-indent: 0;
        }

        #typewriter-intro::after {
            content: '|';
            animation: blink 0.7s infinite;
        }

        #typewriter-intro.done::after {
            display: none;
        }

        @keyframes blink {
            0%, 100% { opacity: 1; }
            50%       { opacity: 0; }
        }

        .capabilities { margin-top: 16px; }

        .cap-item {
            display: flex;
            align-items: baseline;
            gap: 10px;
            margin-bottom: 12px;
            opacity: 0;
            transition: opacity 0.4s;
        }

        .cap-item.visible { opacity: 1; }

        .cap-item .cap-text {
            font-size: 1rem;
            color: var(--text);
            white-space: pre-wrap;
        }

        .cap-item .cap-text::after {
            content: '|';
            animation: blink 0.7s infinite;
        }

        .cap-item .cap-text.done::after {
            display: none;
        }

        .cap-item a {
            font-family: 'Playfair Display', serif;
            font-size: 1rem;
            color: var(--crimson);
            text-decoration: none;
            font-weight: 700;
            flex-shrink: 0;
            min-width: 140px;
        }

        .cap-item a:hover { text-decoration: underline; }

        p { text-indent: 1.5em; margin-bottom: 10px; }
        .intro p { text-indent: 0; }

        .divider {
            border: none;
            border-top: 1px solid var(--light);
            margin: 36px 0;
        }

        .stable {
            border-collapse: collapse;
            width: 100%;
            font-family: sans-serif;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.15);
        }

        .signup-box {
            margin-top: 10px;
            font-size: 1rem;
            color: var(--text);
        }

        .login-box {
            margin-top: 10px;
            font-size: 1rem;
            color: var(--text);
        }
    </style>
</head>
<body>
    <div class="page">

        <div class="page-title">
            <span class="dropcap">W</span>elcome to our site.
        </div>

        <p id="typewriter-intro"></p>

        <hr class="divider">

        <div class="section-heading">
            <span class="dropcap">W</span>
            <span class="heading-text">hat you can do here</span>
        </div>

        <div class="capabilities" id="capabilities"></div>
        <div class="signup" id="signup"></div>
        <div class="login" id="login"></div>
    </div>

    <script>
        const intro = document.getElementById("typewriter-intro");
        const capContainer = document.getElementById("capabilities");
        const signupContainer = document.getElementById("signup");
        const introText =
            "Here you can improve your historical essay writing skills: " +
            "from mastering the basics to preparing for olympiads.\n\n" +
            "The site is built around a simple idea: writing a good historical essay " +
            "is a craft, and like any craft, it can be learned.";
        const sectionHeading = document.querySelector(".section-heading");
        sectionHeading.style.opacity = "0";
        sectionHeading.style.transition = "opacity 0.6s";
        const capabilities = [
            {
                link: "EssayTutor.aspx",
                label: "Essay Tutor",
                text: "Practice writing essays with real-time AI feedback on your argument, sources, and historical accuracy."
            },
            {
                link: "Dialogue.aspx",
                label: "Dialogue",
                text: "Ask a question: get an answer in the voice of a real historical school of thought."
            },
            {
                link: "Biographies.aspx",
                label: "Biographies",
                text: "A curated database of historians: their lives and major works."
            },
            {
                link: "Schools.aspx",
                label: "Schools",
                text: "An overview of major classical Russian historiographical traditions: state, monarchist and new Moscow"
            },
            {
                link: "Sources.aspx",
                label: "Sources",
                text: "A catalog of primary sources and ability to download them."
            },
            {
                link: "Profile.aspx",
                label: "Profile",
                text: "Track your progress: essays written, scores earned, skills growing."
            },
            {
                link: "Schedule.aspx",
                label: "Schedule",
                text: "Plan your preparation with a structured timeline for olympiads and exams."
            }
        ];
        const signup = "But before it all you need to";
        const login = "If you already have an account, you can";
        const speed = 15;

        function typeText(element, text, callback) {
            let i = 0;
            function step() {
                if (i < text.length) {
                    element.innerHTML += text.charAt(i);
                    i++;
                    setTimeout(step, speed);
                } else {
                    element.classList.add("done");
                    if (callback) callback();
                }
            }
            step();
        }

        function typeCap(capIndex) {
            if (capIndex >= capabilities.length) {
                showSignup();
                return;
            }

            const cap = capabilities[capIndex];

            const item = document.createElement("div");
            item.className = "cap-item";

            const link = document.createElement("a");
            link.href = cap.link;
            link.textContent = cap.label;

            const textSpan = document.createElement("span");
            textSpan.className = "cap-text";

            item.appendChild(link);
            item.appendChild(textSpan);
            capContainer.appendChild(item);

            setTimeout(() => {
                item.classList.add("visible");
                typeText(textSpan, "\u2014 " + cap.text, () => {
                    setTimeout(() => typeCap(capIndex + 1), 200);
                });
            }, 100);
        }

        function showSignup() {
            const box = document.createElement("div");
            box.className = "signup-box";
            signupContainer.appendChild(box);

            typeText(box, signup + " ", () => {
                const a = document.createElement("a");
                a.href = "SignUp.aspx";
                a.textContent = "sign up";
                a.style.color = "var(--crimson)";
                a.style.fontWeight = "700";
                a.style.marginLeft = "6px";
                box.appendChild(a);
                setTimeout(() => showLogin(), 400);
            });
        }

        function showLogin() {
            const loginContainer = document.getElementById("login");
            const box = document.createElement("div");
            box.className = "login-box";
            loginContainer.appendChild(box);

            typeText(box, login + " ", () => {
                const a = document.createElement("a");
                a.href = "Login.aspx";
                a.textContent = "log in";
                a.style.color = "var(--crimson)";
                a.style.fontWeight = "700";
                a.style.marginLeft = "6px";
                box.appendChild(a);
            });
        }

        typeText(intro, introText, () => {
            setTimeout(() => {
                sectionHeading.style.opacity = "1";
                setTimeout(() => typeCap(0), 600);
            }, 400);
        });
    </script>
</body>
</html>
