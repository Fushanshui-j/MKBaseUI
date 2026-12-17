# MKBaseUI

提供 UIKit 控制器和列表基类以及 JXPagingView 联动。支持 iOS 16 及以上，使用 Swift 6.2 工具链。

## 集成

### Swift Package Manager

在 Xcode 的 Add Package Dependencies 中输入 `https://github.com/Fushanshui-j/MKBaseUI.git`，选择分支 `master`，将 `MKBaseUI` 添加到 App Target。手写 Package.swift 时，分别加入以下两项。

```swift
// Package.dependencies
.package(url: "https://github.com/Fushanshui-j/MKBaseUI.git", branch: "master")

// target.dependencies
.product(name: "MKBaseUI", package: "MKBaseUI")
```

### CocoaPods

```ruby
pod 'MKNavigation', :git => 'https://github.com/Fushanshui-j/MKNavigation.git', :branch => 'master'
pod 'MKKeyboard', :git => 'https://github.com/Fushanshui-j/MKKeyboard.git', :branch => 'master'
pod 'MKSupport', :git => 'https://github.com/Fushanshui-j/MKSupport.git', :branch => 'master'
pod 'MKBaseUI', :git => 'https://github.com/Fushanshui-j/MKBaseUI.git', :branch => 'master'
```

执行 `pod install` 后打开工作区。两种方式任选其一。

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

## 从页面创建到数据显示

如果只想展示成员列表，继承 `MKTableViewController` 就够了。需要页面单独控制导航栏和侧滑时，再使用 `MKNavigationController` 作为外层导航控制器。

| 时机 | 基类已完成的工作 | 子类需要做的事 |
| --- | --- | --- |
| 首次加载 | 设置系统背景，依次调用 `setupUI`、`addListeners`、`addObservers` | 在 `setupUI` 调用 `super` 后再添加空态等视图 |
| 首次取数据 | 不自动执行 `loadData()` | 例如在 `viewDidLoad` 里先调用 `super`，再调用 `loadData()` |
| 页面完全出现 | 应用键盘设置和侧滑偏好 | 重写 `viewDidAppear` 时保留 `super` |
| 页面将离开 | 清除键盘设置并恢复手势 | 不要在这里永久移除后续还需要的监听 |
| 控制器释放 | 调用 `removeListeners` | 清理自行持有的观察令牌，保留 `super` |

### 将示例表格改成可复用的列表

以下为独立页面。把它设为导航根页面，首次进入会看到三行。接入网络后，在成功回调中回到主线程更新 `names` 并执行 `reloadData()`。

```swift
import UIKit
import MKBaseUI

final class MembersPage: MKTableViewController {
    private var names: [String] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        loadData()
    }

    override func setTableView(_ tableView: UITableView) {
        super.setTableView(tableView)
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "member")
        tableView.separatorStyle = .singleLine
    }

    override func loadData() {
        names = ["Ada", "Lin", "Kai"]
        tableView.reloadData()
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        names.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "member", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.text = names[indexPath.row]
        cell.contentConfiguration = content
        return cell
    }
}
```

**常见问题** `setTableView` 在表格初始化期间调用，应操作传入的参数，读取 `self.tableView` 可能再次触发懒加载。若重写 `createTableView()`，记得对新实例调用 `setTableView(_:)`。使用 JXPagingView 时，滚动回调需要先调用 `super.scrollViewDidScroll(scrollView)`，把滚动位置交给外层分页容器。

## 示例源码与扩展点

MKBaseViewController 提供 setupUI、addListeners、addObservers、removeListeners 等覆写点。列表分别继承 MKScrollViewController、MKTableViewController 和 MKCollectionViewController。覆写 setupUI 或 scrollViewDidScroll 时请调用 super，保留视图安装和 JXPagingView 的滚动联动。可用 MKTableViewBaseCell 和 MKCollectionViewBaseCell 定制单元格。

SwiftPM 会自动引入 MKSupport；CocoaPods 需按上文在 Podfile 中同时声明 MKSupport 的 Git 地址。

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

## 在 XIB 或 Storyboard 中使用 Cell

将表格或集合视图的 Cell 指定为 `MKTableViewBaseCell` 或 `MKCollectionViewBaseCell` 的业务子类，填写业务子类所在的 Module 和复用标识。使用独立 XIB 时注册对应的 UINib，Storyboard 原型 Cell 无需重复注册。

纯代码创建时在初始化中调用 `setupUI()`、`addListeners()`。从 XIB 或 Storyboard 加载时在 `awakeFromNib()` 中调用，届时可以访问已连接的 IBOutlet。子类重写 `awakeFromNib()` 时须调用一次 `super.awakeFromNib()`，不要再手动调用这两个方法。表格 Cell 默认透明背景且无选中样式，可以在 `setupUI()` 中调整。
