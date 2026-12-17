# MKBaseUI

提供 UIKit 控制器和列表基类以及 JXPagingView 联动。支持 iOS 16 及以上，使用 Swift 6.2 工具链。

## 远端接入

在 Xcode 的 Add Package Dependencies 中输入 `https://github.com/Fushanshui-j/MKBaseUI.git`，选择 Branch 并填写 `master`，把 `MKBaseUI` 产品添加到应用 target。

使用 CocoaPods 时，将以下声明放进 Podfile 的应用 target，执行 `pod install` 后打开工作区。多个组件共用的依赖只声明一次。

```ruby
pod 'MKNavigation', :git => 'https://github.com/Fushanshui-j/MKNavigation.git', :branch => 'master'
pod 'MKKeyboard', :git => 'https://github.com/Fushanshui-j/MKKeyboard.git', :branch => 'master'
pod 'MKSupport', :git => 'https://github.com/Fushanshui-j/MKSupport.git', :branch => 'master'
pod 'MKBaseUI', :git => 'https://github.com/Fushanshui-j/MKBaseUI.git', :branch => 'master'
```

## 本地接入

Swift Package Manager 在 Xcode 选择 Add Package Dependencies → Add Local，选择本目录，将 MKBaseUI 添加到应用目标。

CocoaPods 在应用 target 中加入以下内容，按实际目录调整路径并执行 `pod install`。

```ruby
pod 'MKNavigation', :path => '../MKNavigation'
pod 'MKKeyboard', :path => '../MKKeyboard'
pod 'MKSupport', :path => '../MKSupport'
pod 'MKBaseUI', :path => '../MKBaseUI'
```

## 运行案例 · 第一张可滚动的表格

以下步骤使用 UIKit App。将 [MKExample.swift](Example/MKExample.swift) 加入应用 target，在 SceneDelegate 已创建 UIWindow、调用 makeKeyAndVisible() 之前设置根控制器。示例文件没有独立的 Xcode 工程，每次只加入当前组件的示例。

```swift
window?.rootViewController = UINavigationController(rootViewController: MKNamesPage())
```

第一次运行应看到标题「成员」和一行 Ada。将示例类中的两个 tableView 方法换成下面的代码，再次运行即可滚动查看 50 行。

```swift
override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
    50
}

override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    let cell = tableView.dequeueReusableCell(withIdentifier: "name")
        ?? UITableViewCell(style: .default, reuseIdentifier: "name")
    cell.textLabel?.text = "成员 \(indexPath.row + 1)"
    return cell
}
```

### 选择合适的基类

| 场景 | 继承 | 主要覆写点 |
| --- | --- | --- |
| 普通页面 | MKBaseViewController | setupUI、addListeners、addObservers |
| 长表单或详情 | MKScrollViewController | createScrollView、configureScrollView |
| 单列列表 | MKTableViewController | createTableView、setTableView、行数和单元格方法 |
| 多列卡片 | MKCollectionViewController | configCollectionViewLayout、configureCollectionView、数据源方法 |
| 复用单元格 | MKTableViewBaseCell 或 MKCollectionViewBaseCell | setupUI、addListeners、removeListeners |

基类在 viewDidLoad 中依次调用 setupUI、addListeners 和 addObservers。loadData 由页面选择时机调用。表格和集合视图默认返回 0 条。提供非零数量时必须同时实现对应的单元格方法。滚动视图子类在 setupUI 中调用 super 后再添加自己的视图。

## 示例源码与扩展点

MKBaseViewController 提供 setupUI、addListeners、addObservers、removeListeners 等覆写点。列表分别继承 MKScrollViewController、MKTableViewController 和 MKCollectionViewController。覆写 setupUI 或 scrollViewDidScroll 时请调用 super，保留视图安装和 JXPagingView 的滚动联动。可用 MKTableViewBaseCell 和 MKCollectionViewBaseCell 定制单元格。

SwiftPM 通过 master 引入 MKSupport。CocoaPods 需要在 Podfile 中另外指定 MKSupport 的本地路径或 Git 地址。

[示例源码](Example/MKExample.swift)

```swift
import UIKit
import MKBaseUI

final class MKNamesPage: MKTableViewController {
    override func setupUI() {
        super.setupUI()
        title = "成员"
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 1 }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .default, reuseIdentifier: nil)
        cell.textLabel?.text = "Ada"
        return cell
    }
}
```

## 作者与许可

[Fushanshui](https://github.com/Fushanshui-j) · [LICENSE](LICENSE)
