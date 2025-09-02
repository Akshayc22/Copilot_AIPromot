# Flutter Project Generator Prompt

## Context
Generate a complete Flutter project based on the provided theme and requirements.

## Instructions
1. Analyze the theme configuration in `templates/flutter/themes/`
2. Generate project structure with proper dependencies
3. Create platform-specific configurations
4. Implement UI components based on theme
5. Ensure security best practices

## Template Variables
- `{{PROJECT_NAME}}`: Target project name
- `{{THEME_NAME}}`: Selected theme (material, cupertino, custom)
- `{{FEATURES}}`: Required features list
- `{{PLATFORM_TARGET}}`: iOS, Android, or both

## Security Requirements
- Validate all inputs
- Use secure dependency versions
- Implement proper authentication flows
- Follow Flutter security guidelines