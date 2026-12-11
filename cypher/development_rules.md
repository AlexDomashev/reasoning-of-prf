# Cypher Development Rules

## Overview

The following rules are a subset of the Knowledge Graph Design Principles referenced in the [Project Delivery Backlog](../docs/project_backlog.md) and applied to the Reasoning of PRF project.

These rules promote code maintainability, reproducibility, technology independence and knowledge integrity.

## 1. One Statement per Object

Define each node and relationship in a separate Cypher statement.

This approach improves readability, simplifies code reviews and enables independent maintenance of individual knowledge objects.

## 2. Use MERGE Instead of CREATE

Always use `MERGE` when defining nodes and relationships.

For relationships, `MATCH` the existing endpoint nodes by identifier before applying `MERGE` to the relationship so partial patterns do not create duplicate nodes.

This supports repeatable execution and prevents the creation of duplicate objects during sequential script execution.

## 3. Use Code as the Object Identifier

Identify nodes in `MERGE` statements by their assigned label and `code` property only.

Descriptive properties must not participate in object identification. Changes to descriptive properties must not result in the creation of new objects.

## 4. Define Complete Object States

Maintain the complete intended state of each knowledge object in the source code rather than a sequence of incremental modifications, using `SET` alongside `MERGE` to apply the full property set.

The source code represents the current state of the knowledge model and supports its reproducible reconstruction. 
Change history and previous versions are managed through repository version control rather than embedded in the Cypher scripts.

## 5. Maintain Cypher Portability and GQL Alignment

Use standard Cypher constructs aligned with GQL wherever applicable.

Avoid vendor-specific extensions, APOC procedures and dependencies on database-specific functionality to minimize technology dependency.

## 6. Validate Knowledge Integrity Before Deployment

Knowledge integrity should be established at the point of code contribution and validated before deployment.

Validation should consider complete business changes and their dependencies rather than individual database operations.

Business integrity rules should have a single authoritative definition to prevent inconsistencies between independently maintained validation mechanisms.

## 7. Database-Level Schema Constraints

Database-level schema constraints are intentionally omitted in the current implementation.

The knowledge models are generated from controlled Cypher scripts maintained by a single contributor and distributed primarily for read-only consumption.

The architectural approach prioritizes validation of complete business changes before deployment rather than relying on individual database operations to enforce integrity.

Automated quality gates and runtime integrity controls are potential extensions for multi-contributor or production environments and are outside the current project scope.