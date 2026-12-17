-- ICOOR v4: review before execution. Existing schema, no destructive statements.

-- Content descriptions are rewritten from indexed source pages. Documents not copied locally.

BEGIN;

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/','page','ICOOR','## Cooperation Is Our Strength
ICOOR brings universities together to advance optimization and operations research. The consortium promotes scientific investigation, cooperative projects and the development of open research methods.

## Discover ICOOR
[Members](/members-2) · [Mission](/mission-2) · [Expertise](/expertise) · [Projects](/european-projects)

![Research and innovation](https://www.icoor.it/wp-content/uploads/2020/05/cropped-cropped-cropped-cropped-cropped-markus-spiske-wIUxLHndcLw-unsplash-scaled-2.jpg)
![Collaboration](https://www.icoor.it/wp-content/uploads/2020/06/cropped-cropped-anastasia-dulgier-OKOOGO578eo-unsplash-scaled-1.jpg)
![Technology](https://www.icoor.it/wp-content/uploads/2020/05/cropped-maksim-shutov-kdLKidl6Lrc-unsplash-scaled-2.jpg)','Interuniversity Consortium for Optimization and Operation Research',NULL,'published',0,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = 'Interuniversity Consortium for Optimization and Operation Research' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'ICOOR' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 0 AND c.show_in_nav = true THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'ICOOR' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 0 AND c.show_in_nav = true THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'ICOOR' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 0 AND c.show_in_nav = true THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'ICOOR' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 0 AND c.show_in_nav = true THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = 'Interuniversity Consortium for Optimization and Operation Research') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'ICOOR' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 0 AND c.show_in_nav = true);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/who-we-are-giusto','page','About Us','## Who we are
ICOOR pools the skills of university researchers to support innovative national and international research. Its network combines expertise in mathematical optimization and real-world applications, including sustainable mobility, freight logistics and intelligent transport.

Discover the universities, mission, competencies and partnerships behind the consortium.','The consortium, its people and its mission',NULL,'published',10,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'About us' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 10 AND c.show_in_nav = true THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'About us' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 10 AND c.show_in_nav = true THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'About us' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 10 AND c.show_in_nav = true THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'About us' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 10 AND c.show_in_nav = true THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'About us' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 10 AND c.show_in_nav = true);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/members-2','page','Members','## Nine Italian universities working together
The consortium connects complementary academic capabilities in quantitative decision support and optimization. Its presence across Italy enables cooperation with companies and public institutions in different local contexts.

![Traffic optimization](https://www.icoor.it/wp-content/uploads/2020/06/cropped-revolt-g-DpBFxFybs-unsplash-scaled-1.jpg)
![Bologna](https://www.icoor.it/wp-content/uploads/2020/06/cropped-luca-tacinelli-an9viHZs3w-unsplash-scaled-1.jpg)
![Urban mobility](https://www.icoor.it/wp-content/uploads/2020/06/cropped-sensei-minimal-d01u7AAsr7k-unsplash-scaled-1.jpg)

## ICOOR’s Members
- [Polytechnic University of Bari](https://www.poliba.it)
- [University of Bologna](https://www.unibo.it)
- [University of Cagliari](https://www.unica.it)
- [University of Camerino](https://www.unicam.it)
- [Polytechnic University of Milan](https://www.polimi.it)
- [University of Modena and Reggio Emilia](https://www.unimore.it)
- [University of Pisa](https://www.unipi.it)
- [University of Trieste](https://www.units.it)
- [Polytechnic University of Turin](https://www.polito.it)','Nine Italian universities','/who-we-are-giusto','published',11,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/mission-2','page','Mission','## Operations research
ICOOR promotes research and training in operational research, with a focus on innovation and sustainability.

## Collaboration
The consortium connects member universities with industry, public authorities, associations and other research organizations. This collaboration supports research initiatives at both national and international levels.

- Scientific research
- Education and training
- Technological innovation
- Sustainability','Research through collaboration','/who-we-are-giusto','published',12,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/expertise','page','Expertise','## Transport
Optimization algorithms and decision-support methods for the movement of people and goods, transport planning and assessment of mobility innovations.

## ICT
Telecommunication networks, service management, network design and 5G applications.

## Energy
Planning and optimization of energy production and distribution, including cogeneration and district heating.

## Industry
Production planning, assembly line balancing, scheduling, cutting and packing to improve efficiency, sustainability and quality.','Research and practical applications','/who-we-are-giusto','published',13,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/networks-partners','page','Networks & Partners','## Connections for research
ICOOR participates in international research and industry networks that facilitate exchange of expertise and cooperation.

## ALICE
[Alliance for Logistics Innovation through Collaboration in Europe](https://www.etp-logistics.eu)

## EFFRA
[European Factories of the Future Research Association](https://www.effra.eu)

## ERTICO
[ERTICO – ITS Europe](https://ertico.com)','National and international research networks','/who-we-are-giusto','published',14,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/operation-research','page','Work With Us','## Join our team
ICOOR welcomes motivated researchers and professionals interested in operational research, innovation, safer and more sustainable mobility and production.

## Candidate profile
The consortium seeks graduates with a master''s degree and skills in project management, operations research, optimization or computer science. Independence, flexibility and willingness to travel are valued, together with the ability to contribute to research proposals and project coordination.

## Get in touch
Send a CV and cover letter to [info@icoor.it](mailto:info@icoor.it).','Careers and research opportunities','/who-we-are-giusto','published',15,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Work with us' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 70 AND c.show_in_nav = true THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Work with us' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 70 AND c.show_in_nav = true THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Work with us' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 70 AND c.show_in_nav = true THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Work with us' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 70 AND c.show_in_nav = true THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Work with us' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 70 AND c.show_in_nav = true);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/what-we-do','page','What We Do','## Our main fields of action
Research, international projects and decision-support expertise connect ICOOR''s academic competencies with real-world challenges. Explore the three areas below.','Research, projects and focus',NULL,'published',20,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/research-pubblication','page','Research','## Research fields
ICOOR''s interdisciplinary approach brings researchers with different mathematical and technical skills together to address complex problems.

- Chemistry & Bioinformatics
- Constraint Programming & Artificial Intelligence
- Energy & Environment
- E-learning
- Facility Location
- Graph Theory
- Health Care
- Informatics
- Mathematical Programming Tools & Theory
- Network Design
- Packing & Cutting
- Production Scheduling
- Telecommunication
- Timetabling
- Transportation','Scientific research and optimization','/what-we-do','published',21,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Research' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 20 AND c.show_in_nav = true THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Research' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 20 AND c.show_in_nav = true THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Research' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 20 AND c.show_in_nav = true THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Research' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 20 AND c.show_in_nav = true THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Research' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 20 AND c.show_in_nav = true);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/our-projects','page','Projects','## Our commitment
National and international research initiatives draw on the combined skills of ICOOR''s members. The consortium works on connected and automated mobility, greener vehicles, logistics, intelligent vehicles, city mobility and safety.

[Explore the complete project catalogue](/european-projects)

## Thematic areas
- CCAM
- Green Vehicles
- Logistics
- Intelligent Vehicles
- Urban Mobility
- Safety','Research projects by thematic area','/what-we-do','published',22,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Projects' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 30 AND c.show_in_nav = true THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Projects' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 30 AND c.show_in_nav = true THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Projects' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 30 AND c.show_in_nav = true THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Projects' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 30 AND c.show_in_nav = true THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Projects' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 30 AND c.show_in_nav = true);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/contributions','page','Focus','## Optimization and decision support
Mathematical models and algorithms help identify efficient solutions to complex decision problems.

## Stakeholder and user requirements
The consortium studies needs and expectations and develops methods for involving users and stakeholders in project design.

## Evaluation and impact assessment
ICOOR develops evaluation methods and assesses the effects of project outcomes.

## Pilots, use cases and living labs
The network supports the design and coordination of field demonstrations in a variety of geographic and social settings.

## Business modeling
ICOOR studies how proposed services and technologies can generate and capture value.','Skills and knowledge for innovation','/what-we-do','published',23,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Focus' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 50 AND c.show_in_nav = true THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Focus' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 50 AND c.show_in_nav = true THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Focus' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 50 AND c.show_in_nav = true THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Focus' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 50 AND c.show_in_nav = true THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Focus' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 50 AND c.show_in_nav = true);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/european-projects','page','Projects','## National and international projects
The project portfolio brings together research partners across countries and disciplines, with particular attention to environmental and social sustainability.','Explore the ICOOR project portfolio',NULL,'published',30,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'All projects' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 40 AND c.show_in_nav = true THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'All projects' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 40 AND c.show_in_nav = true THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'All projects' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 40 AND c.show_in_nav = true THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'All projects' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 40 AND c.show_in_nav = true THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'All projects' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 40 AND c.show_in_nav = true);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/contact','page','Contacts','## Headquarters
Department of Sciences and Methods for Engineering (DISMI), University of Modena and Reggio Emilia, St. Lazzaro Campus, Via Amendola 2, Padiglione Morselli, 42122 Reggio Emilia, Italy.

## Registered office
Department of Electrical, Electronic and Information Engineering (DEI), University of Bologna, Viale Risorgimento, 40136 Bologna, Italy.

## ICOOR President
[dellamico@icoor.it](mailto:dellamico@icoor.it)

## ICOOR CEO
[federico.malucelli@icoor.it](mailto:federico.malucelli@icoor.it)

## General enquiries
[info@icoor.it](mailto:info@icoor.it)

Tax code: 02875691202','Get in touch with ICOOR',NULL,'published',40,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = 'c/o DISMI, University of Modena and Reggio Emilia
Via Amendola 2, pad. Morselli
42122 Reggio Emilia - ITALY
C.F. - 02875691202' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Contacts' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 80 AND c.show_in_nav = true THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Contacts' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 80 AND c.show_in_nav = true THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Contacts' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 80 AND c.show_in_nav = true THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Contacts' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 80 AND c.show_in_nav = true THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = 'c/o DISMI, University of Modena and Reggio Emilia
Via Amendola 2, pad. Morselli
42122 Reggio Emilia - ITALY
C.F. - 02875691202') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Contacts' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 80 AND c.show_in_nav = true);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/news-events','page','News & Events','## Our latest news
Updates from ICOOR''s projects, conferences and research activities.','News and events from the consortium',NULL,'published',50,true)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'News & events' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 60 AND c.show_in_nav = true THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'News & events' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 60 AND c.show_in_nav = true THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'News & events' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 60 AND c.show_in_nav = true THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'News & events' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 60 AND c.show_in_nav = true THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'News & events' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 60 AND c.show_in_nav = true);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration','page','Amministrazione trasparente','## Informazioni istituzionali
La sezione raccoglie le informazioni relative all''organizzazione e alle attività del Consorzio ai sensi della Legge 190/2012 e del D.Lgs. 33/2013.

## Direttore e responsabile per la trasparenza e la prevenzione della corruzione
Prof. Federico Malucelli — [federico.malucelli@icoor.it](mailto:federico.malucelli@icoor.it)
Telefono: +39 02 2399 3460
Fax: +39 02 2399 3412

## Segreteria operativa
Telefono: 0522 522612
PEC: [amministrazione@pec.icoor.it](mailto:amministrazione@pec.icoor.it)
Codice unico ufficio: UFBNU1

[Archivio documentale del sito originale](https://www.icoor.it/transparency-in-administration)','',NULL,'published',90,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Amministrazione trasparente' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 90 AND c.show_in_nav = true THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Amministrazione trasparente' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 90 AND c.show_in_nav = true THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Amministrazione trasparente' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 90 AND c.show_in_nav = true THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Amministrazione trasparente' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 90 AND c.show_in_nav = true THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Amministrazione trasparente' AND c.parent_path IS NOT DISTINCT FROM NULL AND c.nav_order = 90 AND c.show_in_nav = true);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/zevup','project','ZEV-UP','Zero-emission modular battery electric vehicles designed around urban passenger needs.

[Original project information](https://www.icoor.it/zevup)','Zero-emission modular battery electric vehicles designed around urban passenger needs.','/european-projects','published',0,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/keystone','project','KEYSTONE','![KEYSTONE project artwork](https://cordis.europa.eu/docs/results/horizon/101103/101103740_PS/keystone-01.jpg)

Interoperable digital solutions for transport enforcement and logistics data sharing.

## Programme and period
HORIZON-CL5-2022-D6-02-03 · June 2023 – May 2026.

## ICOOR role
Technical and administrative coordination through UNIMORE.

[Original project information](https://www.icoor.it/keystone)','Interoperable digital solutions for transport enforcement and logistics data sharing.','/european-projects','published',10,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/sinfonica-2','project','SINFONICA','![SINFONICA project artwork](https://www.polito.it/sites/default/files/styles/card_desktop/public/2024-10/Sinfonia%20project.png?itok=YwW5OFN2)

Inclusive cooperative, connected and automated mobility through participatory research and decision-support tools.

## Programme and period
HORIZON-CL5-2021-D6-01-05 · September 2022 – August 2025.

## ICOOR role
UNIMORE leads technical and administrative coordination; POLITO leads innovation coordination.

[Original project information](https://www.icoor.it/sinfonica-2)','Inclusive cooperative, connected and automated mobility through participatory research and decision-support tools.','/european-projects','published',20,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/olga-4','project','OLGA','![OLGA project artwork](https://static.wixstatic.com/media/804665_05302fcc7cc14d6fb21ec723b22108cd~mv2.png/v1/fit/w_2500%2Ch_1330%2Cal_c/804665_05302fcc7cc14d6fb21ec723b22108cd~mv2.png)

Sustainable airport operations, energy efficiency, air quality and low-carbon mobility.

## Programme and period
LC-GD-5-1-2020 · October 2021 – September 2026.

## ICOOR role
Support for landside multimodal access activities at Milan Malpensa.

[Original project information](https://www.icoor.it/olga-4)','Sustainable airport operations, energy efficiency, air quality and low-carbon mobility.','/european-projects','published',30,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/mobidatalab','project','MobiDataLab','Mobility data sharing and open cloud-based tools for transport stakeholders.

[Original project information](https://www.icoor.it/mobidatalab)','Mobility data sharing and open cloud-based tools for transport stakeholders.','/european-projects','published',40,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/5g-meta-2','project','5G META','Research project in the ICOOR portfolio.

[Original project information](https://www.icoor.it/5g-meta-2)','Research project in the ICOOR portfolio.','/european-projects','published',50,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/5g-loginnov','project','5G-LOGINNOV','![5G-LOGINNOV project artwork](https://knowledgeplatform.etp-logistics.eu/pluginfile.php/9541/course/overviewfiles/Logo%20KP.png)

5G-enabled innovation in logistics and transport.

[Original project information](https://www.icoor.it/5g-loginnov)','5G-enabled innovation in logistics and transport.','/european-projects','published',60,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/echarge4drivers-2','project','eCharge4Drivers','Research on improving electric vehicle charging experiences.

[Original project information](https://www.icoor.it/echarge4drivers-2)','Research on improving electric vehicle charging experiences.','/european-projects','published',70,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/fenix','project','FENIX','Federated information exchange for European logistics corridors. ICOOR coordinates activities at Genoa and Milan and contributes to cost-effectiveness evaluation.

## Period
April 2019 – April 2022 (CEF).

[Original project information](https://www.icoor.it/fenix)','Federated information exchange for European logistics corridors. ICOOR coordinates activities at Genoa and Milan and contributes to cost-effectiveness evaluation.','/european-projects','published',80,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/plan4res-2','project','plan4res','Optimization models for European integrated energy systems and planning tools. ICOOR contributes to structured modeling and decomposition methods.

## Period
November 2017 – October 2020.

[Original project information](https://www.icoor.it/plan4res-2)','Optimization models for European integrated energy systems and planning tools. ICOOR contributes to structured modeling and decomposition methods.','/european-projects','published',90,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/elviten','project','ELVITEN','Demonstrations of light electric bicycles, scooters and other vehicles in European cities, with charging integration and shared-mobility schemes.

## Period
October 2017 – October 2020.

[Original project information](https://www.icoor.it/elviten)','Demonstrations of light electric bicycles, scooters and other vehicles in European cities, with charging integration and shared-mobility schemes.','/european-projects','published',100,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/aeolix','project','AEOLIX','A collaborative cloud architecture for sharing logistics information across transport modes and supply-chain actors.

## Period
September 2016 – August 2019.

[Original project information](https://www.icoor.it/aeolix)','A collaborative cloud architecture for sharing logistics information across transport modes and supply-chain actors.','/european-projects','published',110,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/nemo','project','NeMo','Interoperable electric mobility services and cross-border charging roaming, demonstrated on a journey through nine countries.

## Period
October 2016 – September 2019.

[Original project information](https://www.icoor.it/nemo)','Interoperable electric mobility services and cross-border charging roaming, demonstrated on a journey through nine countries.','/european-projects','published',120,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/optitruck','project','optiTruck','Energy-efficient heavy goods vehicles through intelligent powertrain control and transport-system optimization.

## Period
September 2016 – August 2019.

[Original project information](https://www.icoor.it/optitruck)','Energy-efficient heavy goods vehicles through intelligent powertrain control and transport-system optimization.','/european-projects','published',130,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/success','project','SUCCESS','Efficient and sustainable urban construction freight through supply-chain optimization and consolidation centres.

## Period
May 2015 – April 2018.

[Original project information](https://www.icoor.it/success)','Efficient and sustainable urban construction freight through supply-chain optimization and consolidation centres.','/european-projects','published',140,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/co-gistics','project','CO-GISTICS','Deployment of cooperative intelligent transport services for freight and logistics at European hubs.

[Original project information](https://www.icoor.it/co-gistics)','Deployment of cooperative intelligent transport services for freight and logistics at European hubs.','/european-projects','published',150,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/m2ce','project','m2c=+e','Interdisciplinary mathematical optimization for engineering, regulatory and financial decision-making. ICOOR managed the network as grant holder under COST Action TD1207.

[Original project information](https://www.icoor.it/m2ce)','Interdisciplinary mathematical optimization for engineering, regulatory and financial decision-making. ICOOR managed the network as grant holder under COST Action TD1207.','/european-projects','published',160,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/citylog','project','citylog','Urban freight routing, adaptable delivery vehicles and innovative loading units for efficient distribution.

## Period
January 2010 – December 2012.

[Original project information](https://www.icoor.it/citylog)','Urban freight routing, adaptable delivery vehicles and innovative loading units for efficient distribution.','/european-projects','published',170,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/smartcem','project','sm@artCEM','Advanced ICT mobility services intended to improve the attractiveness and efficiency of electric vehicles in four European regions.

## Period
January 2012 – December 2014.

[Original project information](https://www.icoor.it/smartcem)','Advanced ICT mobility services intended to improve the attractiveness and efficiency of electric vehicles in four European regions.','/european-projects','published',180,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/heero2','project','Heero','Expansion of the interoperable European eCall emergency-call service and its supporting infrastructure.

## Period
January 2013 – December 2014.

[Original project information](https://www.icoor.it/heero2)','Expansion of the interoperable European eCall emergency-call service and its supporting infrastructure.','/european-projects','published',190,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/saferider','project','SAFERIDER','Integration of driver assistance and information systems in motorcycles to support rider safety and comfort.

## Period
January 2008 – December 2010.

[Original project information](https://www.icoor.it/saferider)','Integration of driver assistance and information systems in motorcycles to support rider safety and comfort.','/european-projects','published',200,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/id4ev','project','ID4EV','[Original project information](https://www.icoor.it/id4ev)','','/european-projects','published',210,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/acdc','project','ACDC','[Original project information](https://www.icoor.it/acdc)','','/european-projects','published',220,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/deserve','project','DESERVE','Tools for designing, integrating and validating advanced driver assistance software and hardware.

## Period
September 2012 – January 2015.

[Original project information](https://www.icoor.it/deserve)','Tools for designing, integrating and validating advanced driver assistance software and hardware.','/european-projects','published',230,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/mmove','project','Mmove','Exchange of sustainable mobility policies and practical tools for medium-sized cities across Europe.

## Period
October 2008 – December 2011.

[Original project information](https://www.icoor.it/mmove)','Exchange of sustainable mobility policies and practical tools for medium-sized cities across Europe.','/european-projects','published',240,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/eurofot','project','EuroFOT','European field evaluation of intelligent vehicle systems and their safety, environmental and driving-efficiency impacts.

## Period
May 2008 – August 2011.

[Original project information](https://www.icoor.it/eurofot)','European field evaluation of intelligent vehicle systems and their safety, environmental and driving-efficiency impacts.','/european-projects','published',250,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/asset','project','ASSET','Integrated road, vehicle and driver information technologies for safer, more sustainable road transport.

## Period
July 2008 – August 2011.

[Original project information](https://www.icoor.it/asset)','Integrated road, vehicle and driver information technologies for safer, more sustainable road transport.','/european-projects','published',260,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/arrival','project','ARRIVAL','Algorithmic foundations for robust planning and scheduling of large-scale railway networks.

## Period
February 2006 – July 2009.

[Original project information](https://www.icoor.it/arrival)','Algorithmic foundations for robust planning and scheduling of large-scale railway networks.','/european-projects','published',270,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/isi-padas','project','Isi-PADAS','Risk-based design of partially autonomous driver assistance through integrated driver, vehicle and environment simulation.

## Period
July 2008 – June 2011.

[Original project information](https://www.icoor.it/isi-padas)','Risk-based design of partially autonomous driver assistance through integrated driver, vehicle and environment simulation.','/european-projects','published',280,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/device','project','Device','Design education that combines ergonomics, usability and user experience for children and older people.

## Period
July 2012 – March 2015.

[Original project information](https://www.icoor.it/device)','Design education that combines ergonomics, usability and user experience for children and older people.','/european-projects','published',290,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/ameplm','project','amePLM','Manufacturing design and product lifecycle management; ICOOR contributed to simulation, pilot validation and dissemination.

## Period
October 2011 – September 2014.

[Original project information](https://www.icoor.it/ameplm)','Manufacturing design and product lifecycle management; ICOOR contributed to simulation, pilot validation and dissemination.','/european-projects','published',300,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/iuwmm','project','IUWMM','[Original project information](https://www.icoor.it/iuwmm)','','/european-projects','published',310,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/ontime','project','ON-TIME','Railway traffic management and optimization to increase network capacity and reduce delays.

## Period
November 2011 – November 2014.

[Original project information](https://www.icoor.it/ontime)','Railway traffic management and optimization to increase network capacity and reduce delays.','/european-projects','published',320,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/sail','project','SAIL','Decision-support software for integrated logistics at ports and inland terminals.

## Period
November 2010 – November 2014.

[Original project information](https://www.icoor.it/sail)','Decision-support software for integrated logistics at ports and inland terminals.','/european-projects','published',330,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/rtr2024','news','ICOOR’s projects at the RTR2024','At the February 2024 road transport research conference in Brussels, ICOOR contributed to discussions of SINFONICA and other European mobility projects.

[Read the original article](https://www.icoor.it/rtr2024)','At the February 2024 road transport research conference in Brussels, ICOOR contributed to discussions of SINFONICA and other European mobility projects.','/news-events','published',0,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/zev-up','news','ZEV-UP is starting!','The Horizon Europe project launched in Brussels on 8–9 February 2024, focusing on modular battery-electric urban transport.

[Read the original article](https://www.icoor.it/zev-up)','The Horizon Europe project launched in Brussels on 8–9 February 2024, focusing on modular battery-electric urban transport.','/news-events','published',10,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/its-2023','news','ICOOR goes to ITS','[Read the original article](https://www.icoor.it/its-2023)','','/news-events','published',20,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/sinfonica-hasselt-university','news','SINFONICA project at the University of Hasselt','[Read the original article](https://www.icoor.it/sinfonica-hasselt-university)','','/news-events','published',30,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/eucad-2023','news','EUCAD Conference 2023: Discussing the future of CCAM','[Read the original article](https://www.icoor.it/eucad-2023)','','/news-events','published',40,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/automotive-week-2023','news','ICOOR at the Automotive Week 2023','[Read the original article](https://www.icoor.it/automotive-week-2023)','','/news-events','published',50,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/sinfonica-reggio-emilia','news','SINFONICA team in Reggio Emilia!','[Read the original article](https://www.icoor.it/sinfonica-reggio-emilia)','','/news-events','published',60,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/tra-2022','news','ICOOR at the TRA conference','[Read the original article](https://www.icoor.it/tra-2022)','','/news-events','published',70,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/sinfonica-at-the-ccam','news','SINFONICA at the CCAM association','[Read the original article](https://www.icoor.it/sinfonica-at-the-ccam)','','/news-events','published',80,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/sinfonica-meets-the-suaave-project','news','SINFONICA meets SUaaVE','[Read the original article](https://www.icoor.it/sinfonica-meets-the-suaave-project)','','/news-events','published',90,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/sinfonica','news','SINFONICA','[Read the original article](https://www.icoor.it/sinfonica)','','/news-events','published',100,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/olga-5','news','OLGA','[Read the original article](https://www.icoor.it/olga-5)','','/news-events','published',110,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/we-are-hiring','news','Two new open positions!','Historical recruitment notice; see the original for dates and conditions.

[Read the original article](https://www.icoor.it/we-are-hiring)','Historical recruitment notice; see the original for dates and conditions.','/news-events','published',120,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/mobidatalab-3','news','MOBIDATALAB','[Read the original article](https://www.icoor.it/mobidatalab-3)','','/news-events','published',130,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/5gmeta','news','5G META','[Read the original article](https://www.icoor.it/5GMETA)','','/news-events','published',140,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/5g-loginnov-2','news','5G LOGINNOV','[Read the original article](https://www.icoor.it/5g-loginnov-2)','','/news-events','published',150,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/improving-ev-charging-experience-to-speed-up-electric-mobility-revolution','news','Improving EV charging experience to speed up electric mobility revolution','[Read the original article](https://www.icoor.it/improving-ev-charging-experience-to-speed-up-electric-mobility-revolution)','','/news-events','published',160,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/elviten-vs-covid-19-the-winner-is-sustainable-mobility','news','ELVITEN vs COVID-19: the Winner is the Sustainable Mobility!','[Read the original article](https://www.icoor.it/elviten-vs-covid-19-the-winner-is-sustainable-mobility)','','/news-events','published',170,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/horizon-europe-icoors-contribute-to-the-next-research-and-innovation-framework-programme','news','Horizon Europe: ICOOR’S Contribute to the Next Research and Innovation Framework Programme','[Read the original article](https://www.icoor.it/horizon-europe-icoors-contribute-to-the-next-research-and-innovation-framework-programme)','','/news-events','published',180,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/masa-digital-day-in-modena','news','The Smart Model Area in Modena','[Read the original article](https://www.icoor.it/masa-digital-day-in-modena)','','/news-events','published',190,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/effra-workshop','news','Digitalisation and Digital Platforms for Manufacturing','[Read the original article](https://www.icoor.it/effra-workshop)','','/news-events','published',200,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN FALSE THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN FALSE THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN FALSE THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN FALSE THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (FALSE);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/statuto','page','Statuto','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/statuto)','','/transparency-in-administration','published',0,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Statuto' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 0 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Statuto' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 0 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Statuto' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 0 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Statuto' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 0 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Statuto' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 0 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/disposizioni-generali','page','Disposizioni generali','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/disposizioni-generali)','','/transparency-in-administration','published',10,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Disposizioni generali' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 10 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Disposizioni generali' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 10 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Disposizioni generali' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 10 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Disposizioni generali' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 10 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Disposizioni generali' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 10 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/organizzazione','page','Organizzazione','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/organizzazione)','','/transparency-in-administration','published',20,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Organizzazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 20 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Organizzazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 20 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Organizzazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 20 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Organizzazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 20 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Organizzazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 20 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/consulenti-e-collaboratori','page','Consulenti e collaboratori','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/consulenti-e-collaboratori)','','/transparency-in-administration','published',30,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Consulenti e collaboratori' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 30 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Consulenti e collaboratori' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 30 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Consulenti e collaboratori' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 30 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Consulenti e collaboratori' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 30 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Consulenti e collaboratori' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 30 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/personale','page','Personale','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/personale)','','/transparency-in-administration','published',40,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Personale' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 40 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Personale' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 40 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Personale' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 40 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Personale' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 40 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Personale' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 40 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/bandi-di-concorso','page','Bandi di concorso','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/bandi-di-concorso)

## Documenti reperiti
- [Bando per amministrazione ICOOR (2025)](https://www.icoor.it/wp-content/uploads/2025/05/BANDO-PER-AMMINISTRAZIONE-ICOOR-2025.pdf)
- [Bando di collaborazione (gennaio 2026)](https://www.icoor.it/wp-content/uploads/2026/01/Bando_cococo2_Gennaio2026.pdf)','','/transparency-in-administration','published',50,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Bandi di concorso' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 50 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Bandi di concorso' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 50 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Bandi di concorso' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 50 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Bandi di concorso' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 50 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Bandi di concorso' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 50 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/performance','page','Performance','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/performance)','','/transparency-in-administration','published',60,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Performance' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 60 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Performance' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 60 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Performance' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 60 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Performance' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 60 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Performance' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 60 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/enti-controllati','page','Enti controllati','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/enti-controllati)','','/transparency-in-administration','published',70,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Enti controllati' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 70 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Enti controllati' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 70 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Enti controllati' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 70 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Enti controllati' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 70 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Enti controllati' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 70 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/attivita-e-procedimenti','page','Attività e procedimenti','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/attivita-e-procedimenti)','','/transparency-in-administration','published',80,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Attività e procedimenti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 80 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Attività e procedimenti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 80 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Attività e procedimenti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 80 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Attività e procedimenti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 80 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Attività e procedimenti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 80 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/provvedimenti','page','Provvedimenti','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/provvedimenti)','','/transparency-in-administration','published',90,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Provvedimenti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 90 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Provvedimenti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 90 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Provvedimenti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 90 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Provvedimenti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 90 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Provvedimenti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 90 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/controlli-sulle-imprese','page','Controlli sulle imprese','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/controlli-sulle-imprese)','','/transparency-in-administration','published',100,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Controlli sulle imprese' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 100 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Controlli sulle imprese' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 100 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Controlli sulle imprese' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 100 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Controlli sulle imprese' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 100 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Controlli sulle imprese' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 100 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/bandi-di-gara-e-contratti','page','Bandi di gara e contratti','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/bandi-di-gara-e-contratti-2)','','/transparency-in-administration','published',110,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Bandi di gara e contratti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 110 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Bandi di gara e contratti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 110 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Bandi di gara e contratti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 110 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Bandi di gara e contratti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 110 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Bandi di gara e contratti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 110 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/sovvenzioni-contributi-sussidi-vantaggi-economici','page','Sovvenzioni, contributi, sussidi, vantaggi economici','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/sovvenzioni-contributi-sussidi-vantaggi-economici)','','/transparency-in-administration','published',120,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Sovvenzioni, contributi, sussidi, vantaggi economici' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 120 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Sovvenzioni, contributi, sussidi, vantaggi economici' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 120 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Sovvenzioni, contributi, sussidi, vantaggi economici' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 120 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Sovvenzioni, contributi, sussidi, vantaggi economici' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 120 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Sovvenzioni, contributi, sussidi, vantaggi economici' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 120 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/bilanci','page','Bilanci','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/bilanci)

- [Rendiconto consuntivo 2019](https://www.icoor.it/wp-content/uploads/2020/10/Bilancio-finanziario-2019.pdf)','','/transparency-in-administration','published',130,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Bilanci' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 130 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Bilanci' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 130 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Bilanci' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 130 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Bilanci' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 130 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Bilanci' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 130 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/beni-immobili-e-gestione-patrimonio','page','Beni immobili e gestione patrimonio','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/beni-immobili-e-gestione-patrimonio)','','/transparency-in-administration','published',140,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Beni immobili e gestione patrimonio' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 140 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Beni immobili e gestione patrimonio' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 140 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Beni immobili e gestione patrimonio' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 140 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Beni immobili e gestione patrimonio' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 140 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Beni immobili e gestione patrimonio' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 140 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/controlli-e-rilievi-sull-amministrazione','page','Controlli e rilievi sull’amministrazione','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/controlli-e-rilievi-sullamministrazione)','','/transparency-in-administration','published',150,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Controlli e rilievi sull’amministrazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 150 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Controlli e rilievi sull’amministrazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 150 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Controlli e rilievi sull’amministrazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 150 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Controlli e rilievi sull’amministrazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 150 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Controlli e rilievi sull’amministrazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 150 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/servizi-erogati','page','Servizi erogati','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/servizi-erogati)','','/transparency-in-administration','published',160,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Servizi erogati' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 160 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Servizi erogati' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 160 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Servizi erogati' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 160 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Servizi erogati' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 160 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Servizi erogati' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 160 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/pagamenti-dell-amministrazione','page','Pagamenti dell’amministrazione','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/pagamenti-dellamministrazione)','','/transparency-in-administration','published',170,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Pagamenti dell’amministrazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 170 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Pagamenti dell’amministrazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 170 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Pagamenti dell’amministrazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 170 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Pagamenti dell’amministrazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 170 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Pagamenti dell’amministrazione' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 170 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/opere-pubbliche','page','Opere pubbliche','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/opere-pubbliche)','','/transparency-in-administration','published',180,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Opere pubbliche' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 180 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Opere pubbliche' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 180 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Opere pubbliche' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 180 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Opere pubbliche' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 180 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Opere pubbliche' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 180 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/pianificazione-e-governo-del-territorio','page','Pianificazione e governo del territorio','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/pianificazione-e-governo-del-territorio)','','/transparency-in-administration','published',190,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Pianificazione e governo del territorio' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 190 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Pianificazione e governo del territorio' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 190 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Pianificazione e governo del territorio' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 190 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Pianificazione e governo del territorio' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 190 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Pianificazione e governo del territorio' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 190 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/informazioni-ambientali','page','Informazioni ambientali','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/informazioni-ambientali)','','/transparency-in-administration','published',200,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Informazioni ambientali' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 200 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Informazioni ambientali' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 200 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Informazioni ambientali' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 200 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Informazioni ambientali' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 200 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Informazioni ambientali' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 200 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/interventi-straordinari-e-di-emergenza','page','Interventi straordinari e di emergenza','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/interventi-straordinari-e-di-emergenza)','','/transparency-in-administration','published',210,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Interventi straordinari e di emergenza' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 210 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Interventi straordinari e di emergenza' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 210 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Interventi straordinari e di emergenza' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 210 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Interventi straordinari e di emergenza' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 210 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Interventi straordinari e di emergenza' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 210 AND c.show_in_nav = false);

INSERT INTO public.icoor_content AS c (path,kind,title,body,summary,parent_path,status,nav_order,show_in_nav) VALUES ('/transparency-in-administration/altri-contenuti','page','Altri contenuti','[Consulta i documenti sul sito originale](https://www.icoor.it/transparency-in-administration/altri-contenuti)','','/transparency-in-administration','published',220,false)
ON CONFLICT(path) DO UPDATE SET
 body = CASE WHEN c.body = '' OR c.body = '' THEN EXCLUDED.body ELSE c.body END,
 summary = CASE WHEN c.summary = '' THEN EXCLUDED.summary ELSE c.summary END,
 title = CASE WHEN c.title = 'Altri contenuti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 220 AND c.show_in_nav = false THEN EXCLUDED.title ELSE c.title END,
 parent_path = CASE WHEN c.title = 'Altri contenuti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 220 AND c.show_in_nav = false THEN EXCLUDED.parent_path ELSE c.parent_path END,
 nav_order = CASE WHEN c.title = 'Altri contenuti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 220 AND c.show_in_nav = false THEN EXCLUDED.nav_order ELSE c.nav_order END,
 show_in_nav = CASE WHEN c.title = 'Altri contenuti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 220 AND c.show_in_nav = false THEN EXCLUDED.show_in_nav ELSE c.show_in_nav END
WHERE (c.body = '' OR c.body = '') OR (c.summary = '' AND EXCLUDED.summary <> '') OR (c.title = 'Altri contenuti' AND c.parent_path IS NOT DISTINCT FROM '/transparency-in-administration' AND c.nav_order = 220 AND c.show_in_nav = false);

COMMIT;
