import UIKit
import MKNavigation
import MKKeyboard

open class MKBaseViewController: UIViewController, MKNavigationBarVisibilityProviding, MKSwipeBackProviding, MKKeyboardProviding {

    /// portrait   : 竖屏，肖像
    /// landscape  : 横屏，风景画
    open override var supportedInterfaceOrientations: UIInterfaceOrientationMask { .portrait }

    /// 重写UIViewController prefersStatusBarHidden
    open override var prefersStatusBarHidden: Bool { isStatusHidden }
    /// 重写UIViewController preferredStatusBarStyle
    open override var preferredStatusBarStyle: UIStatusBarStyle { statusBarStyle }
    /// 重写UIViewController preferredStatusBarUpdateAnimation
    open override var preferredStatusBarUpdateAnimation: UIStatusBarAnimation { statusBarUpdateAnimation }

    /// 设置状态栏是否隐藏，会调用 prefersStatusBarHidden 刷新状态栏
    public var isStatusHidden: Bool = false {
        didSet {
            perform(#selector(setNeedsStatusBarAppearanceUpdate))
        }
    }
    /// 设置状态栏样式，会调用 preferredStatusBarStyle 刷新状态栏样式
    public var statusBarStyle: UIStatusBarStyle = .lightContent {
        didSet {
            perform(#selector(setNeedsStatusBarAppearanceUpdate))
        }
    }
    /// 设置状态栏显示隐藏时的动画，会调用 preferredStatusBarUpdateAnimation 刷新状态栏显示隐藏时的动画
    public var statusBarUpdateAnimation: UIStatusBarAnimation = .none {
        didSet {
            perform(#selector(setNeedsStatusBarAppearanceUpdate))
        }
    }

    open var navigationBarVisibility: MKNavigationBarVisibility {
        return .visible
    }

    /// 是否启用抠边右滑返回手势
    @objc dynamic open var isSwipeBackEnabled: Bool {
        return true
    }

    /// 当前视图控制器是否启用 IQKeyboard, 默认 false
    @objc dynamic open var isEnableIQKeyboard: Bool { false }
    /// 自动添加IQToolbar功能。默认为 false。
    @objc dynamic open var isEnableIQAutoToolbar: Bool { false }
    /// 是否触摸键盘以外的地方退出键盘, 默认 true
    @objc dynamic open var keyboardShouldResignOnTouchOutside: Bool { true }

    // MARK: - 初始化
    @objc dynamic open override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        addListeners()
        addObservers()
    }

    @objc dynamic open override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        clearPageKeyboardConfiguration()
        restoreSwipeBackGestureOnExit()
    }

    @objc dynamic open override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        applyPageKeyboardConfiguration()
        applySwipeBackPreferenceOnEntry()
    }

    @MainActor deinit {
        removeListeners()
    }

    /// 设置 UI 界面的方法
    @objc dynamic open func setupUI() {
    }

    /// 加载数据，默认不会调用此方法，由子类去调用
    @objc dynamic open func loadData() {

    }

    /// 设置监听器
    @objc dynamic open func addListeners() {

    }

    /// 子类重写: 添加观察者
    @objc dynamic open func addObservers() {

    }

    /// 控制器移出的时候会调用 removeObserver 用以移出通知、KVO监听
    @objc dynamic open func removeListeners() {
        NotificationCenter.default.removeObserver(self)
    }
}
