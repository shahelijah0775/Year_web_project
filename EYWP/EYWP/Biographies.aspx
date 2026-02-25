<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Biographies.aspx.cs" Inherits="EYWP.Biographies" %>
<!DOCTYPE html>
<html>
<head>
    <title>Biographies</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=EB+Garamond:ital,wght@0,400;0,600;1,400&family=Playfair+Display:wght@700&display=swap" rel="stylesheet" />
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

  p { text-indent: 1.5em; margin-bottom: 10px; }
  .intro p { text-indent: 0; }

  .divider {
    border: none;
    border-top: 1px solid var(--light);
    margin: 36px 0;
  }

  .historian-name {
    font-family: 'Playfair Display', serif;
    font-size: 1.9rem;
    color: var(--crimson);
    margin-bottom: 12px;
  }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="page">

            <div class="page-title">
                <span class="dropcap">O</span><span>ur historians' biographies:</span>
            </div>
            <div class="historian-name">Vladimir Klyuchevsky</div>
            <img src="~/images\Klyuchevsky.jpg" alt="Klyuchevsky's portrait" width="300" runat="server">
            <div class="intro section">
                <p>Vasily Osipovich Klyuchevsky (1841–1911) was a preeminent Russian historian, professor at Moscow University, and academician who profoundly shaped the study of Russian history. His magnum opus, "Course of Russian History" (Курс русской истории), introduced a socio-economic approach focusing on geographical, economic, and social factors rather than just politics.</p>
            </div>

            <hr class="divider" />

            <div class="section">
                <div class="section-heading">
                    <span class="dropcap">E</span><span class="heading-text">arly life and education</span>
                </div>
                <p>Born in the Penza Governorate into a priest's family, Klyuchevsky studied at the Penza Theological Seminary before graduating from the Faculty of History and Philology of Moscow University in 1865. He became a student of Sergei Solovyov, who greatly influenced his methodology.</p>
            </div>

            <div class="section">
                <div class="section-heading">
                    <span class="dropcap">A</span><span class="heading-text">cademic career and contributions</span>
                </div>

                <div class="subsection-heading">
                    <span class="dropcap">L</span><span class="heading-text">ecturing:</span>
                </div>
                <p>He was a gifted lecturer, and his courses on Russian history at Moscow University were immensely popular.</p>

                <div class="subsection-heading">
                    <span class="dropcap">K</span><span class="heading-text">ey works:</span>
                </div>
                <p>Beyond his "Course of Russian History" (1902–1911), his important works include "The Boyar Duma of Ancient Russia" (1882), "On the Origin of Serfdom in Russia" (1885), and studies on saints' lives as historical sources.</p>

                <div class="subsection-heading">
                    <span class="dropcap">A</span><span class="heading-text">pproach:</span>
                </div>
                <p>Klyuchevsky viewed Russian history as a unique, self-contained process, yet intrinsically connected to broader European and world history. He shifted focus toward the roles of colonization, geography, and social classes in shaping the state.</p>
            </div>

            <div class="section">
                <div class="section-heading">
                    <span class="dropcap">L</span><span class="heading-text">egacy</span>
                </div>
                <p>Klyuchevsky passed away in Moscow in 1911. He is remembered as one of the most influential Russian historians, whose analytical methods and comprehensive view of history continue to be respected.</p>
            </div>

            <hr class="divider" />
            <div class="historian-name">Sergey Solovyov</div>
            <img src="~/images\Sergey_Solovyov.jpg" alt="Solovyov's portrait" width="300" runat="server">

            <div class="intro section">
                <p>Sergey Mikhaylovich Solovyov (1820–1879) was a preeminent 19th-century Russian historian and a founder of the "state school" of historiography. As a professor and rector of Moscow University, he authored the monumental 29-volume <em>History of Russia from the Earliest Times</em>, shaping the modern understanding of Russian statehood development.</p>
            </div>

            <hr class="divider" />

            <div class="section">
                <div class="section-heading">
                    <span class="dropcap">B</span><span class="heading-text">irth and Education</span>
                </div>
                <p>Born on May 17, 1820, in Moscow into a priest's family, he showed an early interest in history. He graduated from the History and Philology Department of Moscow University in 1841.</p>
            </div>

            <div class="section">
                <div class="section-heading">
                    <span class="dropcap">A</span><span class="heading-text">cademic Career</span>
                </div>
                <p>Solovyov became a professor at Moscow University in 1848, served as Dean of the Faculty of Philosophy (1850s–1860s), and was Rector of Moscow University from 1871 to 1877.</p>
            </div>

            <div class="section">
                <div class="section-heading">
                    <span class="dropcap">T</span><span class="heading-text">he State School &amp; "History of Russia"</span>
                </div>
                <p>He developed the concept that the state is the primary driving force in Russian history. His magnum opus, <em>History of Russia from the Earliest Times</em> (published 1851–1879), covered the development of the Russian state from antiquity to the reign of Catherine the Great.</p>
            </div>

            <div class="section">
                <div class="section-heading">
                    <span class="dropcap">M</span><span class="heading-text">ethodology</span>
                </div>
                <p>He introduced a systematic approach to historical periods, utilizing terms like Kievan Rus', Vladimir Rus', and Muscovite Rus' to describe the evolution of the Russian state.</p>
            </div>

            <div class="section">
                <div class="section-heading">
                    <span class="dropcap">L</span><span class="heading-text">egacy</span>
                </div>
                <p>Solovyov was an academician of the Saint Petersburg Academy of Sciences (1872). He passed away in Moscow on October 16, 1879. His work heavily influenced subsequent generations of Russian historians, including his student Vasily Klyuchevsky.</p>
            </div>

            <hr class="divider" />

            <div class="historian-name">Nikolai Mikhailovich Karamzin</div>
            <img src="~/images\Karamzin.jpg" alt="Karamzin's portrait" width="300" runat="server" >


            <div class="intro section">
                <p>Nikolai Mikhailovich Karamzin (1766–1826) was a towering figure in Russian literature and history, acting as the leader of Sentimentalism, a major reformer of the Russian language, and the official historiographer of the Russian Empire. He revolutionized Russian prose with his works like <em>Letters of a Russian Traveler</em> and <em>Poor Liza</em>, bringing it closer to conversational speech.</p>
            </div>

            <hr class="divider" />

            <div class="section">
                <div class="section-heading">
                    <span class="dropcap">E</span><span class="heading-text">arly Life and Education</span>
                </div>
                <p>Born in the Orenburg Governorate into a noble family, Karamzin received a solid education, studying foreign languages including German, French, and English, and attended boarding school in Moscow. In the 1780s, he was involved with the circle of Nikolay Novikov and the Freemasons, translating literature and engaging in intellectual life, but later broke away to pursue his own literary path.</p>
            </div>

            <div class="section">
                <div class="section-heading">
                    <span class="dropcap">L</span><span class="heading-text">iterary Career and Sentimentalism</span>
                </div>
                <p>Karamzin is considered the founder of Russian Sentimentalism.</p>

                <div class="subsection-heading">
                    <span class="dropcap">L</span><span class="heading-text">etters of a Russian Traveler (1791–1792):</span>
                </div>
                <p>Based on his trip to Europe, this work gained him popularity, introducing a subjective, emotional style to Russian travel writing.</p>

                <div class="subsection-heading">
                    <span class="dropcap">P</span><span class="heading-text">oor Liza (1792):</span>
                </div>
                <p>This story made him famous, creating a "sentimental" hero and popularizing the genre of the sentimental tale.</p>

                <div class="subsection-heading">
                    <span class="dropcap">L</span><span class="heading-text">anguage Reform:</span>
                </div>
                <p>He introduced many new words into the Russian language, such as "влияние" (influence), "впечатление" (impression), and "влюбленность" (being in love), making the literary language more elegant and accessible.</p>
            </div>

            <div class="section">
                <div class="section-heading">
                    <span class="dropcap">L</span><span class="heading-text">ater Life and Historical Works</span>
                </div>
                <p>In 1803, Tsar Alexander I appointed him the official imperial historiographer. He shifted his focus from literature to history, spending the last two decades of his life writing the monumental 12-volume <em>History of the Russian State</em> (Istoriya gosudarstva Rossiyskogo). This work was the first comprehensive, popular history of Russia, influencing generations of writers, including Alexander Pushkin.</p>
            </div>

            <div class="section">
                <div class="section-heading">
                    <span class="dropcap">L</span><span class="heading-text">egacy</span>
                </div>
                <p>Karamzin passed away in 1826 in St. Petersburg, leaving behind a legacy that transformed both Russian literature and historical understanding.</p>
            </div>

        </div>
    </form>
</body>
</html>