// ==========================================
// CORE IDENTITY & PROFILE ANCHOR
// ==========================================

// Person
MERGE (n:Person {code: 'PPR_PRS_01'})
SET n.name = 'Full Name',
    n.contact_types = ['Email', 'GitHub', 'LinkedIn'],
    n.contacts = ['user@example.com', 'github.com/username', 'linkedin.com/in/username'],
    n.links = ['https://example.com/ppr/full-name'],
    n.summary = 'IT specialist with 7+ years of experience delivering software, infrastructure, and system integration solutions across multiple industries',
    n.core_principles = ['Core Principle 1','Core Principle 2','Core Principle 3'],
    n.core_motivations = ['Core Motivation 1','Core Motivation 2'];

// Profile
MERGE (n:Profile {code: 'PPR_PRF_01'})
SET n.title = 'IT Specialist Professional Profile',
    n.type = 'Professional',
    n.status = 'Active',
	n.is_synthetic = true;

// ==========================================
// ORGANIZATIONS
// ==========================================

MERGE (n:Organization {code: 'PPR_ORG_01'})
SET n.name = 'Organization 1',
    n.contact_types = ['Website'],
    n.contacts = ['org1.example.com'],
    n.domain = 'Industry Domain 1',
    n.services = ['Service Area 1A', 'Service Area 1B'];

MERGE (n:Organization {code: 'PPR_ORG_02'})
SET n.name = 'Organization 2',
    n.contact_types = ['Website'],
    n.contacts = ['org2.example.com'],
    n.domain = 'Industry Domain 2',
    n.services = ['Service Area 2A', 'Service Area 2B', 'Service Area 2C'];

MERGE (n:Organization {code: 'PPR_ORG_03'})
SET n.name = 'Organization 3',
    n.contact_types = ['Website'],
    n.contacts = ['org3.example.com'],
    n.domain = 'Industry Domain 3',
    n.services = ['Service Area 3A', 'Service Area 3B'];

MERGE (n:Organization {code: 'PPR_ORG_04'})
SET n.name = 'Organization 4',
    n.contact_types = ['Website'],
    n.contacts = ['org4.example.com'],
    n.domain = 'Industry Domain 4',
    n.services = ['Service Area 4A', 'Service Area 4B'];

MERGE (n:Organization {code: 'PPR_ORG_05'})
SET n.name = 'Organization 5',
    n.contact_types = ['Website'],
    n.contacts = ['org5.example.com'],
    n.domain = 'Industry Domain 5',
    n.services = ['Service Area 5A', 'Service Area 5B'];

// ==========================================
// POSITIONS, EMPLOYMENTS & POSITION ASSIGNMENTS
// ==========================================

// Positions
MERGE (n:Position {code: 'PPR_POS_01'})
SET n.title = 'IT Specialist';

MERGE (n:Position {code: 'PPR_POS_02'})
SET n.title = 'Senior IT Specialist';

MERGE (n:Position {code: 'PPR_POS_03'})
SET n.title = 'Lead IT Specialist';

// Employments
MERGE (n:Employment {code: 'PPR_EMP_01'})
SET n.date_from = '2019-03',
    n.date_to = '2022-06',
    n.status = 'Completed',
    n.summary = 'Full-time employment at Organization 1 supporting core IT systems and partner integrations';

MERGE (n:Employment {code: 'PPR_EMP_02'})
SET n.date_from = '2022-07',
    n.date_to = 'Present',
    n.status = 'Active',
    n.summary = 'Full-time employment at Organization 2 progressing from senior technical delivery to technical leadership';

// Position Assignments
MERGE (n:PositionAssignment {code: 'PPR_PAS_01'})
SET n.date_from = '2019-03',
    n.date_to = '2022-06',
    n.status = 'Completed',
    n.summary = 'Executed core IT engineering and integration assignments for internal and partner initiatives';

MERGE (n:PositionAssignment {code: 'PPR_PAS_02'})
SET n.date_from = '2022-07',
    n.date_to = '2024-09',
    n.status = 'Completed',
    n.summary = 'Owned system blueprints and operational governance standards across client accounts';

