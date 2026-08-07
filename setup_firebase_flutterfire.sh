#!/bin/bash


# Author: Shohidul Islam
# Date: 2025-05-23
# Description: Installs Firebase CLI, configures FlutterFire CLI, and adds firebase_core dependency.
#  npm install -g firebase-tools
#  firebase --version
#  firebase login
#  dart pub global activate flutterfire_cli
#  flutterfire configure

echo -e "\n🔧 Installing Firebase CLI..."
npm install -g firebase-tools

echo -e "\n✅ Verifying Firebase CLI version..."
firebase --version || { echo "❌ Firebase CLI installation failed."; exit 1; }

echo -e "\n🔐 Logging into Firebase..."
firebase login || { echo "❌ Firebase login failed."; exit 1; }

echo -e "\n📦 Activating FlutterFire CLI..."
dart pub global activate flutterfire_cli || { echo "❌ Failed to activate FlutterFire CLI."; exit 1; }

echo -e "\n⚙️  Configuring FlutterFire project..."
flutterfire configure || { echo "❌ FlutterFire configuration failed."; exit 1; }

#echo -e "\n➕ Adding firebase_core to pubspec.yaml..."
#flutter pub add firebase_core || { echo "❌ Failed to add firebase_core."; exit 1; }


echo -e "\n📂 Moving firebase_options.dart to custom directory..."
mv lib/firebase_options.dart src/config/register/lib/config/firebase_options.dart \
  && echo "✅ Moved successfully." \
  || echo "⚠️ Could not move firebase_options.dart. Check path or generate manually."



echo -e "\n🎉 Firebase and FlutterFire setup completed successfully!"


