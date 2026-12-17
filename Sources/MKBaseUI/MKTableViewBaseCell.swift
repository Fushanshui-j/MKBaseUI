import UIKit

open class MKTableViewBaseCell: UITableViewCell {

    // MARK: - 初始化
    public override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        configureCell()
    }

    private func configureCell() {
        selectionStyle = .none
        backgroundColor = .clear
        setupUI()
        addListeners()
    }

    public required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    // XIB 和 Storyboard 在此时已经完成 IBOutlet 连接。
    @objc dynamic open override func awakeFromNib() {
        super.awakeFromNib()
        // UIKit 在主线程加载 Cell，NSObject 的回调没有标注主隔离。
        MainActor.assumeIsolated {
            configureCell()
        }
    }

    // MARK: - deinit
    @MainActor deinit {
        removeListeners()
    }

    /// 设置 UI 界面的方法
    @objc dynamic open func setupUI() {
    }

    /// 添加监听器，点击事件的闭包回调可以放这里
    @objc dynamic open func addListeners() {

    }

    /// 移除观察者：需要在 deinit 中移除观察者时，可以在 removeListeners 实现
    @objc dynamic open func removeListeners() {
        NotificationCenter.default.removeObserver(self)
    }
}
