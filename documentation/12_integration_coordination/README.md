# Integration Coordination Documentation

**Purpose:** Coordinate development work that spans multiple codebases in the Astacala Rescue workspace.

## Overview

This folder contains documentation for features and systems that integrate across:
- **Mobile App** (`astacala_rescue_mobile`)
- **Backend API** (`astacala_backend/astacala-rescue-api`) 
- **Web App** (`astacala_resque-main/astacala_rescue_web`)

## Documentation Structure

### Cross-Platform Features
Documents for features that require coordination across multiple codebases:
- Authentication system integration
- Data synchronization between platforms
- API compatibility coordination
- Testing coordination across platforms

### Integration Testing
- Cross-platform test coordination
- End-to-end testing across mobile/web/backend
- Performance testing across integrated systems
- Data consistency validation

### Deployment Coordination
- Multi-platform deployment strategies
- Environment synchronization
- Configuration management across codebases
- Database migration coordination

## Cross-Reference System

When creating integration documentation:
1. **Primary documentation** goes in this folder
2. **Cross-references** are created in each affected codebase's `90_cross_references/` folder
3. **Implementation details** remain in respective codebase documentation folders

## Current Active Integrations

[To be populated as integration work progresses]

---

**For detailed guidelines on multi-codebase documentation, see:**
`../AI_AGENT_DOCUMENTATION_SYSTEM_V2.md`
