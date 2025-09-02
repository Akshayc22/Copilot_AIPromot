#!/bin/bash

PROJECT_NAME=$1
THEME_NAME=$2
FEATURES=$3

if [ -z "$PROJECT_NAME" ]; then
    echo "Error: Project name is required"
    exit 1
fi

echo "Generating Flutter project: $PROJECT_NAME"
echo "Theme: $THEME_NAME"
echo "Features: $FEATURES"

# Create Flutter project
flutter create "$PROJECT_NAME" --org com.company --platforms android,ios

cd "$PROJECT_NAME"

# Copy theme files
cp "../templates/flutter/themes/${THEME_NAME}_theme.dart" "lib/theme.dart"

# Update pubspec.yaml with template
sed "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" "../templates/flutter/base-project/pubspec.yaml" > pubspec.yaml

# Generate main.dart with Copilot prompt
cat > lib/main.dart << EOF
// GitHub Copilot: Generate a Flutter app with the following requirements:
// - Project name: $PROJECT_NAME
// - Theme: $THEME_NAME
// - Features: $FEATURES
// - Include proper error handling and security measures
// - Follow Flutter best practices

import 'package:flutter/material.dart';
import 'theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '$PROJECT_NAME',
      theme: AppTheme.materialTheme,
      darkTheme: AppTheme.darkTheme,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Copilot will generate the UI based on theme and features
    return Scaffold(
      appBar: AppBar(title: Text('$PROJECT_NAME')),
      body: Center(child: Text('Welcome to $PROJECT_NAME')),
    );
  }
}
EOF

flutter pub get
echo "Project generated successfully!"