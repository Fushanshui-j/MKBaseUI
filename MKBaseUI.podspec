Pod::Spec.new do |s|
  s.name = 'MKBaseUI'
  s.version = '1.0.0'
  s.summary = '提供 UIKit 控制器和列表基类以及 JXPagingView 联动。'
  s.homepage = 'https://github.com/Fushanshui-j/MKBaseUI'
  s.author = 'Fushanshui'
  s.license = { :type => 'Proprietary', :file => 'LICENSE' }
  s.source = { :git => 'https://github.com/Fushanshui-j/MKBaseUI.git', :tag => s.version.to_s }
  s.ios.deployment_target = '16.0'
  s.swift_version = '6.0'
  s.source_files = 'Sources/MKBaseUI/**/*.swift'
  s.dependency 'MKNavigation'
  s.dependency 'MKKeyboard'
  s.dependency 'MKSupport'
  s.dependency 'SnapKit', '>= 5.7.1', '< 7.0'
  s.dependency 'JXPagingView/Paging', '~> 2.0'
end