MERGE (n:PositionAssignment {code: 'PPR_PAS_03'})
SET n.date_from = '2024-10',
    n.date_to = 'Present',
    n.status = 'Active',
    n.summary = 'Established internal technical practice and standardized reusable solution frameworks';

// ==========================================
// PROJECTS, ROLES & ROLE ASSIGNMENTS
// ==========================================

// Roles
MERGE (n:Role {code: 'PPR_ROL_01'})
SET n.title = 'Systems Specialist',
    n.responsibilities = ['Responsibility 1A: Build and maintain core technical components','Responsibility 1B: Enforce system reliability and quality standards'];

MERGE (n:Role {code: 'PPR_ROL_02'})
SET n.title = 'Technical Lead',
    n.responsibilities = ['Responsibility 2A: Define system architecture and governance boundaries','Responsibility 2B: Align technical delivery with business outcomes'];

MERGE (n:Role {code: 'PPR_ROL_03'})
SET n.title = 'Independent IT Advisor',
    n.responsibilities = ['Responsibility 3A: Design structured technical prototypes and models','Responsibility 3B: Advise stakeholders on solution feasibility and evaluation'];

// Projects
MERGE (n:Project {code: 'PPR_PRJ_01'})
SET n.title = 'Project 1: Internal Systems Consolidation',
    n.description = 'Unified multiple regional application feeds into a centralized internal platform',
    n.purpose = 'Eliminate fragmented reporting across Organization 1 divisions',
    n.scope = ['Scope Item 1A', 'Scope Item 1B', 'Scope Item 1C'],
    n.value = ['Value Outcome 1A', 'Value Outcome 1B'],
    n.disciplines = ['Discipline 1A', 'Discipline 1B'],
    n.methodologies = ['Methodology 1A', 'Methodology 1B'],
    n.technologies = ['Technology 1A', 'Technology 1B', 'Technology 1C'];

MERGE (n:Project {code: 'PPR_PRJ_02'})
SET n.title = 'Project 2: Partner System Integration',
    n.description = 'Automated real-time data exchange connecting Organization 1 with Organization 3',
    n.purpose = 'Improve operational visibility across external partner workflows',
    n.scope = ['Scope Item 2A', 'Scope Item 2B', 'Scope Item 2C'],
    n.value = ['Value Outcome 2A', 'Value Outcome 2B'],
    n.disciplines = ['Discipline 2A', 'Discipline 2B'],
    n.methodologies = ['Methodology 2A', 'Methodology 2B'],
    n.technologies = ['Technology 2A', 'Technology 2B', 'Technology 2C'];

MERGE (n:Project {code: 'PPR_PRJ_03'})
SET n.title = 'Project 3: Enterprise Governance Framework',
    n.description = 'Standardized catalog, tracking, and access controls delivered for Organization 4',
    n.purpose = 'Enable compliant cross-team resource sharing without duplicating sensitive records',
    n.scope = ['Scope Item 3A', 'Scope Item 3B', 'Scope Item 3C'],
    n.value = ['Value Outcome 3A', 'Value Outcome 3B'],
    n.disciplines = ['Discipline 3A', 'Discipline 3B'],
    n.methodologies = ['Methodology 3A', 'Methodology 3B'],
    n.technologies = ['Technology 3A', 'Technology 3B', 'Technology 3C'];

MERGE (n:Project {code: 'PPR_PRJ_04'})
SET n.title = 'Project 4: Internal Knowledge and Automation Layer',
    n.description = 'Structured internal model linking business concepts, operational metrics, and technical decisions',
    n.purpose = 'Improve internal tool accuracy and traceability across Organization 2',
    n.scope = ['Scope Item 4A', 'Scope Item 4B', 'Scope Item 4C'],
    n.value = ['Value Outcome 4A', 'Value Outcome 4B'],
    n.disciplines = ['Discipline 4A', 'Discipline 4B'],
    n.methodologies = ['Methodology 4A', 'Methodology 4B'],
    n.technologies = ['Technology 4A', 'Technology 4B', 'Technology 4C'];

