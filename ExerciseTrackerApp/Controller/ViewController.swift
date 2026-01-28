//
//  ViewController.swift
//  ExerciseTrackerApp
//
//  Created by Parthiv Ganguly on 1/28/26.
//

import UIKit

class ViewController: UIViewController {
    
    // MARK: Properties
    
    var blueView: UIView?
    var walkButton: UIButton?
    var runButton: UIButton?
    var sleepButton: UIButton?

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpHomeScreen()
    }
    
    // MARK: Set Up Home Screen
    
    func setUpHomeScreen() {
        blueView = UIView()
        blueView?.backgroundColor = .systemBlue
        blueView?.translatesAutoresizingMaskIntoConstraints = false
        
        runButton = UIButton()
        runButton?.backgroundColor = .orange
        runButton?.titleLabel?.textColor = .white
        runButton?.setTitle("Run", for: .normal)
        runButton?.translatesAutoresizingMaskIntoConstraints = false
        
        walkButton = UIButton()
        walkButton?.backgroundColor = .orange
        walkButton?.titleLabel?.textColor = .white
        walkButton?.setTitle("Walk", for: .normal)
        walkButton?.translatesAutoresizingMaskIntoConstraints = false
        
        sleepButton = UIButton()
        sleepButton?.backgroundColor = .orange
        sleepButton?.titleLabel?.textColor = .white
        sleepButton?.setTitle("Sleep", for: .normal)
        sleepButton?.translatesAutoresizingMaskIntoConstraints = false
        
        if let blueView = blueView, let runButton = runButton, let walkButton = walkButton, let sleepButton = sleepButton {
            view.addSubview(blueView)
            
            NSLayoutConstraint.activate([
                blueView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
                blueView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                blueView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                blueView.heightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.heightAnchor, multiplier: 0.33)
            ])
            
            view.addSubview(runButton)
            
            NSLayoutConstraint.activate([
                runButton.topAnchor.constraint(equalTo: blueView.bottomAnchor, constant: 10),
                runButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                runButton.widthAnchor.constraint(equalToConstant: ConstraintConstants.buttonWidth.rawValue)
            ])
            
            view.addSubview(walkButton)
            
            NSLayoutConstraint.activate([
                walkButton.topAnchor.constraint(equalTo: blueView.bottomAnchor, constant: 10),
                walkButton.trailingAnchor.constraint(equalTo: runButton.leadingAnchor, constant: -10),
                walkButton.widthAnchor.constraint(equalToConstant: ConstraintConstants.buttonWidth.rawValue)
            ])
            
            view.addSubview(sleepButton)
            
            NSLayoutConstraint.activate([
                sleepButton.topAnchor.constraint(equalTo: blueView.bottomAnchor, constant: 10),
                sleepButton.leadingAnchor.constraint(equalTo: runButton.trailingAnchor, constant: 10),
                sleepButton.widthAnchor.constraint(equalToConstant: ConstraintConstants.buttonWidth.rawValue)
            ])
        }
    }
}

