Pod::Spec.new do |s|
  s.name             = 'app_security'
  s.version          = '2.0.0'
  s.summary          = 'App security for Android and iOS.'
  s.description      = <<-DESC
App security for Android and iOS.
                       DESC
  s.homepage         = 'https://github.com/deepak07082/app_security'
  s.license          = { :file => '../LICENSE' }
  s.author           = 'Deepak'
  s.source           = { :path => '.' }
  # Dreamlive patch: 2.0.0 moved the sources into the Swift Package layout but this podspec still
  # pointed at Classes/, so CocoaPods (Swift Package Manager off) built an empty pod and the app
  # failed with "Module 'app_security' not found".
  s.source_files     = 'app_security/Sources/app_security/**/*.swift'
  s.resource_bundles = { 'app_security_privacy' => ['Resources/PrivacyInfo.xcprivacy'] }
  s.dependency       'Flutter'
  s.platform         = :ios, '15.0'
  s.swift_version    = ["4.0", "4.1", "4.2", "5.0", "5.1", "5.2", "5.3", "5.4", "5.5", "5.6", "5.7", "5.8", "5.9"]
end