MERGE (n:Project {code: 'PPR_PRJ_05'})
SET n.title = 'Project 5: Independent Advisory Prototype',
    n.description = 'Standalone freelance advisory engagement designing a lightweight technical prototype for Organization 5',
    n.purpose = 'Validate a minimalist solution pattern in an external environment',
    n.scope = ['Scope Item 5A', 'Scope Item 5B', 'Scope Item 5C'],
    n.value = ['Value Outcome 5A', 'Value Outcome 5B'],
    n.disciplines = ['Discipline 5A', 'Discipline 5B'],
    n.methodologies = ['Methodology 5A', 'Methodology 5B'],
    n.technologies = ['Technology 5A', 'Technology 5B', 'Technology 5C'];

// Role Assignments
MERGE (n:RoleAssignment {code: 'PPR_RAS_01'})
SET n.date_from = '2019-04',
    n.date_to = '2020-11',
    n.status = 'Completed',
    n.summary = 'Delivered core system integration components for Project 1';

MERGE (n:RoleAssignment {code: 'PPR_RAS_02'})
SET n.date_from = '2021-01',
    n.date_to = '2022-05',
    n.status = 'Completed',
    n.summary = 'Designed interface contracts and automated exchange workflows for Project 2';

MERGE (n:RoleAssignment {code: 'PPR_RAS_03'})
SET n.date_from = '2022-08',
    n.date_to = '2024-02',
    n.status = 'Completed',
    n.summary = 'Led governance framework rollout for Project 3';

MERGE (n:RoleAssignment {code: 'PPR_RAS_04'})
SET n.date_from = '2024-10',
    n.date_to = 'Present',
    n.status = 'Active',
    n.summary = 'Designed and deployed internal automation layer for Project 4';

MERGE (n:RoleAssignment {code: 'PPR_RAS_05'})
SET n.date_from = '2025-06',
    n.date_to = '2025-09',
    n.status = 'Completed',
    n.summary = 'Delivered independent advisory prototype and validation for Project 5';

// ==========================================
// ACHIEVEMENTS
// ==========================================

MERGE (n:Achievement {code: 'PPR_ACH_01'})
SET n.title = 'Achievement 1: Consolidated Fragmented Systems',
    n.description = 'Replaced legacy regional processes with a unified platform',
    n.contribution = 'Designed the core system structure and automated validation checks',
    n.impact_category = ['Operational Efficiency', 'Quality'],
    n.metrics = ['Metric 1A: Reduced processing latency by 90 percent', 'Metric 1B: Cut manual effort by 80 percent'];

MERGE (n:Achievement {code: 'PPR_ACH_02'})
SET n.title = 'Achievement 2: Real-Time Partner Visibility',
    n.description = 'Established automated interface exchange between internal and partner systems',
    n.contribution = 'Authored interface specifications and fault-tolerant processing logic',
    n.impact_category = ['Resilience', 'Integration Speed'],
    n.metrics = ['Metric 2A: Improved issue detection speed by 6 hours', 'Metric 2B: Zero breaking incidents over 16 months'];

MERGE (n:Achievement {code: 'PPR_ACH_03'})
SET n.title = 'Achievement 3: Standardized Governance Blueprint',
    n.description = 'Created a reusable governance and access-control framework adopted across teams',
    n.contribution = 'Defined ownership rules and automated policy deployment templates',
    n.impact_category = ['Compliance', 'Delivery Velocity'],
    n.metrics = ['Metric 3A: Shortened onboarding from 6 weeks to 5 days', 'Metric 3B: Passed external audit with zero findings'];

MERGE (n:Achievement {code: 'PPR_ACH_04'})
SET n.title = 'Achievement 4: Production Internal Automation Layer',
    n.description = 'Built a structured model supporting accurate internal operational queries',
    n.contribution = 'Modeled core entity relationships and validated retrieval patterns',
    n.impact_category = ['Accuracy', 'Knowledge Reuse'],
    n.metrics = ['Metric 4A: Increased query accuracy from 52 percent to 94 percent', 'Metric 4B: Adopted by 4 internal teams'];

MERGE (n:Achievement {code: 'PPR_ACH_05'})
SET n.title = 'Achievement 5: Lightweight Prototype Validation',
    n.description = 'Demonstrated a compact technical prototype replacing complex manual workflows',
    n.contribution = 'Designed a minimalist prototype and benchmarked solution performance',
    n.impact_category = ['Simplicity', 'Latency Reduction'],
    n.metrics = ['Metric 5A: Reduced resource footprint by 65 percent', 'Metric 5B: Achieved sub-2-second response time'];

