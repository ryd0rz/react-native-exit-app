require 'json'

package = JSON.parse(File.read(File.join(__dir__, 'package.json')))

Pod::Spec.new do |s|
  s.name           = "RNExitApp"
  s.version        = package["version"]
  s.description    = package["description"]
  s.homepage       = package["homepage"]
  s.summary        = "Exit,close,kill,shutdown app completely for React Native"
  s.license        = package["license"]
  s.authors        = package["author"]
  s.source         = { :git => package["repository"]["url"], :tag => s.version }
  s.platforms      = { :ios => min_ios_version_supported }
  s.preserve_paths = 'README.md', 'package.json', '*.js'
  s.source_files   = 'ios/RNExitApp/**/*.{h,m,mm}'

  install_modules_dependencies(s)
end
