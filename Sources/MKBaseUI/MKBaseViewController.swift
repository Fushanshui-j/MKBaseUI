import UIKit
import MKNavigation
import MKKeyboard

open class MKBaseViewController: UIViewController, MKNavigationBarVisibilityProviding, MKSwipeBackProviding, MKKeyboardProviding {

    /// 新页面默认使用的背景图。请在创建控制器前设置，默认 nil，不影响已创建的页面。
    public static var defaultBackgroundImage: UIImage?

    /// 当前页面的背景图。可在加载前或显示期间赋值，设置 nil 可单独关闭背景。
    @objc dynamic open var backgroundImage: UIImage? = MKBaseViewController.defaultBackgroundImage {
        didSet {
            if isViewLoaded {
                updateBackgroundImage()
            }
        }
    }

    /// 位于内容下方的背景视图，默认拉伸至整个页面。可按页面调整 contentMode。
    public private(set) lazy var backgroundImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleToFill
        imageView.clipsToBounds = true
        imageView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        return imageView
    }()

    // 更新页面的背景图像
    private func updateBackgroundImage() {
        if let image = backgroundImage {
            backgroundImageView.image = image
            backgroundImageView.frame = view.bounds
            view.insertSubview(backgroundImageView, at: 0)
        } else {
            backgroundImageView.image = nil
            backgroundImageView.removeFromSuperview()
        }
    }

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

        if backgroundImage != nil {
            updateBackgroundImage()
        }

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
