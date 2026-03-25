<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Schools.aspx.cs" Inherits="EYWP.Schools" %>
<!DOCTYPE html>
<html>
<head>
    <title>Schools</title>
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

  table {
    border-collapse: separate;
    border-spacing: 10px;       
  }
  th, td {
    padding: 10px;             
  }
  .page { max-width: 1200px; margin: 0 auto; }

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
  .stable
  {
    border-collapse: collapse;
    width: 100%;
    font-family: sans-serif;
    box-shadow: 0 0 20px rgba(0, 0, 0, 0.15);
  }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="page">

            <div class="page-title">
                <span class="dropcap">S</span><span>chools:</span>
            </div>
            <table>
                <tr>
                    <th>School</th>
                    <th>Description</th>
                </tr>
                <tr>
                    <th>Monarchist</th>
                    <th>The monarchist school of Russian historiography, often referred to as the gentry-conservative tradition, represents the foundational stage of professional historical science in Russia. Dominating the intellectual landscape from the 18th to the mid-19th century, this school viewed the autocracy not merely as a political system, but as the primary creative force and the very "soul" of the Russian nation.
At its core, this tradition was profoundly state-centric. Historians of this era, such as Vasily Tatishchev and later Nikolay Karamzin, argued that Russia’s immense geographical scale and diverse population necessitated a single, undivided power to maintain order and prevent "smuta" (anarchy). In this framework, the history of the country was essentially the history of its rulers. The narrative followed a teleological path: a "wise" monarch led to national prosperity, while a "weak" or "vicious" ruler invited decline and foreign intervention.
Nikolay Karamzin’s monumental History of the Russian State served as the definitive manifesto for this school. Karamzin famously asserted that "the history of the people belongs to the Tsar," effectively merging the identity of the Russian people with the biography of the state. He, and later Mikhail Pogodin, emphasized the "Official Nationality" triad—Orthodoxy, Autocracy, and Nationality—portraying the Tsar as a father figure to a passive, loyal populace. This perspective often utilized a providential lens, viewing the monarchy as a divinely ordained institution essential for Russia’s unique historical mission.
While the monarchist school was later criticized by liberal and Marxist historians for its "top-down" bias and its neglect of socio-economic processes, its contribution remains immense. These scholars were the first to systematically collect, archive, and analyze primary sources like chronicles and state acts. They moved Russian history beyond mere storytelling, attempting to find a philosophical and political logic behind the country's development, even if that logic was centered exclusively on the throne.</th>
                </tr>
                <tr>
                    <th>The Moscow School of Historiography</th>
                    <th>The Moscow School of Historiography, emerging in the late 19th and early 20th centuries, represented a decisive turn from legal abstraction toward a vivid, sociological understanding of the Russian past. While rooted in the traditions of the "State School," this movement fundamentally reoriented historical science by placing social and economic forces—rather than the state’s decrees—at the center of the narrative.
The cornerstone of this historical philosophy was the theory of colonization. This school defined the history of Russia as "the history of a country which is being colonized," suggesting that the constant movement and settlement of the population across the vast Eurasian plain was the primary engine of national development. In this view, the state was not an independent, divine entity, but a product of the shifting relationship between the people and the land. By focusing on the "internal history" of the social classes—the boyars, the clergy, and the peasantry—these historians sought to explain how Russia’s unique social structure was forged by the harsh realities of geography and labor.
Methodologically, this school introduced a multi-factor analysis that broke the monopoly of purely political history. The rise of serfdom, for instance, was analyzed not merely as a legislative act of the tsars, but as an organic economic process tied to debt, land tenure, and the mobility of the workforce. Historical narratives shifted toward "sociological portraits," where figures like Peter the Great or Ivan the Terrible were presented not as icons of power, but as human beings shaped—and often trapped—by their social and environmental circumstances.
The legacy of this tradition lies in its transition from "statism" to a broader social history. By the early 20th century, proponents of this school, such as Pavel Milyukov and Aleksandr Kizivetter, further developed these ideas by emphasizing the role of local self-government and the autonomy of social orders (sosloviya). Though the school eventually faced suppression with the rise of Marxist materialism, its synthesis of geography, economics, and psychology remains a foundational framework for understanding the organic "life" of the Russian people behind the facade of the imperial state.</th>
                </tr>
                <tr>
                    <th>State school</th>
                    <th>The State School of Russian historiography, often termed the Juridical or Legal School, emerged in the mid-19th century as a sophisticated effort to apply Hegelian philosophy and organic theory to the Russian past. At its zenith, particularly in the monumental works of Sergei Solovyov, this school sought to move beyond the anecdotal "history of tsars" that characterized earlier monarchist writings, replacing it with a rigorous, process-oriented analysis of the state as a living, evolving organism.
The central pillar of this school was the belief that the state was the primary creative force in Russian history. Unlike Western European development, where social classes often preceded and shaped political structures, the Juridical School argued that in Russia, the state was the "supreme mediator" that actually called social orders (sosloviya) into existence. History was interpreted as a logical, teleological transition from "kinship" (primitive, clan-based social ties) to "statehood" (a higher form of social organization based on legal and civic order). From this perspective, the expansion of the Russian state was not merely an act of conquest, but a civilizing mission necessitated by the country's vast, open geography and the lack of natural boundaries.
Solovyov’s 29-volume History of Russia from the Earliest Times served as the definitive application of these principles. He famously reinterpreted Peter the Great not as a radical disruptor who broke with Russian tradition, but as the natural and inevitable culmination of centuries of internal growth. For Solovyov and his contemporaries like Konstantin Kavelin, the state’s reforms were the only means of ensuring national survival against external threats. They viewed the enserfment of the peasantry and the mandatory service of the nobility not as mere tyranny, but as a "state-binding" process required to mobilize a scattered, nomadic population into a unified political body.
While later historians would criticize the Juridical School for its "top-down" bias and its relative neglect of economic realities, its impact on Russian intellectual life was transformative. It introduced a systematic, scientific methodology to the study of law and administration, establishing the state as the central framework for understanding Russian identity. By framing the state as the engine of progress, the school provided a historical justification for the Great Reforms of the 1860s, arguing that the state which had once bound society together now had the historical duty to liberate it.</th>
                </tr>
            </table>

        </div>
    </form>
</body>
</html>