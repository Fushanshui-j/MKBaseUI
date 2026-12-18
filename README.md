# MKBaseUI

提供 UIKit 控制器和列表基类以及 JXPagingView 联动。支持 iOS 16 及以上，使用 Swift 6.2 工具链。

## 运行完整示例

```bash
git clone https://github.com/Fushanshui-j/MKBaseUI.git
open MKBaseUI/Example/MKBaseUIExample.xcodeproj
```

用支持 Swift 6.2 的 Xcode 打开[示例工程](Example/MKBaseUIExample.xcodeproj)，选择 **MKBaseUIExample** 和 iOS 16 或更高版本的 iPhone 模拟器，按 **⌘R**。工程直接引用仓库内的组件源码。首次解析第三方依赖时需要联网，真机运行还需选择签名团队。

[查看完整示例源码](Example/Example.swift) · 集成到已有 App 时，只需参考页面和调用逻辑，保留自己项目的 App 入口。

<img src="Docs/Example.jpg" width="280" alt="MKBaseUI 示例在 iPhone 模拟器中的运行效果">

### 操作步骤与预期结果

示例用同一份成员数据展示三种控制器和两种 Cell。可以沿以下路径阅读源码。

| 操作 | 入口 | 要观察的行为 |
| --- | --- | --- |
| 滚动工作室成员 | `MKNamesPage`、`MemberRow` | 复用标识 row，名字和组别由每次配置写入 |
| 点任意成员 | `MemberDetail` | 标题来自选中行，24 周的记录可以纵向滚动 |
| 返回后点「网格」 | `MemberGrid` | 用自定义 FlowLayout 显示同一组成员，复用标识 tile |

**移植到自己的页面**　把 names 换成业务数组，保持行数和取值来自同一份数据。表格和集合视图的 `setupUI()` 先调用 super，避免漏装基类创建的列表。详情页的四条边约束到 contentLayoutGuide，宽度约束到 frameLayoutGuide，因而文本能决定滚动高度，同时不会横向漂移。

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

## 全局背景和页面背景

在创建首个页面之前设置默认背景。每个控制器在初始化时取得一份默认值，修改全局值不会改变已经创建的页面。默认值为 `nil`，此时不添加背景图。

```swift
MKBaseViewController.mk_backgroundImage = UIImage(named: "DefaultBackground")

let page = MKBaseViewController()
page.mk_backgroundImage = UIImage(named: "DetailBackground")
page.mk_backgroundImageView.contentMode = .scaleAspectFill

let plain = MKBaseViewController()
plain.mk_backgroundImage = nil
```

页面显示期间也可以重新赋值。图片覆盖整个页面，默认使用 `.scaleToFill`。如果列表遮住了背景，请将列表和需要透出背景的 Cell 背景设为透明。

## 选择合适的基类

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

### 独立示例 · 在 loadData 中更新列表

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

## 作者与许可

[Fushanshui](https://github.com/Fushanshui-j) · [LICENSE](LICENSE)

## 在 XIB 或 Storyboard 中使用 Cell

将表格或集合视图的 Cell 指定为 `MKTableViewBaseCell` 或 `MKCollectionViewBaseCell` 的业务子类，填写业务子类所在的 Module 和复用标识。使用独立 XIB 时注册对应的 UINib，Storyboard 原型 Cell 无需重复注册。

纯代码创建时在初始化中调用 `setupUI()`、`addListeners()`。从 XIB 或 Storyboard 加载时在 `awakeFromNib()` 中调用，届时可以访问已连接的 IBOutlet。子类重写 `awakeFromNib()` 时须调用一次 `super.awakeFromNib()`，不要再手动调用这两个方法。表格 Cell 默认透明背景且无选中样式，可以在 `setupUI()` 中调整。
