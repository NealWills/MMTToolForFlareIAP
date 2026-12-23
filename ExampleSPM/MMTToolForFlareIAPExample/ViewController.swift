//
//  ViewController.swift
//  MMTToolForFlareIAPExample
//
//  Copyright (c) 2026 Neal Wills. All rights reserved.
//

import MMTToolForFlareIAP
import UIKit

class ViewController: UITableViewController {
    private var transactions: [StoreTransaction] = []
    private let dateFormatter = DateFormatter()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Flare IAP (SPM)"
        dateFormatter.dateStyle = .medium
        dateFormatter.timeStyle = .short
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .refresh,
            target: self,
            action: #selector(reloadTransactions)
        )
        reloadTransactions()
    }

    @objc private func reloadTransactions() {
        Flare.checkRecordSubscriptions { [weak self] transactionList in
            // The callback is invoked from a StoreKit 2 Task, hop back to main.
            DispatchQueue.main.async {
                self?.transactions = transactionList ?? []
                self?.tableView.reloadData()
                self?.updateEmptyState()
            }
        }
    }

    private func updateEmptyState() {
        guard transactions.isEmpty else {
            tableView.backgroundView = nil
            return
        }
        let label = UILabel()
        label.text = "No transactions found.\nSign in with a sandbox account and make a purchase, then tap refresh."
        label.numberOfLines = 0
        label.textAlignment = .center
        label.textColor = .secondaryLabel
        tableView.backgroundView = label
    }

    override func tableView(_: UITableView, numberOfRowsInSection _: Int) -> Int {
        transactions.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let identifier = "TransactionCell"
        let cell = tableView.dequeueReusableCell(withIdentifier: identifier)
            ?? UITableViewCell(style: .subtitle, reuseIdentifier: identifier)
        let transaction = transactions[indexPath.row]

        cell.textLabel?.text = transaction.productIdentifier
        var details: [String] = []
        if let expireDate = transaction.subscribeExpireDate {
            details.append("expires: \(dateFormatter.string(from: expireDate))")
        }
        if let environment = transaction.environmentStr {
            details.append(environment)
        }
        cell.detailTextLabel?.text = details.joined(separator: " | ")
        cell.selectionStyle = .none
        return cell
    }
}
