import MKSupport
import UIKit
import JXPagingView
import SnapKit

open class MKCollectionViewController: MKBaseViewController, UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout, @MainActor JXPagingViewListViewDelegate {
    // MARK: - CollectionView

    public lazy var collectionView: UICollectionView = createCollectionView()

    // MARK: - 生命周期

    @objc dynamic open override func viewDidLoad() {
        super.viewDidLoad()
    }

    @objc dynamic open override func setupUI() {
        super.setupUI()
        view.addSubview(collectionView)
        collectionView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.bottom.equalToSuperview()
            make.leading.equalToSuperview()
            make.trailing.equalToSuperview()
        }
    }

    /// 创建 UICollectionViewLayout。子类可重写以返回自定义 layout。
    @objc dynamic open func configCollectionViewLayout() -> UICollectionViewLayout {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: view.bounds.width, height: 44)
        flowLayout.minimumLineSpacing = 0.5
        flowLayout.minimumInteritemSpacing = 0.5
        return flowLayout
    }

    /// 创建并配置 UICollectionView。子类可重写以返回自定义 UICollectionView 子类。
    /// 默认实现使用 configCollectionViewLayout() 创建，再调用 configureCollectionView(_:) 配置。
    @objc dynamic open func createCollectionView() -> UICollectionView {
        let cv = UICollectionView(frame: .zero, collectionViewLayout: configCollectionViewLayout())
        configureCollectionView(cv)
        return cv
    }

    /// 对 collectionView 进行默认配置。子类可重写以自定义配置。
    @objc dynamic open func configureCollectionView(_ collectionView: UICollectionView) {
        collectionView.contentInsetAdjustmentBehavior = .always
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.backgroundColor = .clear
        collectionView.showsVerticalScrollIndicator = false
        collectionView.showsHorizontalScrollIndicator = false
    }

    @objc dynamic open func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        0
    }

    @objc dynamic open func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        fatalError("collectionView(:cellForRowAt indexPath:) has not been implemented")
    }

    @objc dynamic open func scrollViewDidScroll(_ scrollView: UIScrollView) {
        listViewDidScrollCallback?(scrollView)
    }

    @objc dynamic open func listScrollView() -> UIScrollView { collectionView }
}
