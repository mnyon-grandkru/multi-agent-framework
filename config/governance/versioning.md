# Skill & Agent Versioning Policy

## Semantic Versioning
Skills and agents follow semantic versioning (MAJOR.MINOR.PATCH):
- MAJOR: Breaking changes to parameters, removal of skills/agents
- MINOR: Backward-compatible additions (new parameters, new optional features)
- PATCH: Bug fixes, documentation improvements

## Version Update Rules
- Update MAJOR when removing required parameters
- Update MAJOR when changing skill name
- Update MINOR when adding optional parameters
- Update MINOR when adding new tool integrations
- Update PATCH for documentation fixes
- Update PATCH for parameter default value corrections

## Deprecation Policy
- Deprecated skills/agents supported for 3 minor versions
- Deprecated items clearly marked in registry
- Migration guide provided for major version changes

## Migration Support
- Aliases maintained for renamed items
- Fallback to previous parameter defaults
- Documentation of breaking changes in CHANGELOG

## Version Compatibility Matrix
This framework version requires:
- OpenCode CLI >= 1.0.0
- Skills: v1.x compatible with v1.y (y >= x)
- Agents: v1.x compatible with v1.y (y >= x)