MERGE (n:Achievement {code: 'PPR_ACH_06'})
SET n.title = 'Achievement 6: Founded Internal Technical Practice',
    n.description = 'Established cross-team technical standards and mentored specialists',
    n.contribution = 'Created lightweight guidelines and led bi-weekly design reviews',
    n.impact_category = ['Organizational Capability', 'Talent Development'],
    n.metrics = ['Metric 6A: Mentored 12 specialists into lead roles', 'Metric 6B: Reduced duplicated effort across 6 initiatives'];

// ==========================================
// EDUCATION
// ==========================================

MERGE (n:Education {code: 'PPR_EDU_01'})
SET n.title = 'Degree Program 1: MSc in Information Technology',
    n.type = 'Academic Degree',
    n.period = '2014-09 to 2016-06',
    n.institution = 'University 1',
    n.acquired_disciplines = ['Academic Discipline 1A', 'Academic Discipline 1B', 'Academic Discipline 1C'],
    n.acquired_methodologies = ['Academic Methodology 1A', 'Academic Methodology 1B'],
    n.acquired_technologies = ['Technology 1A', 'Technology 1B', 'Technology 1C'];

MERGE (n:Education {code: 'PPR_EDU_02'})
SET n.title = 'Certification Program 1: Advanced Technical Specialization',
    n.type = 'Hard Skills Certification',
    n.period = '2024-01 to 2024-06',
    n.institution = 'Training Institution 1',
    n.acquired_disciplines = ['Technical Discipline 2A', 'Technical Discipline 2B'],
    n.acquired_methodologies = ['Technical Methodology 2A', 'Technical Methodology 2B'],
    n.acquired_technologies = ['Technology 4A', 'Technology 4B', 'Technology 4C'];

MERGE (n:Education {code: 'PPR_EDU_03'})
SET n.title = 'Soft Skills Program 1: Technical Communication and Facilitation',
    n.type = 'Soft Skills Program',
    n.period = '2022-03 to 2022-05',
    n.institution = 'Leadership Institute 1',
    n.acquired_disciplines = ['Soft Skill Discipline 3A', 'Soft Skill Discipline 3B'],
    n.acquired_methodologies = ['Soft Skill Methodology 3A', 'Soft Skill Methodology 3B'],
    n.acquired_technologies = ['Tooling 3A'];

// ==========================================
// DECISIONS
// ==========================================

MERGE (n:Decision {code: 'PPR_DEC_01'})
SET n.title = 'Decision 1: Transition from Organization 1 to Organization 2',
    n.period = '2022-05',
    n.description = 'Left single-company specialist role to lead cross-client technical delivery at Organization 2',
    n.rationale = 'Broader cross-domain responsibility offered higher career leverage than single-system maintenance',
    n.triggers = ['Trigger 1A: Identified systemic bottlenecks upstream of daily execution',
      'Trigger 1B: Motivation to work across multiple industry domains'],
    n.option_accepted = 'Join Organization 2 as Senior IT Specialist',
    n.options_considered = ['Join Organization 2 as Senior IT Specialist',
      'Accept internal people-management track',
      'Start full-time independent consulting immediately'];

MERGE (n:Decision {code: 'PPR_DEC_02'})
SET n.title = 'Decision 2: Pursue Pragmatic Technical Specialization',
    n.period = '2023-11',
    n.description = 'Focused formal upskilling on lightweight practical modeling patterns rather than heavyweight enterprise stacks',
    n.rationale = 'Teams adopt concise practical frameworks faster with lower operational overhead',
    n.triggers = ['Trigger 2A: Core Principle 2 favoring practical solutions',
      'Trigger 2B: Observation that rigid frameworks slowed delivery'],
    n.option_accepted = 'Complete Certification Program 1',
    n.options_considered = ['Complete Certification Program 1',
      'Pursue heavyweight legacy framework certification',
      'Focus exclusively on single-tool tuning'];

