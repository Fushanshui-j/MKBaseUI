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
