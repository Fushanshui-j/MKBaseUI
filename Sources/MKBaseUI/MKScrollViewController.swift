import MKSupport
import UIKit
import SnapKit
import JXPagingView

open class MKScrollViewController: MKBaseViewController, UIScrollViewDelegate, @MainActor JXPagingViewListViewDelegate {

    // MARK: - ScrollView

    public lazy var scrollView: UIScrollView = createScrollView()

    // MARK: - 生命周期

    @objc dynamic open override func viewDidLoad() {
        super.viewDidLoad()
    }

    @objc dynamic open override func setupUI() {
        super.setupUI()
        scrollView.delegate = self
        view.addSubview(scrollView)
        scrollView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.bottom.equalToSuperview()
            make.leading.equalToSuperview()
            make.trailing.equalToSuperview()
        }
    }

    /// 创建并配置 UIScrollView。子类可重写以返回自定义 UIScrollView 子类。
    /// 默认实现在创建后调用 configureScrollView(_:) 进行配置。
    @objc dynamic open func createScrollView() -> UIScrollView {
        let sv = UIScrollView(frame: .zero)
        configureScrollView(sv)
        return sv
    }

    /// 对 scrollView 进行默认配置。子类可重写以自定义配置。
    @objc dynamic open func configureScrollView(_ scrollView: UIScrollView) {
        scrollView.contentInsetAdjustmentBehavior = .always
        scrollView.backgroundColor = .clear
        scrollView.showsVerticalScrollIndicator = false
        scrollView.showsHorizontalScrollIndicator = false
    }

    @objc dynamic open func scrollViewDidScroll(_ scrollView: UIScrollView) {
        listViewDidScrollCallback?(scrollView)
    }

    @objc dynamic open func listScrollView() -> UIScrollView { scrollView }
}