MERGE (n:Decision {code: 'PPR_DEC_03'})
SET n.title = 'Decision 3: Accept Independent Advisory Engagement',
    n.period = '2025-05',
    n.description = 'Took on a scoped freelance engagement with Organization 5 outside primary employment',
    n.rationale = 'Validating a lightweight pattern in an external environment accelerated reusable design practices',
    n.triggers = ['Trigger 3A: Desire to validate concepts independently of large enterprise cycles',
      'Trigger 3B: Opportunity to test minimalist solution design'],
    n.option_accepted = 'Deliver Project 5 for Organization 5',
    n.options_considered = ['Deliver Project 5 for Organization 5',
      'Wait for internal budget cycle',
      'Build a custom full-scale frontend'];

// ==========================================
// RELATIONSHIPS
// ==========================================

// Profile & Identity
MATCH (m:Profile {code: 'PPR_PRF_01'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:REPRESENTS]->(o);

// Employments & Position Assignments
MATCH (m:Employment {code: 'PPR_EMP_01'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:EMPLOYED]->(o);

MATCH (m:Employment {code: 'PPR_EMP_01'})
MATCH (o:Organization {code: 'PPR_ORG_01'})
MERGE (m)-[:EMPLOYED_AT]->(o);

MATCH (m:Employment {code: 'PPR_EMP_01'})
MATCH (o:Profile {code: 'PPR_PRF_01'})
MERGE (m)-[:RELEVANT_TO]->(o);

MATCH (m:Employment {code: 'PPR_EMP_02'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:EMPLOYED]->(o);

MATCH (m:Employment {code: 'PPR_EMP_02'})
MATCH (o:Organization {code: 'PPR_ORG_02'})
MERGE (m)-[:EMPLOYED_AT]->(o);

MATCH (m:Employment {code: 'PPR_EMP_02'})
MATCH (o:Profile {code: 'PPR_PRF_01'})
MERGE (m)-[:RELEVANT_TO]->(o);

MATCH (m:PositionAssignment {code: 'PPR_PAS_01'})
MATCH (o:Employment {code: 'PPR_EMP_01'})
MERGE (m)-[:PART_OF]->(o);

MATCH (m:PositionAssignment {code: 'PPR_PAS_01'})
MATCH (o:Position {code: 'PPR_POS_01'})
MERGE (m)-[:ASSIGNED_AS]->(o);

MATCH (m:PositionAssignment {code: 'PPR_PAS_02'})
MATCH (o:Employment {code: 'PPR_EMP_02'})
MERGE (m)-[:PART_OF]->(o);

MATCH (m:PositionAssignment {code: 'PPR_PAS_02'})
MATCH (o:Position {code: 'PPR_POS_02'})
MERGE (m)-[:ASSIGNED_AS]->(o);

MATCH (m:PositionAssignment {code: 'PPR_PAS_01'})
MATCH (o:PositionAssignment {code: 'PPR_PAS_02'})
MERGE (m)-[:TRANSITIONED_TO]->(o);

MATCH (m:PositionAssignment {code: 'PPR_PAS_03'})
MATCH (o:Employment {code: 'PPR_EMP_02'})
MERGE (m)-[:PART_OF]->(o);

MATCH (m:PositionAssignment {code: 'PPR_PAS_03'})
MATCH (o:Position {code: 'PPR_POS_03'})
MERGE (m)-[:ASSIGNED_AS]->(o);

MATCH (m:PositionAssignment {code: 'PPR_PAS_02'})
MATCH (o:PositionAssignment {code: 'PPR_PAS_03'})
MERGE (m)-[:TRANSITIONED_TO]->(o);

// Projects & Delivery
MATCH (m:Project {code: 'PPR_PRJ_01'})
MATCH (o:Organization {code: 'PPR_ORG_01'})
MERGE (m)-[:DELIVERED_BY]->(o);

MATCH (m:Project {code: 'PPR_PRJ_01'})
MATCH (o:Organization {code: 'PPR_ORG_01'})
MERGE (m)-[:DELIVERED_FOR]->(o);

MATCH (m:Project {code: 'PPR_PRJ_01'})
MATCH (o:Profile {code: 'PPR_PRF_01'})
MERGE (m)-[:RELEVANT_TO]->(o);

MATCH (m:Project {code: 'PPR_PRJ_02'})
MATCH (o:Organization {code: 'PPR_ORG_01'})
MERGE (m)-[:DELIVERED_BY]->(o);

MATCH (m:Project {code: 'PPR_PRJ_02'})
MATCH (o:Organization {code: 'PPR_ORG_03'})
MERGE (m)-[:DELIVERED_FOR]->(o);

MATCH (m:Project {code: 'PPR_PRJ_02'})
MATCH (o:Profile {code: 'PPR_PRF_01'})
MERGE (m)-[:RELEVANT_TO]->(o);

MATCH (m:Project {code: 'PPR_PRJ_03'})
MATCH (o:Organization {code: 'PPR_ORG_02'})
MERGE (m)-[:DELIVERED_BY]->(o);

MATCH (m:Project {code: 'PPR_PRJ_03'})
MATCH (o:Organization {code: 'PPR_ORG_04'})
MERGE (m)-[:DELIVERED_FOR]->(o);

MATCH (m:Project {code: 'PPR_PRJ_03'})
MATCH (o:Profile {code: 'PPR_PRF_01'})
MERGE (m)-[:RELEVANT_TO]->(o);

MATCH (m:Project {code: 'PPR_PRJ_04'})
MATCH (o:Organization {code: 'PPR_ORG_02'})
MERGE (m)-[:DELIVERED_BY]->(o);

MATCH (m:Project {code: 'PPR_PRJ_04'})
MATCH (o:Organization {code: 'PPR_ORG_02'})
MERGE (m)-[:DELIVERED_FOR]->(o);

MATCH (m:Project {code: 'PPR_PRJ_04'})
MATCH (o:Profile {code: 'PPR_PRF_01'})
MERGE (m)-[:RELEVANT_TO]->(o);

MATCH (m:Project {code: 'PPR_PRJ_05'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:DELIVERED_BY]->(o);

MATCH (m:Project {code: 'PPR_PRJ_05'})
MATCH (o:Organization {code: 'PPR_ORG_05'})
MERGE (m)-[:DELIVERED_FOR]->(o);

MATCH (m:Project {code: 'PPR_PRJ_05'})
MATCH (o:Profile {code: 'PPR_PRF_01'})
MERGE (m)-[:RELEVANT_TO]->(o);

// Role Assignments
MATCH (m:RoleAssignment {code: 'PPR_RAS_01'})
MATCH (o:Role {code: 'PPR_ROL_01'})
MERGE (m)-[:ASSIGNED_AS]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_01'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:ASSIGNED_TO]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_01'})
MATCH (o:Project {code: 'PPR_PRJ_01'})
MERGE (m)-[:ASSIGNED_AT]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_02'})
MATCH (o:Role {code: 'PPR_ROL_01'})
MERGE (m)-[:ASSIGNED_AS]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_02'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:ASSIGNED_TO]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_02'})
MATCH (o:Project {code: 'PPR_PRJ_02'})
MERGE (m)-[:ASSIGNED_AT]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_03'})
MATCH (o:Role {code: 'PPR_ROL_02'})
MERGE (m)-[:ASSIGNED_AS]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_03'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:ASSIGNED_TO]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_03'})
MATCH (o:Project {code: 'PPR_PRJ_03'})
MERGE (m)-[:ASSIGNED_AT]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_04'})
MATCH (o:Role {code: 'PPR_ROL_02'})
MERGE (m)-[:ASSIGNED_AS]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_04'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:ASSIGNED_TO]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_04'})
MATCH (o:Project {code: 'PPR_PRJ_04'})
MERGE (m)-[:ASSIGNED_AT]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_05'})
MATCH (o:Role {code: 'PPR_ROL_03'})
MERGE (m)-[:ASSIGNED_AS]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_05'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:ASSIGNED_TO]->(o);

