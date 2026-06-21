//
//  ViewController.swift
//  Counter
//
//  Created by Vlad Astahov on 21.06.2026.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var mainLabelUI: UILabel!
    @IBOutlet weak var plusButtonUI: UIButton!
    @IBOutlet weak var minusButtonUI: UIButton!
    @IBOutlet weak var logsTextViewUI: UITextView!
    @IBOutlet weak var resetButtonUI: UIButton!
    
    private var value: Int = 0 {
        didSet {
            mainLabelUI.text = String(value)
        }
    }
    private var logs: [ActionLog] = [] {
        didSet {
            logsTextViewUI.text =
                "История изменений:\n" +
                logs
                    .reversed()
                    .map { log in log.text }
                    .joined(separator: "\n")
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        mainLabelUI.text = "0"
        logsTextViewUI.text = ""
        plusButtonUI.tintColor = .red
        minusButtonUI.tintColor = .blue
    }
    
    @IBAction func increment() {
        let newValue = value + 1
        
        value = newValue
        logs.append(
            ActionLog(
                type: .increment,
                currValue: newValue
            )
        )
    }
    
    @IBAction func decrement() {
        let newValue = value - 1
        
        if newValue < 0 {
            logs.append(
                ActionLog(
                    type: .belowZeroDecrement,
                    currValue: 0
                )
            )
            return
        }
        
        value = newValue
        logs.append(
            ActionLog(
                type: .decrement,
                currValue: newValue
            )
        )
    }
    @IBAction func reset() {
        value = 0
        logs.append(
            ActionLog(
                type: .reset,
                currValue: 0
            )
        )
    }
}

enum ActionLogType {
    case increment
    case decrement
    case belowZeroDecrement
    case reset
    
    var description: String {
        switch self {
        case .increment: return "значение изменено на +1"
        case .decrement: return "значение изменено на -1"
        case .reset: return "значение сброшено"
        case .belowZeroDecrement: return "попытка уменьшить значение счётчика ниже 0"
        }
    }
}

struct ActionLog {
    var type: ActionLogType
    var date: Date = Date()
    var currValue: Int
    
    var text: String {
        return "\(date.formatted()): \(type.description) Значение: (\(currValue))"
    }
}
