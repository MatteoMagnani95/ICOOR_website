-- ICOOR v5 additive migration. Run after v4 content import.
BEGIN;
ALTER TABLE public.icoor_content ADD COLUMN IF NOT EXISTS project_meta jsonb NOT NULL DEFAULT '{}'::jsonb;
ALTER TABLE public.icoor_content ADD COLUMN IF NOT EXISTS presentation jsonb NOT NULL DEFAULT '{}'::jsonb;
CREATE TEMP TABLE icoor_import (path text, title text, old_title text, summary text, body text, old_summary text, old_body text, meta jsonb) ON COMMIT DROP;
INSERT INTO icoor_import VALUES ('/zevup','ZEV-UP','ZEV-UP','ZEV-UP investigates affordable and adaptable compact battery-electric vehicles for urban passenger and goods transport. Its modular approach seeks to balance resource efficiency, accessibility and cost, supporting urban mobility patterns and reducing the environmental burden of conventional road transport.','ZEV-UP investigates affordable and adaptable compact battery-electric vehicles for urban passenger and goods transport. Its modular approach seeks to balance resource efficiency, accessibility and cost, supporting urban mobility patterns and reducing the environmental burden of conventional road transport.','Zero-emission modular battery electric vehicles designed around urban passenger needs.','Zero-emission modular battery electric vehicles designed around urban passenger needs.

[Original project information](https://www.icoor.it/zevup)','{"acronym": "ZEV-UP", "full_title": "Frugal Zero-Emission Vehicles for the Urban Passenger challenge", "grant_agreement": "101138721", "start_date": "2024-01-01", "end_date": "2027-06-30", "funding_programme": "Horizon Europe", "research_categories": ["Sustainable Mobility", "Energy & Environment"], "objectives": ["Develop modular compact electric vehicles", "Evaluate affordability and usability", "Assess potential urban mobility impacts"], "icoor_role": "ICOOR coordinated the definition of study questions and key performance indicators for project evaluation, as documented by the project.", "coordinator": "", "website_url": "https://zev-up.eu/", "cordis_url": "https://cordis.europa.eu/project/id/101138721", "source_urls": ["https://cordis.europa.eu/project/id/101138721", "https://zev-up.eu/", "https://zev-up.eu/zev-up-defines-key-metrics-to-measure-project-success/", "https://zev-up.eu/library/", "https://www.icoor.it/zevup"], "featured": true, "verification": "CORDIS grant, period and budget checked; evaluation contribution confirmed by project news.", "last_verified_at": "2026-12-17", "members": ["University of Modena and Reggio Emilia"], "budget_eur": 12580906.25, "brand_kit": "https://zev-up.eu/wp-content/uploads/2024/06/ZEV-UP-logo-and-visual-identity-guidelines.zip"}'::jsonb);
INSERT INTO icoor_import VALUES ('/keystone','KEYSTONE','KEYSTONE','Interoperable digital solutions for transport enforcement and logistics data sharing.','![KEYSTONE project artwork](https://cordis.europa.eu/docs/results/horizon/101103/101103740_PS/keystone-01.jpg)

Interoperable digital solutions for transport enforcement and logistics data sharing.

## Programme and period
HORIZON-CL5-2022-D6-02-03 · June 2023 – May 2026.

## ICOOR role
Technical and administrative coordination through UNIMORE.

[Original project information](https://www.icoor.it/keystone)','Interoperable digital solutions for transport enforcement and logistics data sharing.','![KEYSTONE project artwork](https://cordis.europa.eu/docs/results/horizon/101103/101103740_PS/keystone-01.jpg)

Interoperable digital solutions for transport enforcement and logistics data sharing.

## Programme and period
HORIZON-CL5-2022-D6-02-03 · June 2023 – May 2026.

## ICOOR role
Technical and administrative coordination through UNIMORE.

[Original project information](https://www.icoor.it/keystone)','{"acronym": "KEYSTONE", "research_categories": ["Transport & Logistics"], "source_urls": ["https://www.icoor.it/keystone", "https://cordis.europa.eu/project/id/101103740"], "verification": "CORDIS grant and dates checked; ICOOR contribution from institutional project page.", "featured": false, "icoor_role": "ICOOR’s institutional page attributes technical and administrative coordination to the ICOOR–UNIMORE team; the legal coordinator should be taken from CORDIS.", "members": ["University of Modena and Reggio Emilia"], "last_verified_at": "2026-12-17", "funding_programme": "Horizon Europe", "coordination_role": "Technical coordination (institutional account)", "full_title": "Knowledgeable comprehensive and fully integrated smart solution for resilient, sustainable and optimized transport operations", "grant_agreement": "101103740", "start_date": "2023-06-01", "end_date": "2026-05-31", "budget_eur": 3522881.25, "cordis_url": "https://cordis.europa.eu/project/id/101103740"}'::jsonb);
INSERT INTO icoor_import VALUES ('/sinfonica-2','SINFONICA','SINFONICA','Inclusive cooperative, connected and automated mobility through participatory research and decision-support tools.','![SINFONICA project artwork](https://www.polito.it/sites/default/files/styles/card_desktop/public/2024-10/Sinfonia%20project.png?itok=YwW5OFN2)

Inclusive cooperative, connected and automated mobility through participatory research and decision-support tools.

## Programme and period
HORIZON-CL5-2021-D6-01-05 · September 2022 – August 2025.

## ICOOR role
UNIMORE leads technical and administrative coordination; POLITO leads innovation coordination.

[Original project information](https://www.icoor.it/sinfonica-2)','Inclusive cooperative, connected and automated mobility through participatory research and decision-support tools.','![SINFONICA project artwork](https://www.polito.it/sites/default/files/styles/card_desktop/public/2024-10/Sinfonia%20project.png?itok=YwW5OFN2)

Inclusive cooperative, connected and automated mobility through participatory research and decision-support tools.

## Programme and period
HORIZON-CL5-2021-D6-01-05 · September 2022 – August 2025.

## ICOOR role
UNIMORE leads technical and administrative coordination; POLITO leads innovation coordination.

[Original project information](https://www.icoor.it/sinfonica-2)','{"acronym": "SINFONICA", "research_categories": ["CCAM"], "source_urls": ["https://www.icoor.it/sinfonica-2", "https://cordis.europa.eu/project/id/101064988"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "icoor_role": "ICOOR’s institutional account identifies UNIMORE for technical and administrative coordination and the Politecnico di Torino team for innovation coordination.", "members": ["University of Modena and Reggio Emilia", "Polytechnic of Turin"], "last_verified_at": "2026-12-17", "funding_programme": "Horizon Europe", "coordination_role": "Technical coordination (institutional account)", "grant_agreement": "101064988", "full_title": "Social innovation to foster inclusive cooperative, connected and automated mobility", "cordis_url": "https://cordis.europa.eu/project/id/101064988", "coordinator": "University of Modena and Reggio Emilia"}'::jsonb);
INSERT INTO icoor_import VALUES ('/olga-4','OLGA','OLGA','Sustainable airport operations, energy efficiency, air quality and low-carbon mobility.','![OLGA project artwork](https://static.wixstatic.com/media/804665_05302fcc7cc14d6fb21ec723b22108cd~mv2.png/v1/fit/w_2500%2Ch_1330%2Cal_c/804665_05302fcc7cc14d6fb21ec723b22108cd~mv2.png)

Sustainable airport operations, energy efficiency, air quality and low-carbon mobility.

## Programme and period
LC-GD-5-1-2020 · October 2021 – September 2026.

## ICOOR role
Support for landside multimodal access activities at Milan Malpensa.

[Original project information](https://www.icoor.it/olga-4)','Sustainable airport operations, energy efficiency, air quality and low-carbon mobility.','![OLGA project artwork](https://static.wixstatic.com/media/804665_05302fcc7cc14d6fb21ec723b22108cd~mv2.png/v1/fit/w_2500%2Ch_1330%2Cal_c/804665_05302fcc7cc14d6fb21ec723b22108cd~mv2.png)

Sustainable airport operations, energy efficiency, air quality and low-carbon mobility.

## Programme and period
LC-GD-5-1-2020 · October 2021 – September 2026.

## ICOOR role
Support for landside multimodal access activities at Milan Malpensa.

[Original project information](https://www.icoor.it/olga-4)','{"acronym": "OLGA", "research_categories": ["Energy & Environment"], "source_urls": ["https://www.icoor.it/olga-4", "https://cordis.europa.eu/project/id/101036871"], "verification": "CORDIS grant and dates checked; ICOOR contribution from institutional project page.", "featured": false, "icoor_role": "ICOOR supported landside transport and multimodal access activities in WP2 at Milan Malpensa Airport.", "members": [], "last_verified_at": "2026-12-17", "funding_programme": "Horizon 2020", "full_title": "Holistic & Green Airports", "grant_agreement": "101036871", "start_date": "2021-10-01", "end_date": "2026-09-30", "budget_eur": 34006426.75, "cordis_url": "https://cordis.europa.eu/project/id/101036871", "coordinator": "Aéroports de Paris SA"}'::jsonb);
INSERT INTO icoor_import VALUES ('/mobidatalab','MobiDataLab','MobiDataLab','Mobility data sharing and open cloud-based tools for transport stakeholders.','Mobility data sharing and open cloud-based tools for transport stakeholders.

[Original project information](https://www.icoor.it/mobidatalab)','Mobility data sharing and open cloud-based tools for transport stakeholders.','Mobility data sharing and open cloud-based tools for transport stakeholders.

[Original project information](https://www.icoor.it/mobidatalab)','{"acronym": "MobiDataLab", "research_categories": ["Cloud & Digital Technologies"], "source_urls": ["https://www.icoor.it/mobidatalab", "https://cordis.europa.eu/project/id/101006879"], "verification": "CORDIS grant and dates checked; ICOOR contribution from institutional project page.", "featured": false, "logo_source": "https://www.icoor.it/wp-content/uploads/2021/02/cropped-cropped-mobidatalab-1.png", "icoor_role": "ICOOR coordinated WP3 on data-sharing services and business models and contributed to gap analysis, impact assessment and measurement of data-exchange culture.", "members": [], "last_verified_at": "2026-12-17", "funding_programme": "Horizon 2020", "full_title": "Labs for prototyping future mobility data sharing cloud solutions", "grant_agreement": "101006879", "start_date": "2021-02-01", "end_date": "2024-01-31", "budget_eur": 2995555, "cordis_url": "https://cordis.europa.eu/project/id/101006879"}'::jsonb);
INSERT INTO icoor_import VALUES ('/5g-meta-2','5GMETA','5G META','5GMETA developed an open telematics platform for sharing vehicle-generated data while addressing privacy, ownership, security and interoperability. Demonstrations explored connected mobility applications and data-driven business models for established companies and new market entrants.','5GMETA developed an open telematics platform for sharing vehicle-generated data while addressing privacy, ownership, security and interoperability. Demonstrations explored connected mobility applications and data-driven business models for established companies and new market entrants.

[Institutional archive](https://www.icoor.it/5g-meta-2)','Research project in the ICOOR portfolio.','Research project in the ICOOR portfolio.

[Original project information](https://www.icoor.it/5g-meta-2)','{"acronym": "5GMETA", "research_categories": ["Cloud & Digital Technologies"], "source_urls": ["https://www.icoor.it/5g-meta-2", "https://cordis.europa.eu/project/id/957360", "https://5gmeta-project.eu/consortium/"], "verification": "CORDIS closed date supersedes the older ICOOR schedule; contribution checked against institutional page.", "featured": false, "full_title": "Monetizing car & mobility data for new entrants, technologies and actors", "funding_programme": "Horizon 2020", "grant_agreement": "957360", "start_date": "2020-09-01", "end_date": "2024-02-29", "website_url": "https://5gmeta-project.eu/", "cordis_url": "https://cordis.europa.eu/project/id/957360", "logo_source": "https://5gmeta-project.eu/wp-content/uploads/2020/10/5GMETA-FOOTER-LOGO.svg", "icoor_role": "ICOOR led WP5 and the safety and driving-awareness use case; its activities included in-vehicle device integration and validation at the MASA test field.", "members": ["University of Modena and Reggio Emilia"], "objectives": ["Enable secure sharing of vehicle data", "Demonstrate connected mobility services", "Explore data-driven business models"], "last_verified_at": "2026-12-17"}'::jsonb);
INSERT INTO icoor_import VALUES ('/5g-loginnov','5G-LOGINNOV','5G-LOGINNOV','5G-enabled innovation in logistics and transport.','![5G-LOGINNOV project artwork](https://knowledgeplatform.etp-logistics.eu/pluginfile.php/9541/course/overviewfiles/Logo%20KP.png)

5G-enabled innovation in logistics and transport.

[Original project information](https://www.icoor.it/5g-loginnov)','5G-enabled innovation in logistics and transport.','![5G-LOGINNOV project artwork](https://knowledgeplatform.etp-logistics.eu/pluginfile.php/9541/course/overviewfiles/Logo%20KP.png)

5G-enabled innovation in logistics and transport.

[Original project information](https://www.icoor.it/5g-loginnov)','{"acronym": "5G-LOGINNOV", "research_categories": ["Transport & Logistics"], "source_urls": ["https://www.icoor.it/5g-loginnov", "https://cordis.europa.eu/project/id/957400"], "verification": "CORDIS grant and dates checked; ICOOR contribution from institutional project page.", "featured": false, "icoor_role": "ICOOR describes exploitation of the knowledge gained for future research and innovation in intelligent transport, logistics and smart cities.", "members": [], "last_verified_at": "2026-12-17", "funding_programme": "Horizon 2020", "full_title": "5G creating opportunities for logistics supply chain innovation", "grant_agreement": "957400", "start_date": "2020-09-01", "end_date": "2023-11-30", "budget_eur": 7926475, "cordis_url": "https://cordis.europa.eu/project/id/957400", "coordinator": "ERTICO – ITS Europe"}'::jsonb);
INSERT INTO icoor_import VALUES ('/echarge4drivers-2','eCharge4Drivers','eCharge4Drivers','Research on improving electric vehicle charging experiences.','Research on improving electric vehicle charging experiences.

[Original project information](https://www.icoor.it/echarge4drivers-2)','Research on improving electric vehicle charging experiences.','Research on improving electric vehicle charging experiences.

[Original project information](https://www.icoor.it/echarge4drivers-2)','{"acronym": "eCharge4Drivers", "research_categories": ["Sustainable Mobility"], "source_urls": ["https://www.icoor.it/echarge4drivers-2", "https://cordis.europa.eu/project/id/875131"], "verification": "CORDIS grant and dates checked; ICOOR contribution from institutional project page.", "featured": false, "icoor_role": "ICOOR led enhanced route planning (T4.3) and impact assessment methodology (T6.1), and supported demonstrations in northern Italy.", "members": ["University of Modena and Reggio Emilia", "Polytechnic of Milan"], "last_verified_at": "2026-12-17", "funding_programme": "Horizon 2020", "full_title": "Electric vehicle charging infrastructure for improved user experience", "grant_agreement": "875131", "start_date": "2020-06-01", "end_date": "2024-11-30", "budget_eur": 18162767.01, "cordis_url": "https://cordis.europa.eu/project/id/875131", "coordinator": "CERTH"}'::jsonb);
INSERT INTO icoor_import VALUES ('/fenix','FENIX','FENIX','Federated information exchange for European logistics corridors. ICOOR coordinates activities at Genoa and Milan and contributes to cost-effectiveness evaluation.','Federated information exchange for European logistics corridors. ICOOR coordinates activities at Genoa and Milan and contributes to cost-effectiveness evaluation.

## Period
April 2019 – April 2022 (CEF).

[Original project information](https://www.icoor.it/fenix)','Federated information exchange for European logistics corridors. ICOOR coordinates activities at Genoa and Milan and contributes to cost-effectiveness evaluation.','Federated information exchange for European logistics corridors. ICOOR coordinates activities at Genoa and Milan and contributes to cost-effectiveness evaluation.

## Period
April 2019 – April 2022 (CEF).

[Original project information](https://www.icoor.it/fenix)','{"acronym": "FENIX", "research_categories": ["Transport & Logistics"], "source_urls": ["https://www.icoor.it/fenix"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "April 2019 – April 2022", "project_year": 2019, "project_status": "Completed", "icoor_role": "ICOOR managed the Rhine-Alpine pilot activities at Genoa and Milan and contributed to cost-effectiveness evaluation.", "members": ["University of Modena and Reggio Emilia"], "last_verified_at": "2026-12-17", "funding_programme": "Connecting Europe Facility"}'::jsonb);
INSERT INTO icoor_import VALUES ('/plan4res-2','plan4res','plan4res','Optimization models for European integrated energy systems and planning tools. ICOOR contributes to structured modeling and decomposition methods.','Optimization models for European integrated energy systems and planning tools. ICOOR contributes to structured modeling and decomposition methods.

## Period
November 2017 – October 2020.

[Original project information](https://www.icoor.it/plan4res-2)','Optimization models for European integrated energy systems and planning tools. ICOOR contributes to structured modeling and decomposition methods.','Optimization models for European integrated energy systems and planning tools. ICOOR contributes to structured modeling and decomposition methods.

## Period
November 2017 – October 2020.

[Original project information](https://www.icoor.it/plan4res-2)','{"acronym": "plan4res", "research_categories": ["Energy & Environment"], "source_urls": ["https://www.icoor.it/plan4res-2"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "November 2017 – October 2020", "project_year": 2017, "project_status": "Completed", "icoor_role": "ICOOR contributed to improvements in NDOSolver/FiOracle and SMS++ for structured modelling and decomposition algorithms.", "members": ["University of Modena and Reggio Emilia", "University of Pisa"], "last_verified_at": "2026-12-17", "funding_programme": "Horizon 2020"}'::jsonb);
INSERT INTO icoor_import VALUES ('/elviten','ELVITEN','ELVITEN','Demonstrations of light electric bicycles, scooters and other vehicles in European cities, with charging integration and shared-mobility schemes.','Demonstrations of light electric bicycles, scooters and other vehicles in European cities, with charging integration and shared-mobility schemes.

## Period
October 2017 – October 2020.

[Original project information](https://www.icoor.it/elviten)','Demonstrations of light electric bicycles, scooters and other vehicles in European cities, with charging integration and shared-mobility schemes.','Demonstrations of light electric bicycles, scooters and other vehicles in European cities, with charging integration and shared-mobility schemes.

## Period
October 2017 – October 2020.

[Original project information](https://www.icoor.it/elviten)','{"acronym": "ELVITEN", "research_categories": ["Sustainable Mobility"], "source_urls": ["https://www.icoor.it/elviten"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "October 2017 – October 2020", "project_year": 2017, "project_status": "Completed", "icoor_role": "ICOOR led baseline analysis in WP2, studied mobility demand in Bari, supported the demonstration and performed cost-benefit and scale-up modelling.", "members": ["University of Modena and Reggio Emilia"], "last_verified_at": "2026-12-17", "funding_programme": "Horizon 2020"}'::jsonb);
INSERT INTO icoor_import VALUES ('/aeolix','AEOLIX','AEOLIX','A collaborative cloud architecture for sharing logistics information across transport modes and supply-chain actors.','A collaborative cloud architecture for sharing logistics information across transport modes and supply-chain actors.

## Period
September 2016 – August 2019.

[Original project information](https://www.icoor.it/aeolix)','A collaborative cloud architecture for sharing logistics information across transport modes and supply-chain actors.','A collaborative cloud architecture for sharing logistics information across transport modes and supply-chain actors.

## Period
September 2016 – August 2019.

[Original project information](https://www.icoor.it/aeolix)','{"acronym": "AEOLIX", "research_categories": ["Transport & Logistics"], "source_urls": ["https://www.icoor.it/aeolix"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "September 2016 – August 2019", "project_year": 2016, "project_status": "Completed", "icoor_role": "ICOOR led the Trieste Living Lab, cost-benefit analysis and hierarchical clustering, and contributed to business model development.", "members": ["University of Modena and Reggio Emilia", "University of Trieste"], "last_verified_at": "2026-12-17", "funding_programme": "Horizon 2020"}'::jsonb);
INSERT INTO icoor_import VALUES ('/nemo','NeMo','NeMo','Interoperable electric mobility services and cross-border charging roaming, demonstrated on a journey through nine countries.','Interoperable electric mobility services and cross-border charging roaming, demonstrated on a journey through nine countries.

## Period
October 2016 – September 2019.

[Original project information](https://www.icoor.it/nemo)','Interoperable electric mobility services and cross-border charging roaming, demonstrated on a journey through nine countries.','Interoperable electric mobility services and cross-border charging roaming, demonstrated on a journey through nine countries.

## Period
October 2016 – September 2019.

[Original project information](https://www.icoor.it/nemo)','{"acronym": "NeMo", "research_categories": ["Sustainable Mobility"], "source_urls": ["https://www.icoor.it/nemo"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "October 2016 – September 2019", "project_year": 2016, "project_status": "Completed", "icoor_role": "ICOOR monitored charging technologies, contributed to common information models and data translators, and supported the journey planner and stakeholder forum.", "members": ["University of Modena and Reggio Emilia", "University of Trieste"], "last_verified_at": "2026-12-17", "funding_programme": "Horizon 2020"}'::jsonb);
INSERT INTO icoor_import VALUES ('/optitruck','optiTruck','optiTruck','Energy-efficient heavy goods vehicles through intelligent powertrain control and transport-system optimization.','Energy-efficient heavy goods vehicles through intelligent powertrain control and transport-system optimization.

## Period
September 2016 – August 2019.

[Original project information](https://www.icoor.it/optitruck)','Energy-efficient heavy goods vehicles through intelligent powertrain control and transport-system optimization.','Energy-efficient heavy goods vehicles through intelligent powertrain control and transport-system optimization.

## Period
September 2016 – August 2019.

[Original project information](https://www.icoor.it/optitruck)','{"acronym": "optiTruck", "research_categories": ["Transport & Logistics"], "source_urls": ["https://www.icoor.it/optitruck"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "September 2016 – August 2019", "project_year": 2016, "project_status": "Completed", "icoor_role": "ICOOR integrated transport assignment, routing and environmental constraints, contributed vehicle and traffic models, and supported evaluation.", "members": ["University of Modena and Reggio Emilia", "University of Trieste"], "last_verified_at": "2026-12-17", "funding_programme": "Horizon 2020"}'::jsonb);
INSERT INTO icoor_import VALUES ('/success','SUCCESS','SUCCESS','Efficient and sustainable urban construction freight through supply-chain optimization and consolidation centres.','Efficient and sustainable urban construction freight through supply-chain optimization and consolidation centres.

## Period
May 2015 – April 2018.

[Original project information](https://www.icoor.it/success)','Efficient and sustainable urban construction freight through supply-chain optimization and consolidation centres.','Efficient and sustainable urban construction freight through supply-chain optimization and consolidation centres.

## Period
May 2015 – April 2018.

[Original project information](https://www.icoor.it/success)','{"acronym": "SUCCESS", "research_categories": ["Transport & Logistics"], "source_urls": ["https://www.icoor.it/success"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "May 2015 – April 2018", "project_year": 2015, "project_status": "Completed", "icoor_role": "ICOOR developed, tested and evaluated mathematical optimisation tools for construction logistics, contributing to WP2–WP5.", "members": ["University of Modena and Reggio Emilia"], "last_verified_at": "2026-12-17", "funding_programme": "Horizon 2020"}'::jsonb);
INSERT INTO icoor_import VALUES ('/co-gistics','CO-GISTICS','CO-GISTICS','Deployment of cooperative intelligent transport services for freight and logistics at European hubs.','Deployment of cooperative intelligent transport services for freight and logistics at European hubs.

[Original project information](https://www.icoor.it/co-gistics)','Deployment of cooperative intelligent transport services for freight and logistics at European hubs.','Deployment of cooperative intelligent transport services for freight and logistics at European hubs.

[Original project information](https://www.icoor.it/co-gistics)','{"acronym": "CO-GISTICS", "research_categories": ["Transport & Logistics"], "source_urls": ["https://www.icoor.it/co-gistics"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "logo_source": "https://www.icoor.it/wp-content/uploads/2015/05/Co-Gistics-logo_strapline-e13909343848091.jpg", "icoor_role": "ICOOR managed the Fernetti pilot and implemented the decision-support algorithms and system interfaces for the pilot use cases.", "members": ["University of Modena and Reggio Emilia", "University of Trieste", "Polytechnic of Bari"], "last_verified_at": "2026-12-17"}'::jsonb);
INSERT INTO icoor_import VALUES ('/m2ce','m²c=+e','m2c=+e','Interdisciplinary mathematical optimization for engineering, regulatory and financial decision-making. ICOOR managed the network as grant holder under COST Action TD1207.','Interdisciplinary mathematical optimization for engineering, regulatory and financial decision-making. ICOOR managed the network as grant holder under COST Action TD1207.

[Original project information](https://www.icoor.it/m2ce)','Interdisciplinary mathematical optimization for engineering, regulatory and financial decision-making. ICOOR managed the network as grant holder under COST Action TD1207.','Interdisciplinary mathematical optimization for engineering, regulatory and financial decision-making. ICOOR managed the network as grant holder under COST Action TD1207.

[Original project information](https://www.icoor.it/m2ce)','{"acronym": "m²c=+e", "research_categories": ["Mathematical Optimization"], "source_urls": ["https://www.icoor.it/m2ce"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "logo_source": "https://www.icoor.it/wp-content/uploads/2015/05/cropped-cropped-energy-opt.jpg", "funding_programme": "COST", "icoor_role": "ICOOR was the grant holder and managed partner activities for the COST Action.", "members": ["University of Modena and Reggio Emilia", "University of Bologna"], "last_verified_at": "2026-12-17", "coordination_role": "Grant holder"}'::jsonb);
INSERT INTO icoor_import VALUES ('/citylog','CITYLOG','citylog','Urban freight routing, adaptable delivery vehicles and innovative loading units for efficient distribution.','Urban freight routing, adaptable delivery vehicles and innovative loading units for efficient distribution.

## Period
January 2010 – December 2012.

[Original project information](https://www.icoor.it/citylog)','Urban freight routing, adaptable delivery vehicles and innovative loading units for efficient distribution.','Urban freight routing, adaptable delivery vehicles and innovative loading units for efficient distribution.

## Period
January 2010 – December 2012.

[Original project information](https://www.icoor.it/citylog)','{"acronym": "CITYLOG", "research_categories": ["Transport & Logistics"], "source_urls": ["https://www.icoor.it/citylog"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "January 2010 – December 2012", "project_year": 2010, "project_status": "Completed", "icoor_role": "ICOOR led the design of the interoperable loading unit for urban freight, addressing mechanical specifications, energy management and ergonomics.", "members": [], "last_verified_at": "2026-12-17", "funding_programme": "FP7"}'::jsonb);
INSERT INTO icoor_import VALUES ('/smartcem','smartCEM','sm@artCEM','Advanced ICT mobility services intended to improve the attractiveness and efficiency of electric vehicles in four European regions.','Advanced ICT mobility services intended to improve the attractiveness and efficiency of electric vehicles in four European regions.

## Period
January 2012 – December 2014.

[Original project information](https://www.icoor.it/smartcem)','Advanced ICT mobility services intended to improve the attractiveness and efficiency of electric vehicles in four European regions.','Advanced ICT mobility services intended to improve the attractiveness and efficiency of electric vehicles in four European regions.

## Period
January 2012 – December 2014.

[Original project information](https://www.icoor.it/smartcem)','{"acronym": "smartCEM", "research_categories": ["Sustainable Mobility"], "source_urls": ["https://www.icoor.it/smartcem"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "January 2012 – December 2014", "project_year": 2012, "project_status": "Completed", "icoor_role": "ICOOR contributed to platform interfaces, pilot data collection, emissions measurement and user acceptance questionnaires.", "members": [], "last_verified_at": "2026-12-17", "funding_programme": "CIP"}'::jsonb);
INSERT INTO icoor_import VALUES ('/heero2','HeERO2','Heero','Expansion of the interoperable European eCall emergency-call service and its supporting infrastructure.','Expansion of the interoperable European eCall emergency-call service and its supporting infrastructure.

## Period
January 2013 – December 2014.

[Original project information](https://www.icoor.it/heero2)','Expansion of the interoperable European eCall emergency-call service and its supporting infrastructure.','Expansion of the interoperable European eCall emergency-call service and its supporting infrastructure.

## Period
January 2013 – December 2014.

[Original project information](https://www.icoor.it/heero2)','{"acronym": "HeERO2", "research_categories": ["Road Safety"], "source_urls": ["https://www.icoor.it/heero2"], "verification": "ICOOR institutional project description checked; unrelated FENIX subtitle not imported.", "featured": false, "period_label": "January 2013 – December 2014", "project_year": 2013, "project_status": "Completed", "logo_source": "https://www.icoor.it/wp-content/uploads/2015/05/cropped-cropped-cropped-HeERO.png", "icoor_role": "ICOOR coordinated WP6 on deployment enablers.", "last_verified_at": "2026-12-17"}'::jsonb);
INSERT INTO icoor_import VALUES ('/saferider','SAFERIDER','SAFERIDER','Integration of driver assistance and information systems in motorcycles to support rider safety and comfort.','Integration of driver assistance and information systems in motorcycles to support rider safety and comfort.

## Period
January 2008 – December 2010.

[Original project information](https://www.icoor.it/saferider)','Integration of driver assistance and information systems in motorcycles to support rider safety and comfort.','Integration of driver assistance and information systems in motorcycles to support rider safety and comfort.

## Period
January 2008 – December 2010.

[Original project information](https://www.icoor.it/saferider)','{"acronym": "SAFERIDER", "research_categories": ["Road Safety"], "source_urls": ["https://www.icoor.it/saferider"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "January 2008 – December 2010", "project_year": 2008, "project_status": "Completed", "logo_source": "https://www.icoor.it/wp-content/uploads/2015/05/SAFERIDER.jpg", "icoor_role": "ICOOR led system architecture and context-sensitive human-machine interface development.", "members": ["University of Modena and Reggio Emilia"], "last_verified_at": "2026-12-17", "funding_programme": "FP7"}'::jsonb);
INSERT INTO icoor_import VALUES ('/id4ev','ID4EV','ID4EV','ID4EV investigated efficient braking and chassis systems for fully electric vehicles, addressing active safety, passenger comfort and energy consumption. The research sought to adapt vehicle dynamics and control technologies to the specific requirements of electric powertrains.','ID4EV investigated efficient braking and chassis systems for fully electric vehicles, addressing active safety, passenger comfort and energy consumption. The research sought to adapt vehicle dynamics and control technologies to the specific requirements of electric powertrains.

[Institutional archive](https://www.icoor.it/id4ev)','','[Original project information](https://www.icoor.it/id4ev)','{"acronym": "ID4EV", "research_categories": ["Sustainable Mobility"], "source_urls": ["https://www.icoor.it/id4ev", "https://cordis.europa.eu/project/id/260070"], "verification": "CORDIS dates and scientific scope verified; ICOOR contribution pending.", "featured": false, "logo_source": "https://www.icoor.it/wp-content/uploads/2015/05/logo-id4ev.jpg", "full_title": "Intelligent Dynamics for fully electric vehicles", "funding_programme": "FP7", "grant_agreement": "260070", "start_date": "2010-06-01", "end_date": "2012-10-31", "cordis_url": "https://cordis.europa.eu/project/id/260070", "last_verified_at": "2026-12-17"}'::jsonb);
INSERT INTO icoor_import VALUES ('/acdc','ACDC','ACDC','ACDC investigated responsive automotive manufacturing concepts designed to support a five-day, customer-specific car production process. Its research addressed the ability of manufacturing operations to adapt rapidly to individual customer specifications.','ACDC investigated responsive automotive manufacturing concepts designed to support a five-day, customer-specific car production process. Its research addressed the ability of manufacturing operations to adapt rapidly to individual customer specifications.

[Institutional archive](https://www.icoor.it/acdc)','','[Original project information](https://www.icoor.it/acdc)','{"acronym": "ACDC", "research_categories": ["Industry 5.0"], "source_urls": ["https://www.icoor.it/acdc"], "verification": "Scientific scope verified from indexed ICOOR project page; dates and tasks pending.", "featured": false, "logo_source": "https://www.icoor.it/wp-content/uploads/2015/05/cropped-ACDC.png", "last_verified_at": "2026-12-17"}'::jsonb);
INSERT INTO icoor_import VALUES ('/deserve','DESERVE','DESERVE','Tools for designing, integrating and validating advanced driver assistance software and hardware.','Tools for designing, integrating and validating advanced driver assistance software and hardware.

## Period
September 2012 – January 2015.

[Original project information](https://www.icoor.it/deserve)','Tools for designing, integrating and validating advanced driver assistance software and hardware.','Tools for designing, integrating and validating advanced driver assistance software and hardware.

## Period
September 2012 – January 2015.

[Original project information](https://www.icoor.it/deserve)','{"acronym": "DESERVE", "research_categories": ["Road Safety"], "source_urls": ["https://www.icoor.it/deserve"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "September 2012 – January 2015", "project_year": 2012, "project_status": "Completed", "logo_source": "https://www.icoor.it/wp-content/uploads/2015/05/deserve.jpg", "icoor_role": "ICOOR contributed requirements, driver modelling, interface design, lab and road validation, and led dissemination and exploitation.", "members": ["University of Modena and Reggio Emilia"], "last_verified_at": "2026-12-17", "funding_programme": "ARTEMIS"}'::jsonb);
INSERT INTO icoor_import VALUES ('/mmove','MMOVE','Mmove','Exchange of sustainable mobility policies and practical tools for medium-sized cities across Europe.','Exchange of sustainable mobility policies and practical tools for medium-sized cities across Europe.

## Period
October 2008 – December 2011.

[Original project information](https://www.icoor.it/mmove)','Exchange of sustainable mobility policies and practical tools for medium-sized cities across Europe.','Exchange of sustainable mobility policies and practical tools for medium-sized cities across Europe.

## Period
October 2008 – December 2011.

[Original project information](https://www.icoor.it/mmove)','{"acronym": "MMOVE", "research_categories": ["Sustainable Mobility"], "source_urls": ["https://www.icoor.it/mmove"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "October 2008 – December 2011", "project_year": 2008, "project_status": "Completed", "logo_source": "https://www.icoor.it/wp-content/uploads/2015/05/cropped-cropped-mmove2_404x236_acf_cropped.png", "icoor_role": "The institutional page identifies ICOOR as subcontractor for the transferability component of sustainable mobility good practices.", "members": ["University of Modena and Reggio Emilia"], "last_verified_at": "2026-12-17", "coordination_role": "Subcontractor"}'::jsonb);
INSERT INTO icoor_import VALUES ('/eurofot','euroFOT','EuroFOT','European field evaluation of intelligent vehicle systems and their safety, environmental and driving-efficiency impacts.','European field evaluation of intelligent vehicle systems and their safety, environmental and driving-efficiency impacts.

## Period
May 2008 – August 2011.

[Original project information](https://www.icoor.it/eurofot)','European field evaluation of intelligent vehicle systems and their safety, environmental and driving-efficiency impacts.','European field evaluation of intelligent vehicle systems and their safety, environmental and driving-efficiency impacts.

## Period
May 2008 – August 2011.

[Original project information](https://www.icoor.it/eurofot)','{"acronym": "euroFOT", "research_categories": ["Road Safety"], "source_urls": ["https://www.icoor.it/eurofot"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "May 2008 – August 2011", "project_year": 2008, "project_status": "Completed", "logo_source": "https://www.icoor.it/wp-content/uploads/2015/05/cropped-cropped-eurofot18_404x236_acf_cropped.jpg", "icoor_role": "ICOOR designed and managed questionnaires and carried out statistical analysis.", "members": ["Polytechnic of Turin", "University of Trieste"], "last_verified_at": "2026-12-17", "funding_programme": "FP7"}'::jsonb);
INSERT INTO icoor_import VALUES ('/asset','ASSET','ASSET','Integrated road, vehicle and driver information technologies for safer, more sustainable road transport.','Integrated road, vehicle and driver information technologies for safer, more sustainable road transport.

## Period
July 2008 – August 2011.

[Original project information](https://www.icoor.it/asset)','Integrated road, vehicle and driver information technologies for safer, more sustainable road transport.','Integrated road, vehicle and driver information technologies for safer, more sustainable road transport.

## Period
July 2008 – August 2011.

[Original project information](https://www.icoor.it/asset)','{"acronym": "ASSET", "research_categories": ["Road Safety"], "source_urls": ["https://www.icoor.it/asset"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "July 2008 – August 2011", "project_year": 2008, "project_status": "Completed", "icoor_role": "ICOOR led WP3 on approaches to improve driver behaviour compliance.", "members": [], "last_verified_at": "2026-12-17", "funding_programme": "FP7"}'::jsonb);
INSERT INTO icoor_import VALUES ('/arrival','ARRIVAL','ARRIVAL','Algorithmic foundations for robust planning and scheduling of large-scale railway networks.','Algorithmic foundations for robust planning and scheduling of large-scale railway networks.

## Period
February 2006 – July 2009.

[Original project information](https://www.icoor.it/arrival)','Algorithmic foundations for robust planning and scheduling of large-scale railway networks.','Algorithmic foundations for robust planning and scheduling of large-scale railway networks.

## Period
February 2006 – July 2009.

[Original project information](https://www.icoor.it/arrival)','{"acronym": "ARRIVAL", "research_categories": ["Mathematical Optimization"], "source_urls": ["https://www.icoor.it/arrival"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "February 2006 – July 2009", "project_year": 2006, "project_status": "Completed", "icoor_role": "ICOOR developed robust and online timetable models and heuristics for rolling stock and train routing, and validated the models experimentally.", "members": ["University of Bologna"], "last_verified_at": "2026-12-17"}'::jsonb);
INSERT INTO icoor_import VALUES ('/isi-padas','ISI-PADAS','Isi-PADAS','Risk-based design of partially autonomous driver assistance through integrated driver, vehicle and environment simulation.','Risk-based design of partially autonomous driver assistance through integrated driver, vehicle and environment simulation.

## Period
July 2008 – June 2011.

[Original project information](https://www.icoor.it/isi-padas)','Risk-based design of partially autonomous driver assistance through integrated driver, vehicle and environment simulation.','Risk-based design of partially autonomous driver assistance through integrated driver, vehicle and environment simulation.

## Period
July 2008 – June 2011.

[Original project information](https://www.icoor.it/isi-padas)','{"acronym": "ISI-PADAS", "research_categories": ["Road Safety"], "source_urls": ["https://www.icoor.it/isi-padas"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "July 2008 – June 2011", "project_year": 2008, "project_status": "Completed", "logo_source": "https://www.icoor.it/wp-content/uploads/2015/05/ISi-PADAS_.png", "icoor_role": "ICOOR planned driver-behaviour experiments, supported prototype design analysis and testing, and contributed dissemination.", "members": ["University of Modena and Reggio Emilia"], "last_verified_at": "2026-12-17", "funding_programme": "FP7"}'::jsonb);
INSERT INTO icoor_import VALUES ('/device','DEVICE','Device','Design education that combines ergonomics, usability and user experience for children and older people.','Design education that combines ergonomics, usability and user experience for children and older people.

## Period
July 2012 – March 2015.

[Original project information](https://www.icoor.it/device)','Design education that combines ergonomics, usability and user experience for children and older people.','Design education that combines ergonomics, usability and user experience for children and older people.

## Period
July 2012 – March 2015.

[Original project information](https://www.icoor.it/device)','{"acronym": "DEVICE", "research_categories": ["Industry 5.0"], "source_urls": ["https://www.icoor.it/device"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "July 2012 – March 2015", "project_year": 2012, "project_status": "Completed", "logo_source": "https://www.icoor.it/wp-content/uploads/2015/05/logo-device.jpg", "icoor_role": "ICOOR managed the project, monitored educational pilots and organised an Italian pilot programme.", "members": [], "last_verified_at": "2026-12-17", "coordination_role": "Project management"}'::jsonb);
INSERT INTO icoor_import VALUES ('/ameplm','amePLM','amePLM','Manufacturing design and product lifecycle management; ICOOR contributed to simulation, pilot validation and dissemination.','Manufacturing design and product lifecycle management; ICOOR contributed to simulation, pilot validation and dissemination.

## Period
October 2011 – September 2014.

[Original project information](https://www.icoor.it/ameplm)','Manufacturing design and product lifecycle management; ICOOR contributed to simulation, pilot validation and dissemination.','Manufacturing design and product lifecycle management; ICOOR contributed to simulation, pilot validation and dissemination.

## Period
October 2011 – September 2014.

[Original project information](https://www.icoor.it/ameplm)','{"acronym": "amePLM", "research_categories": ["Industry 5.0"], "source_urls": ["https://www.icoor.it/ameplm"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "October 2011 – September 2014", "project_year": 2011, "project_status": "Completed", "logo_source": "https://www.icoor.it/wp-content/uploads/2015/05/amePLMlogo.png", "icoor_role": "ICOOR led simulation and pilot validation tasks and project dissemination.", "members": ["Polytechnic of Turin", "University of Trieste"], "last_verified_at": "2026-12-17", "funding_programme": "FP7"}'::jsonb);
INSERT INTO icoor_import VALUES ('/iuwmm','IUWMM','IUWMM','The Integrated Urban Waste-Management Model project studied waste management practices in metropolitan areas, encouraging exchange of regional experience and the development of indicators and good-practice models for efficient municipal waste management.','The Integrated Urban Waste-Management Model project studied waste management practices in metropolitan areas, encouraging exchange of regional experience and the development of indicators and good-practice models for efficient municipal waste management.

[Institutional archive](https://www.icoor.it/iuwmm)','','[Original project information](https://www.icoor.it/iuwmm)','{"acronym": "IUWMM", "research_categories": ["Energy & Environment"], "source_urls": ["https://www.icoor.it/iuwmm", "https://www.regione.vda.it/internaz/politica/interreg3/Coop/IUWMM_i.asp", "https://www.bip.krakow.pl/?metka=1&sub_dok_id=21117"], "verification": "Regional and municipal institutional sources checked; exact project dates and ICOOR role pending.", "featured": false, "full_title": "Integrated Urban Waste-Management Model", "funding_programme": "INTERREG III C", "last_verified_at": "2026-12-17"}'::jsonb);
INSERT INTO icoor_import VALUES ('/ontime','ON-TIME','ON-TIME','Railway traffic management and optimization to increase network capacity and reduce delays.','Railway traffic management and optimization to increase network capacity and reduce delays.

## Period
November 2011 – November 2014.

[Original project information](https://www.icoor.it/ontime)','Railway traffic management and optimization to increase network capacity and reduce delays.','Railway traffic management and optimization to increase network capacity and reduce delays.

## Period
November 2011 – November 2014.

[Original project information](https://www.icoor.it/ontime)','{"acronym": "ON-TIME", "research_categories": ["Mathematical Optimization"], "source_urls": ["https://www.icoor.it/ontime"], "verification": "ICOOR institutional project page consulted; exact funding and dates are not independently confirmed unless a CORDIS reference is recorded.", "featured": false, "period_label": "November 2011 – November 2014", "project_year": 2011, "project_status": "Completed", "icoor_role": "ICOOR developed robust timetabling, real-time conflict resolution and asset recovery algorithms.", "members": ["University of Bologna"], "last_verified_at": "2026-12-17"}'::jsonb);
INSERT INTO icoor_import VALUES ('/sail','SAIL','SAIL','Decision-support software for integrated logistics at ports and inland terminals.','Decision-support software for integrated logistics at ports and inland terminals.

## Period
November 2010 – November 2014.

[Original project information](https://www.icoor.it/sail)','Decision-support software for integrated logistics at ports and inland terminals.','Decision-support software for integrated logistics at ports and inland terminals.

## Period
November 2010 – November 2014.

[Original project information](https://www.icoor.it/sail)','{"acronym": "SAIL", "research_categories": ["Transport & Logistics"], "source_urls": ["https://www.icoor.it/sail"], "verification": "ICOOR /sail institutional page rechecked.", "featured": false, "period_label": "November 2010 – November 2014", "project_year": 2010, "project_status": "Completed", "icoor_role": "ICOOR contributed to case-study analysis, logistics simulation and a decision-support system for freight flows between maritime ports and dry ports.", "members": ["Polytechnic of Bari", "University of Trieste"], "funding_programme": "FP7", "last_verified_at": "2026-12-17"}'::jsonb);
INSERT INTO icoor_import VALUES ('/nous','NOUS','NOUS','NOUS investigates a European computing architecture that brings together cloud, edge and high-performance resources, with an emphasis on interoperable services and data spaces. It targets demanding applications whose computing and data requirements cannot be met efficiently through isolated infrastructure.','NOUS investigates a European computing architecture that brings together cloud, edge and high-performance resources, with an emphasis on interoperable services and data spaces. It targets demanding applications whose computing and data requirements cannot be met efficiently through isolated infrastructure.','','','{"acronym": "NOUS", "full_title": "A catalyst for European cloud services in the era of data spaces, high-performance and edge computing", "grant_agreement": "101135927", "start_date": "2024-01-01", "end_date": "2026-12-31", "funding_programme": "Horizon Europe", "research_categories": ["Cloud & Digital Technologies", "Artificial Intelligence"], "objectives": ["Integrate distributed computing resources", "Enable interoperable data and computing services", "Evaluate the architecture through application scenarios"], "icoor_role": "ICOOR is listed in the CORDIS participant information. Specific responsibilities require confirmation from the project documentation.", "coordinator": "", "website_url": "https://nous-project.eu/", "cordis_url": "https://cordis.europa.eu/project/id/101135927", "source_urls": ["https://cordis.europa.eu/project/id/101135927", "https://nous-project.eu/", "https://nous-project.eu/promotional-materials/"], "featured": true, "verification": "CORDIS dates, grant, budget and ICOOR participant listing checked.", "last_verified_at": "2026-12-17", "members": [], "budget_eur": 8428875, "brand_kit": "https://nous-project.eu/promotional-materials/"}'::jsonb);
INSERT INTO icoor_import VALUES ('/hologistics','HOLOGISTICS','HOLOGISTICS','HOLOGISTICS develops and trials open logistics technologies that improve freight efficiency while reducing environmental impact. Its approach connects planning, interoperability, flexible transport operations and sustainable freight solutions to support the transition towards more collaborative European logistics networks.','HOLOGISTICS develops and trials open logistics technologies that improve freight efficiency while reducing environmental impact. Its approach connects planning, interoperability, flexible transport operations and sustainable freight solutions to support the transition towards more collaborative European logistics networks.','','','{"acronym": "HOLOGISTICS", "full_title": "Holistically Optimised Logistics Operations and Green Innovative Solutions for Transport Cargo Sustainably", "grant_agreement": "101202556", "start_date": "2025-07-01", "end_date": "2028-12-31", "funding_programme": "Horizon Europe", "research_categories": ["Transport & Logistics", "Mathematical Optimization", "Energy & Environment"], "objectives": ["Demonstrate interoperable logistics solutions", "Improve operational efficiency and flexibility", "Support freight decarbonisation"], "icoor_role": "ICOOR appears in the CORDIS participant information. The specific tasks should be checked against the grant documentation.", "coordinator": "", "website_url": "https://hologistics.eu/", "cordis_url": "https://cordis.europa.eu/project/id/101202556", "source_urls": ["https://cordis.europa.eu/project/id/101202556", "https://hologistics.eu/", "https://hologistics.eu/download/logo-and-visual-identity_hologistics/"], "featured": true, "verification": "CORDIS dates, grant, budget and ICOOR participant listing checked.", "last_verified_at": "2026-12-17", "members": [], "budget_eur": 13119560, "brand_kit": "https://hologistics.eu/download/logo-and-visual-identity_hologistics/"}'::jsonb);
INSERT INTO icoor_import VALUES ('/roads4all','Roads4All','Roads4All','Roads4All studies how traffic safety culture can be improved through changes in individual behaviour, organisational practices and institutional responsibility. Participatory research and Living Roads pilots bring stakeholders together to develop and assess approaches for safer and more inclusive mobility.','Roads4All studies how traffic safety culture can be improved through changes in individual behaviour, organisational practices and institutional responsibility. Participatory research and Living Roads pilots bring stakeholders together to develop and assess approaches for safer and more inclusive mobility.','','','{"acronym": "Roads4All", "full_title": "Co-creating safer Living Roads for all through a holistic, multi-level, participatory approach to cultural transformation", "grant_agreement": "101203314", "start_date": "2025-07-01", "end_date": "2028-06-30", "funding_programme": "Horizon Europe", "research_categories": ["Road Safety", "Sustainable Mobility"], "objectives": ["Strengthen traffic safety culture", "Co-create interventions with road users and institutions", "Evaluate interventions through Living Roads pilots"], "icoor_role": "", "coordinator": "", "website_url": "https://roads4all.eu/", "cordis_url": "https://cordis.europa.eu/project/id/101203314", "source_urls": ["https://cordis.europa.eu/project/id/101203314", "https://roads4all.eu/", "https://roads4all.eu/resources/"], "featured": true, "verification": "CORDIS project fact sheet checked; ICOOR legal participation not inferred.", "last_verified_at": "2026-12-17", "members": [], "brand_kit": "https://roads4all.eu/resources/"}'::jsonb);
INSERT INTO icoor_import VALUES ('/prospects-5-0','PROSPECTS 5.0','PROSPECTS 5.0','PROSPECTS 5.0 examines the factors that shape the transition to human-centred, resilient and sustainable industrial systems. It investigates industrial practices and barriers to implementation, helping stakeholders understand how technological and organisational change can support the European industrial transition.','PROSPECTS 5.0 examines the factors that shape the transition to human-centred, resilient and sustainable industrial systems. It investigates industrial practices and barriers to implementation, helping stakeholders understand how technological and organisational change can support the European industrial transition.','','','{"acronym": "PROSPECTS 5.0", "full_title": "Progress towards Industry 5.0: analysis and identification of practices, drivers, success factors and obstacles", "grant_agreement": "101135948", "start_date": "2024-01-01", "end_date": "2026-12-31", "funding_programme": "Horizon Europe", "research_categories": ["Industry 5.0", "Energy & Environment"], "objectives": ["Identify drivers and barriers of Industry 5.0", "Analyse industrial practices and use cases", "Support human-centred and sustainable transition strategies"], "icoor_role": "", "coordinator": "", "website_url": "https://prospects5-0.eu/", "cordis_url": "https://cordis.europa.eu/project/id/101135948", "source_urls": ["https://cordis.europa.eu/project/id/101135948", "https://prospects5-0.eu/"], "featured": true, "verification": "CORDIS project fact sheet checked; ICOOR legal participation not inferred.", "last_verified_at": "2026-12-17", "members": [], "budget_eur": 3999335, "brand_kit": "https://prospects5-0.eu/"}'::jsonb);
INSERT INTO icoor_import VALUES ('/diversify-ccam','Diversify-CCAM','Diversify-CCAM','Diversify-CCAM investigates the cultural, geographic and social factors that influence the uptake of automated mobility. It develops a diversification tool for planners and an observatory to help the mobility ecosystem design services that respond to different communities and improve equity.','Diversify-CCAM investigates the cultural, geographic and social factors that influence the uptake of automated mobility. It develops a diversification tool for planners and an observatory to help the mobility ecosystem design services that respond to different communities and improve equity.','','','{"acronym": "Diversify-CCAM", "full_title": "Diversify CCAM by integrating European cultural and regional variations to foster mobility equity", "grant_agreement": "101147484", "start_date": "2024-06-01", "end_date": "2027-05-31", "funding_programme": "Horizon Europe", "research_categories": ["CCAM", "Sustainable Mobility"], "objectives": ["Develop a diversification tool for transport planners", "Establish a diversity observatory", "Assess inclusion and equity in automated mobility"], "icoor_role": "", "coordinator": "", "website_url": "https://diversify-ccam.eu/", "cordis_url": "https://cordis.europa.eu/project/id/101147484", "source_urls": ["https://cordis.europa.eu/project/id/101147484", "https://diversify-ccam.eu/"], "featured": true, "verification": "CORDIS project fact sheet checked; ICOOR legal participation not inferred.", "last_verified_at": "2026-12-17", "members": [], "budget_eur": 3995551.25, "brand_kit": "https://diversify-ccam.eu/"}'::jsonb);
INSERT INTO icoor_import VALUES ('/automotif','AutoMoTIF','AutoMoTIF','AutoMoTIF studies the integration of automated freight transport across modes and interfaces. It focuses on business models, regulatory recommendations and collaborative approaches that help automated systems operate together across logistics networks, rather than as independent transport solutions.','AutoMoTIF studies the integration of automated freight transport across modes and interfaces. It focuses on business models, regulatory recommendations and collaborative approaches that help automated systems operate together across logistics networks, rather than as independent transport solutions.','','','{"acronym": "AutoMoTIF", "full_title": "Automation towards multimodal transportation and integration of freight", "grant_agreement": "101147693", "start_date": "2024-06-01", "end_date": "2027-05-31", "funding_programme": "Horizon Europe", "research_categories": ["Transport & Logistics", "Mathematical Optimization"], "objectives": ["Identify interoperability requirements", "Develop strategies and business models", "Support transferability across freight sectors"], "icoor_role": "", "coordinator": "", "website_url": "https://automotif-project.eu/", "cordis_url": "https://cordis.europa.eu/project/id/101147693", "source_urls": ["https://cordis.europa.eu/project/id/101147693", "https://automotif-project.eu/", "https://automotif-project.eu/dissemination/"], "featured": true, "verification": "CORDIS project fact sheet checked; ICOOR legal participation not inferred.", "last_verified_at": "2026-12-17", "members": [], "budget_eur": 3918937.5, "brand_kit": "https://automotif-project.eu/wp-content/uploads/2024/11/Automotif-LOGO.zip"}'::jsonb);
INSERT INTO icoor_import VALUES ('/wibicharge','WiBiCharge','WiBiCharge','WiBiCharge develops wireless bidirectional charging for light-duty electric vehicles. It investigates the technical integration of vehicles, stationary charging equipment and energy systems, while addressing interoperability, standardisation and business models needed for wider adoption.','WiBiCharge develops wireless bidirectional charging for light-duty electric vehicles. It investigates the technical integration of vehicles, stationary charging equipment and energy systems, while addressing interoperability, standardisation and business models needed for wider adoption.','','','{"acronym": "WiBiCharge", "full_title": "Efficient Wireless Stationary Bidirectional Charging Solutions for Light-Duty Vehicles", "grant_agreement": "101271110", "start_date": "2026-06-01", "end_date": "2029-11-30", "funding_programme": "Horizon Europe", "research_categories": ["Energy & Environment", "Sustainable Mobility"], "objectives": ["Demonstrate wireless bidirectional charging", "Address interoperability and standardisation", "Investigate scalable deployment models"], "icoor_role": "", "coordinator": "ERTICO – ITS Europe", "website_url": "https://ertico.com/wibicharge", "cordis_url": "https://cordis.europa.eu/project/id/101271110", "source_urls": ["https://cordis.europa.eu/project/id/101271110", "https://ertico.com/wibicharge", "https://www.2zeroemission.eu/research-project/wibicharge/", "https://cordis.europa.eu/project/id/101271110/results"], "featured": true, "verification": "Dates confirmed by CORDIS results and ERTICO; asset supplied as candidate, not downloaded.", "last_verified_at": "2026-12-17", "members": [], "logo_source": "https://sae-eu.org/wp-content/uploads/2026/07/1614_WiBi-Charge_logo_CMYK_HR.jpg"}'::jsonb);
INSERT INTO icoor_import VALUES ('/sensei','SENSEI','SENSEI','SENSEI investigates user-centred interaction with automated driving technologies, focusing on safety, transparency and inclusive design. Its research combines adaptive interfaces, training approaches and validation in realistic driving contexts to support trust and appropriate use of automated mobility.','SENSEI investigates user-centred interaction with automated driving technologies, focusing on safety, transparency and inclusive design. Its research combines adaptive interfaces, training approaches and validation in realistic driving contexts to support trust and appropriate use of automated mobility.','','','{"acronym": "SENSEI", "full_title": "Societal-ready safe and transparent human-technology interactions for the automated mobility ecosystem", "grant_agreement": "101267365", "start_date": "2026-06-01", "end_date": "2029-05-31", "funding_programme": "Horizon Europe", "research_categories": ["CCAM", "Road Safety"], "objectives": ["Co-design inclusive human-technology interfaces", "Develop adaptive interfaces and personalised training", "Validate solutions through simulation and real-world pilots"], "icoor_role": "", "coordinator": "", "website_url": "", "cordis_url": "https://cordis.europa.eu/project/id/101267365", "source_urls": ["https://cordis.europa.eu/project/id/101267365", "https://tu-dresden.de/bu/verkehr/ivs/vpsy/forschung/projekte-aktuell/projekte_aktuell?set_language=en"], "featured": true, "verification": "CORDIS project fact sheet checked; ICOOR legal participation not inferred.", "last_verified_at": "2026-12-17", "members": [], "logo_source": "https://tu-dresden.de/bu/verkehr/ivs/vpsy/ressourcen/bilder/SENSEI-logo-RGB.png/@@images/b4ff3792-972f-4644-ae3f-c1d06516a073.png"}'::jsonb);
DO $$
DECLARE r record; matches uuid[]; target uuid; parent text;
BEGIN
 IF NOT EXISTS(SELECT 1 FROM public.icoor_content WHERE path='/european-projects') THEN RAISE EXCEPTION 'Run v4 content migration first'; END IF;
 FOR r IN SELECT * FROM icoor_import LOOP
  SELECT array_agg(c.id) INTO matches FROM public.icoor_content c WHERE c.kind='project' AND (c.path=r.path OR regexp_replace(lower(c.title),'[^a-z0-9]','','g') IN (regexp_replace(lower(r.title),'[^a-z0-9]','','g'),regexp_replace(lower(r.old_title),'[^a-z0-9]','','g')) OR regexp_replace(lower(coalesce(c.project_meta->>'acronym','')),'[^a-z0-9]','','g')=regexp_replace(lower(r.title),'[^a-z0-9]','','g') OR (nullif(r.meta->>'grant_agreement','') IS NOT NULL AND c.project_meta->>'grant_agreement'=r.meta->>'grant_agreement'));
  IF coalesce(cardinality(matches),0)>1 THEN RAISE EXCEPTION 'Ambiguous project: %, matches %',r.title,matches; END IF;
  target:=matches[1];
  IF target IS NULL THEN
   INSERT INTO public.icoor_content(path,kind,title,summary,body,parent_path,status,project_meta) VALUES(r.path,'project',r.title,r.summary,r.body,'/european-projects','published',r.meta);
  ELSE
   UPDATE public.icoor_content SET project_meta=r.meta||project_meta,
    title=CASE WHEN title=r.old_title THEN r.title ELSE title END,
    summary=CASE WHEN summary='' OR summary=r.old_summary OR summary='Research project in the ICOOR portfolio.' THEN r.summary ELSE summary END,
    body=CASE WHEN body='' OR body=r.old_body OR body LIKE '[Original project information]%' OR body LIKE 'Research project in the ICOOR portfolio.%' THEN r.body ELSE body END
   WHERE id=target;
  END IF;
 END LOOP;
END $$;
UPDATE public.icoor_content SET presentation='{"headline": "Optimizing Complexity.\nShaping the Future.", "subtitle": "ICOOR brings together universities, researchers and European partners to develop innovative optimization methods and intelligent solutions for complex real-world challenges.", "intro_title": "Cooperation is our strength. Research is our driving force.", "research_title": "Research & Expertise", "projects_title": "European Research. Real-world Impact.", "cta_title": "Let’s solve complex challenges together.", "areas": [{"title": "Mathematical Optimization & Operations Research", "description": "Models and algorithms for complex decisions and constrained systems."}, {"title": "Artificial Intelligence & Data Analytics", "description": "Data-driven analysis and intelligent decision support."}, {"title": "Transportation & Logistics", "description": "Planning, routing and coordination of multimodal networks."}, {"title": "Sustainable & Smart Mobility", "description": "Accessible, safe and resource-efficient transport systems."}, {"title": "Energy & Environmental Systems", "description": "Optimisation of energy resources and environmental performance."}, {"title": "Industry 5.0 & Digital Transformation", "description": "Human-centred and resilient industrial systems."}, {"title": "Simulation & Decision Support", "description": "Computational models for evaluating alternative decisions."}, {"title": "European Research & Innovation", "description": "Collaborative research addressing shared European challenges."}]}'::jsonb||presentation WHERE path='/';
COMMIT;