MATCH (m:RoleAssignment {code: 'PPR_RAS_05'})
MATCH (o:Project {code: 'PPR_PRJ_05'})
MERGE (m)-[:ASSIGNED_AT]->(o);

// Achievements
MATCH (m:Achievement {code: 'PPR_ACH_01'})
MATCH (o:RoleAssignment {code: 'PPR_RAS_01'})
MERGE (m)-[:PART_OF]->(o);

MATCH (m:Achievement {code: 'PPR_ACH_02'})
MATCH (o:RoleAssignment {code: 'PPR_RAS_02'})
MERGE (m)-[:PART_OF]->(o);

MATCH (m:Achievement {code: 'PPR_ACH_03'})
MATCH (o:RoleAssignment {code: 'PPR_RAS_03'})
MERGE (m)-[:PART_OF]->(o);

MATCH (m:Achievement {code: 'PPR_ACH_04'})
MATCH (o:RoleAssignment {code: 'PPR_RAS_04'})
MERGE (m)-[:PART_OF]->(o);

MATCH (m:Achievement {code: 'PPR_ACH_05'})
MATCH (o:RoleAssignment {code: 'PPR_RAS_05'})
MERGE (m)-[:PART_OF]->(o);

MATCH (m:Achievement {code: 'PPR_ACH_06'})
MATCH (o:PositionAssignment {code: 'PPR_PAS_03'})
MERGE (m)-[:PART_OF]->(o);

