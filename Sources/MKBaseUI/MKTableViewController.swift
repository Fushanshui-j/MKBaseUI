import MKSupport
import UIKit
import SnapKit
import JXPagingView

open class MKTableViewController: MKBaseViewController, UITableViewDataSource, UITableViewDelegate, @MainActor JXPagingViewListViewDelegate {

    // MARK: - TableView

    public lazy var tableView: UITableView = createTableView()

    // MARK: - 生命周期

    @objc dynamic open override func viewDidLoad() {
        super.viewDidLoad()
    }

    @objc dynamic open override func setupUI() {
        super.setupUI()
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.bottom.equalToSuperview()
            make.leading.equalToSuperview()
            make.trailing.equalToSuperview()
        }
    }

    /// 创建并配置 UITableView。子类可重写以返回自定义 UITableView 子类或使用不同初始化参数。
    /// 默认使用 `.plain` style，并调用 setTableView(_:) 进行配置。
    @objc dynamic open func createTableView() -> UITableView {
        let tv = UITableView(frame: .zero, style: .plain)
        setTableView(tv)
        return tv
    }

    /// 对 tableView 进行默认配置。子类可重写以自定义配置。
    @objc dynamic open func setTableView(_ tableView: UITableView) {
        tableView.contentInsetAdjustmentBehavior = .always
        tableView.dataSource = self
        tableView.delegate = self
        tableView.backgroundColor = .clear
        if #available(iOS 15.0, *) {
            tableView.sectionHeaderTopPadding = 0
        }
        tableView.separatorStyle = .none
        tableView.separatorColor = .separator
        tableView.separatorInset = UIEdgeInsets(top: 0, left: 15, bottom: 0, right: 15)
        tableView.showsVerticalScrollIndicator = false
        tableView.showsHorizontalScrollIndicator = false
    }

    @objc dynamic open func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        0
    }

    @objc dynamic open func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        fatalError("tableView(:cellForRowAt indexPath:) has not been implemented")
    }

    @objc dynamic open func scrollViewDidScroll(_ scrollView: UIScrollView) {
        listViewDidScrollCallback?(scrollView)
    }

    @objc dynamic open func listScrollView() -> UIScrollView { tableView }
}
