#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint anyline_plugin.podspec' to validate before publishing.
#

# The bundled Anyline iOS SDK. The checksum is the SHA-256 of the xcframework
# archive, and matches the one published in the SDK's Package.swift.
# prepare_release.sh bumps both lines together, and the version pin in
# anyline_plugin/Package.swift with them; keep the two lines adjacent.
anyline_sdk_version  = '57.0.0'
anyline_sdk_checksum = '4267eac583285e2c69f219c0c7da0a62e59ca28f1c17af8eed9e558fa17feb35'

Pod::Spec.new do |s|
  s.name             = 'anyline_plugin'
  s.version          = '57.0.1'
  s.summary          = 'Anyline SDK'
  s.description      = <<-DESC
Anyline OCR Module
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Anyline GmbH' => 'capture-team@anyline.com' }
  s.source           = { :path => '.' }
  s.source_files = 'anyline_plugin/Sources/anyline_plugin/**/*.{h,m}'
  s.public_header_files = 'anyline_plugin/Sources/anyline_plugin/**/*.h'
  s.dependency 'Flutter'

  # The Anyline iOS SDK is vendored as a prebuilt xcframework fetched at
  # `pod install` instead of resolved via CocoaPods Trunk, which goes
  # read-only 2026-12-02. See fetch_anyline_sdk.sh for the download, checksum
  # check and caching. Invoked via `sh` so a dropped exec bit during pub
  # packaging is harmless.
  s.vendored_frameworks = 'Anyline.xcframework'
  s.preserve_paths      = 'fetch_anyline_sdk.sh'
  s.prepare_command     = "sh fetch_anyline_sdk.sh #{anyline_sdk_version} #{anyline_sdk_checksum}"

  s.static_framework = true
  s.platform = :ios, '15.0'
  s.ios.deployment_target = '15.0'

  # Anyline.xcframework's simulator slice is arm64 only. CocoaPods copies an xcframework slice only
  # when it covers every architecture being built, and Xcode builds the simulator for arm64 and
  # x86_64 unless told otherwise, so exclude x86_64 or the plugin finds no Anyline headers.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'x86_64' }
  s.user_target_xcconfig = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'x86_64' }
end
