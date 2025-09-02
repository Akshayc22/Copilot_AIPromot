# GitHub Copilot Instructions for Mobile App Template

## Organization-Level Configuration

### 1. Copilot Settings
```json
{
  "github.copilot.enable": {
    "*": true,
    "yaml": true,
    "dart": true,
    "markdown": true
  },
  "github.copilot.advanced": {
    "length": 500,
    "temperature": 0.1,
    "top_p": 1
  }
}
```

### 2. IDE Integration
- **Visual Studio Code**: Install GitHub Copilot extension
- **Android Studio**: Install GitHub Copilot plugin
- **IntelliJ IDEA**: Enable Copilot integration

### 3. Security Configuration
```yaml
# .github/copilot-security.yml
security:
  scan_dependencies: true
  validate_inputs: true
  secure_storage: true
  authentication_required: true
```

## Usage Instructions

1. **Clone Template Repository**
   ```bash
   git clone https://github.com/org/mobile-app-template.git
   cd mobile-app-template
   ```

2. **Generate Project with Copilot**
   - Open in IDE with Copilot enabled
   - Use prompts from `.copilot/prompts/`
   - Run generation script with parameters

3. **Organization Deployment**
   - Configure repository access for all team members
   - Set up branch protection rules
   - Enable required status checks