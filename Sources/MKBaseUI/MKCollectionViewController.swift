import MKSupport
import UIKit
import JXPagingView
import SnapKit

open class MKCollectionViewController: MKBaseViewController, UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout, @MainActor JXPagingViewListViewDelegate {
    // MARK: - CollectionView

    public lazy var collectionView: UICollectionView = createCollectionView()

    // MARK: - 生命周期

    open override func viewDidLoad() {
        super.viewDidLoad()
    }

    open override func setupUI() {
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
    @objc open func configCollectionViewLayout() -> UICollectionViewLayout {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: view.bounds.width, height: 44)
        flowLayout.minimumLineSpacing = 0.5
        flowLayout.minimumInteritemSpacing = 0.5
        return flowLayout
    }

    /// 创建并配置 UICollectionView。子类可重写以返回自定义 UICollectionView 子类。
    /// 默认实现使用 configCollectionViewLayout() 创建，再调用 configureCollectionView(_:) 配置。
    @objc open func createCollectionView() -> UICollectionView {
        let cv = UICollectionView(frame: .zero, collectionViewLayout: configCollectionViewLayout())
        configureCollectionView(cv)
        return cv
    }

    /// 对 collectionView 进行默认配置。子类可重写以自定义配置。
    @objc open func configureCollectionView(_ collectionView: UICollectionView) {
        collectionView.contentInsetAdjustmentBehavior = .always
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.backgroundColor = .clear
        collectionView.showsVerticalScrollIndicator = false
        collectionView.showsHorizontalScrollIndicator = false
    }

    open func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        0
    }

    open func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        fatalError("collectionView(:cellForRowAt indexPath:) has not been implemented")
    }

    open func scrollViewDidScroll(_ scrollView: UIScrollView) {
        listViewDidScrollCallback?(scrollView)
    }

    open func listScrollView() -> UIScrollView { collectionView }
}
