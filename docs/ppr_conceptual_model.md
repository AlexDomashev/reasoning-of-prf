# PPR Conceptual Model

Early whiteboard conceptual model of the Personal Profile Record (PPR) captured prior to Cypher implementation. It intentionally remains broader than the locked synthetic prototype (`02_ppr.cypher`) to show both the implemented core and deferred evolution paths.

**Notation:** `(Entity) {properties}` · `(Source) -> relationship -> (Target)` · `//` deferred future evolution

```text
(Person) {name, contact_types[], contacts[], links[], summary, core_principles[], core_motivations[]}
(Profile) {title, type[professional for jobs, community for non-profit services, personal for social], status}
(Profile) -> represents -> (Person)

(Organization) {name, contact_types[], contacts[], domain, services[]}
//(Domain) {future evolution}
(Position) {title}
(Employment) {date_from, date_to, status, summary}
(Employment) -> employed -> (Person)
(Employment) -> employed at -> (Organization)
(Employment) -> relevant to -> (Profile)
(PositionAssignment) -> part of -> (Employment)
(PositionAssignment) {date_from, date_to, status, summary}
(PositionAssignment) -> assigned as -> (Position)
(PositionAssignment) -> transitioned to -> (PositionAssignment)

(Project) {title, description, purpose, scope[], value[], d	isciplines[], methodologies[], technologies[]}
(Role) {title, responsibilities[]}
(RoleAssignment) {date_from, date_to, status, summary}
(RoleAssignment) -> assigned as -> (Role)
(RoleAssignment) -> assigned to -> (Person)
(RoleAssignment) -> assigned at -> (Project)
(Project) -> delivered for -> (Organization)
(Project) -> delivered for -> (Person)
(Project) -> delivered by -> (Organization)
(Project) -> delivered by -> (Person)
(Project) -> relevant to -> (Profile)

(Achievement) {title, description, contribution, impact_category[], metrics[]}
//(Metric) {Future Evolution}
//(Impact) {Future Evolution}
(Achievement) -> part of -> (RoleAssignment)
(Achievement) -> part of -> (PositionAssignment)
//(Achievement) -> leads to -> (Impact)
//(Impact) -> measured by -> (Metric)

(Education) {title, type, period, institution, acquired_disciplines[], acquired_methodologies[], acquired_technologies[]}
//(Discipline) {Future Evolution}
//(Methodology) {Future Evolution}
//(Technology) {Future Evolution}
//(Skill) {Future Evolution}
//(Discipline) -> part of -> (Domain)
//(Methodology) -> relevant to -> (Discipline)
//(Technology) -> supports -> (Discipline)
//(Skill) -> acquired with -> (Education)
//(Skill) -> acquired in -> (Discipline)
//(Skill) -> acquired in -> (Methodology)
//(Skill) -> acquired in -> (Technology)
//(Project) -> delivered within -> (Domain)
//(Methodology) -> utilized in -> (Project)
//(Technology) -> utilized in -> (Project)
//(Skill) -> applied in -> (RoleAssignment)
//(Skill) -> improved with -> (RoleAssignment)
(Education) -> earned by -> (Person)
(Education) -> utilized in -> (RoleAssignment)
(Education) -> utilized in -> (PositionAssignment)
(Education) -> relevant to -> (Profile)

(Decision) {title, period, description, rationale, triggers[principles, motivations, observations, etc.], options[accepted], options[considered]}
(Decision) -> made by -> (Person)
(Decision) -> affected -> (RoleAssignment)
(Decision) -> affected -> (PositionAssignment)
(Decision) -> affected -> (Education)

//(Principle) {Future Evolution}
//(Motivation) {Future Evolution}
//(Observation) {Future Evolution}
//(Trigger) {Future Evolution}
//(Principle) -> valued by -> (Person)
//(Motivation) -> influenced by -> (Principle)
//(Observation) -> directed by -> (Motivation)
//(Observation) -> made during-> (RoleAssignment)
//(Observation) -> made during -> (PositionAssignment)
//(Observation) -> made during -> (Education)
//(Observation) -> accumulated to -> (Trigger)
//(Trigger) -> driven by -> (Motivation)
//(Trigger) -> led to -> (Decision)
//(Decision) -> inspired by -> (Motivation)
//(Decision) -> aligned with -> (Principle)

```