// Education
MATCH (m:Education {code: 'PPR_EDU_01'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:EARNED_BY]->(o);

MATCH (m:Education {code: 'PPR_EDU_01'})
MATCH (o:RoleAssignment {code: 'PPR_RAS_01'})
MERGE (m)-[:UTILIZED_IN]->(o);

MATCH (m:Education {code: 'PPR_EDU_01'})
MATCH (o:PositionAssignment {code: 'PPR_PAS_01'})
MERGE (m)-[:UTILIZED_IN]->(o);

MATCH (m:Education {code: 'PPR_EDU_01'})
MATCH (o:Profile {code: 'PPR_PRF_01'})
MERGE (m)-[:RELEVANT_TO]->(o);

MATCH (m:Education {code: 'PPR_EDU_02'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:EARNED_BY]->(o);

MATCH (m:Education {code: 'PPR_EDU_02'})
MATCH (o:RoleAssignment {code: 'PPR_RAS_04'})
MERGE (m)-[:UTILIZED_IN]->(o);

MATCH (m:Education {code: 'PPR_EDU_02'})
MATCH (o:RoleAssignment {code: 'PPR_RAS_05'})
MERGE (m)-[:UTILIZED_IN]->(o);

MATCH (m:Education {code: 'PPR_EDU_02'})
MATCH (o:Profile {code: 'PPR_PRF_01'})
MERGE (m)-[:RELEVANT_TO]->(o);

MATCH (m:Education {code: 'PPR_EDU_03'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:EARNED_BY]->(o);

MATCH (m:Education {code: 'PPR_EDU_03'})
MATCH (o:PositionAssignment {code: 'PPR_PAS_02'})
MERGE (m)-[:UTILIZED_IN]->(o);

MATCH (m:Education {code: 'PPR_EDU_03'})
MATCH (o:PositionAssignment {code: 'PPR_PAS_03'})
MERGE (m)-[:UTILIZED_IN]->(o);

MATCH (m:Education {code: 'PPR_EDU_03'})
MATCH (o:Profile {code: 'PPR_PRF_01'})
MERGE (m)-[:RELEVANT_TO]->(o);

// Decisions
MATCH (m:Decision {code: 'PPR_DEC_01'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:MADE_BY]->(o);

MATCH (m:Decision {code: 'PPR_DEC_01'})
MATCH (o:PositionAssignment {code: 'PPR_PAS_01'})
MERGE (m)-[:AFFECTED]->(o);

MATCH (m:Decision {code: 'PPR_DEC_01'})
MATCH (o:PositionAssignment {code: 'PPR_PAS_02'})
MERGE (m)-[:AFFECTED]->(o);

MATCH (m:Decision {code: 'PPR_DEC_02'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:MADE_BY]->(o);

MATCH (m:Decision {code: 'PPR_DEC_02'})
MATCH (o:Education {code: 'PPR_EDU_02'})
MERGE (m)-[:AFFECTED]->(o);

MATCH (m:Decision {code: 'PPR_DEC_03'})
MATCH (o:Person {code: 'PPR_PRS_01'})
MERGE (m)-[:MADE_BY]->(o);

MATCH (m:Decision {code: 'PPR_DEC_03'})
MATCH (o:RoleAssignment {code: 'PPR_RAS_05'})
MERGE (m)-[:AFFECTED]->(o);
