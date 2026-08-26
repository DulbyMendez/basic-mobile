#!/bin/bash

# Script to update bundle identifier across Android and iOS
# Usage: ./scripts/update_bundle_id.sh com.new.bundle.id

if [ -z "$1" ]; then
    echo "❌ Error: Bundle ID is required"
    echo "Usage: ./scripts/update_bundle_id.sh com.new.bundle.id"
    exit 1
fi

NEW_BUNDLE_ID=$1
echo "🔄 Updating bundle identifier to: $NEW_BUNDLE_ID"

# Detect OS for sed command
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    SED_CMD="sed -i ''"
else
    # Linux
    SED_CMD="sed -i"
fi

# Update Android
echo "📱 Updating Android configuration..."
$SED_CMD "s/namespace = \".*\"/namespace = \"$NEW_BUNDLE_ID\"/" android/app/build.gradle.kts
$SED_CMD "s/applicationId = \".*\"/applicationId = \"$NEW_BUNDLE_ID\"/" android/app/build.gradle.kts

# Update iOS - Replace all occurrences
echo "🍎 Updating iOS configuration..."
# First, get the current bundle ID to replace it
CURRENT_BUNDLE_ID=$(grep -m 1 "PRODUCT_BUNDLE_IDENTIFIER = com\." ios/Runner.xcodeproj/project.pbxproj | sed 's/.*PRODUCT_BUNDLE_IDENTIFIER = \([^;]*\);.*/\1/')
if [ -n "$CURRENT_BUNDLE_ID" ]; then
    # Replace all occurrences of the current bundle ID
    $SED_CMD "s/PRODUCT_BUNDLE_IDENTIFIER = $CURRENT_BUNDLE_ID/PRODUCT_BUNDLE_IDENTIFIER = $NEW_BUNDLE_ID/g" ios/Runner.xcodeproj/project.pbxproj
else
    # Fallback: replace common patterns
    $SED_CMD "s/PRODUCT_BUNDLE_IDENTIFIER = com\.example\.basicMobile/PRODUCT_BUNDLE_IDENTIFIER = $NEW_BUNDLE_ID/g" ios/Runner.xcodeproj/project.pbxproj
    $SED_CMD "s/PRODUCT_BUNDLE_IDENTIFIER = com\.example\.basic_mobile/PRODUCT_BUNDLE_IDENTIFIER = $NEW_BUNDLE_ID/g" ios/Runner.xcodeproj/project.pbxproj
fi

# Update AppConfig.dart
echo "📝 Updating AppConfig.dart..."
$SED_CMD "s/static const String bundleId = '.*'/static const String bundleId = '$NEW_BUNDLE_ID'/" lib/core/config/app_config.dart

echo ""
echo "✅ Bundle identifier updated successfully!"
echo "📋 Updated files:"
echo "   - android/app/build.gradle.kts"
echo "   - ios/Runner.xcodeproj/project.pbxproj"
echo "   - lib/core/config/app_config.dart"
echo ""
echo "⚠️  Note: You may need to clean and rebuild:"
echo "   flutter clean"
echo "   flutter pub get"

