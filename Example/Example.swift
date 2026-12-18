import MKBaseUI
import UIKit

@main
final class MKAppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     configurationForConnecting session: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let configuration = UISceneConfiguration(name: nil, sessionRole: session.role)
        configuration.delegateClass = MKSceneDelegate.self
        return configuration
    }
}

final class MKSceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        guard let scene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: scene)
        window.rootViewController = UINavigationController(rootViewController: MKNamesPage())
        window.tintColor = .systemIndigo
        window.makeKeyAndVisible()
        self.window = window
    }
}

// MARK: - MKBaseUI 使用示例

private let names = ["Ada", "Grace", "Lin", "Maya", "Theo", "June", "Sam", "Leo", "Nora", "Max", "Zoe", "Noah"]

private func pageBackgroundImage() -> UIImage {
    let rect = CGRect(x: 0.0, y: 0.0, width: 1, height: 1)
    let format = UIGraphicsImageRendererFormat()
    format.scale = 1
    format.opaque = false
    format.preferredRange = .standard
    return UIGraphicsImageRenderer(size: rect.size, format: format).image { context in
        context.cgContext.setFillColor(UIColor.systemBackground.cgColor)
        context.cgContext.fill(rect)
    }
}

final class MemberRow: MKTableViewBaseCell {
    override func setupUI() {
        super.setupUI()
        accessoryType = .disclosureIndicator
    }
}

final class MKNamesPage: MKTableViewController {
    override func setupUI() {
        super.setupUI()
        title = "工作室成员"
        backgroundImage = pageBackgroundImage()
        tableView.register(MemberRow.self, forCellReuseIdentifier: "row")
        tableView.rowHeight = 76
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "网格", primaryAction: UIAction { [weak self] _ in
            self?.navigationController?.pushViewController(MemberGrid(), animated: true)
        })
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { names.count }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "row", for: indexPath)
        var content = cell.defaultContentConfiguration()
        content.image = UIImage(systemName: "person.crop.circle.fill")
        content.imageProperties.tintColor = [UIColor.systemIndigo, .systemOrange, .systemTeal][indexPath.row % 3]
        content.text = names[indexPath.row]
        content.secondaryText = ["设计组", "产品组", "研发组"][indexPath.row % 3]
        cell.contentConfiguration = content
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let page = MemberDetail()
        page.title = names[indexPath.row]
        navigationController?.pushViewController(page, animated: true)
    }
}

final class MemberGrid: MKCollectionViewController {
    override func setupUI() {
        super.setupUI()
        title = "成员网格"
        backgroundImage = pageBackgroundImage()
        collectionView.register(MKCollectionViewBaseCell.self, forCellWithReuseIdentifier: "tile")
    }

    override func configCollectionViewLayout() -> UICollectionViewLayout {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: 144, height: 90)
        layout.sectionInset = .init(top: 16, left: 12, bottom: 16, right: 12)
        return layout
    }

    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int { names.count }

    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "tile", for: indexPath)
        var content = UIListContentConfiguration.cell()
        content.text = names[indexPath.item]
        cell.contentConfiguration = content
        cell.backgroundColor = .secondarySystemBackground
        cell.layer.cornerRadius = 16
        return cell
    }
}

final class MemberDetail: MKScrollViewController {
    override func setupUI() {
        super.setupUI()
        backgroundImage = pageBackgroundImage()
        let label = UILabel()
        label.numberOfLines = 0
        label.text = (1...24).map { "第 \($0) 周 · 已提交工作记录" }.joined(separator: "\n\n")
        label.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(label)
        let content = scrollView.contentLayoutGuide
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: content.topAnchor, constant: 20),
            label.bottomAnchor.constraint(equalTo: content.bottomAnchor, constant: -20),
            label.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 20),
            label.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -20),
            label.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -40)
        ])
    }
}
