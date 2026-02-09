//
//  SecondViewController.swift
//  Homework Delegate
//
//  Created by Павел Гарбацевич on 8.02.26.
//

import UIKit

protocol SecondViewControllerDelegate: AnyObject {
    func didEnterData(name: String, surname: String, email: String)
}

class SecondViewController: UIViewController {
    
    weak var delegate: SecondViewControllerDelegate?
    
    private let textField1 = UITextField()
    private let textField2 = UITextField()
    private let textField3 = UITextField()
    private let button = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupSubViews()
        setupConstraints()
    }
    
    private func setupSubViews() {
        view.backgroundColor = .green
        
        textField1.translatesAutoresizingMaskIntoConstraints = false
        textField1.placeholder = "Enter your name"
        textField1.borderStyle = .roundedRect
        view.addSubview(textField1)
        
        textField2.translatesAutoresizingMaskIntoConstraints = false
        textField2.placeholder = "Enter your surname"
        textField2.borderStyle = .roundedRect
        view.addSubview(textField2)
        
        textField3.translatesAutoresizingMaskIntoConstraints = false
        textField3.placeholder = "Enter your e-mail"
        textField3.borderStyle = .roundedRect
        view.addSubview(textField3)
        
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Save me", for: .normal)
        button.tintColor = .black
        button.backgroundColor = .white
        button.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        button.layer.cornerRadius = 15
        view.addSubview(button)
        button.addTarget(self, action: #selector(buttonBack), for: .touchUpInside)
    }
    
    @objc private func buttonBack() {
        delegate?.didEnterData(name: "\(textField1.text ?? "no name")", surname: "\(textField2.text ?? "no surname")", email: "\(textField3.text ?? "no email")")
        navigationController?.popViewController(animated: true)
    }
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            
            textField1.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            textField1.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            textField1.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            textField1.widthAnchor.constraint(equalToConstant: 200),
            textField1.heightAnchor.constraint(equalToConstant: 50),
            
            textField2.topAnchor.constraint(equalTo: textField1.bottomAnchor, constant: 20),
            textField2.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            textField2.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            textField2.widthAnchor.constraint(equalToConstant: 200),
            textField2.heightAnchor.constraint(equalToConstant: 50),
            
            
            textField3.topAnchor.constraint(equalTo: textField2.bottomAnchor, constant: 20),
            textField3.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            textField3.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            textField3.widthAnchor.constraint(equalToConstant: 200),
            textField3.heightAnchor.constraint(equalToConstant: 50),
            
            button.widthAnchor.constraint(equalToConstant: 200),
            button.heightAnchor.constraint(equalToConstant: 50),
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
    }
}
