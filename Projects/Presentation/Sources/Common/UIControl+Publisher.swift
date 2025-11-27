//
//  UIControl+Publisher.swift
//  Presentation
//
//  Created by sanghyeon on 11/19/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import UIKit
import Combine
import Foundation

//// MARK: - UIControlPublisher
//struct UIControlPublisher<Control: UIControl>: Publisher {
//    typealias Output = Control
//    typealias Failure = Never
//    
//    private let control: Control
//    private let events: UIControl.Event
//    
//    init(control: Control, events: UIControl.Event) {
//        self.control = control
//        self.events = events
//    }
//    
//    func receive<S>(subscriber: S) where S: Subscriber, S.Input == Control, S.Failure == Never {
//        let subscription = UIControlSubscription(subscriber: subscriber, control: control, event: events)
//        subscriber.receive(subscription: subscription)
//    }
//}
//
//// MARK: - UIControlSubscription
//final class UIControlSubscription<S: Subscriber, Control: UIControl>: Subscription where S.Input == Control {
//    private var subscriber: S?
//    private weak var control: Control?
//    
//    init(subscriber: S, control: Control, event: UIControl.Event) {
//        self.subscriber = subscriber
//        self.control = control
//        control.addTarget(self, action: #selector(eventHandler), for: event)
//    }
//    
//    func request(_ demand: Subscribers.Demand) {
//        // push 기반 이벤트라 구현 필요 없음
//    }
//    
//    func cancel() {
//        subscriber = nil
//    }
//    
//    @objc private func eventHandler() {
//        guard let control = control else { return }
//        _ = subscriber?.receive(control)
//    }
//}
//
//// MARK: - UIControl Extension (사용 편의)
//extension UIControl {
//    func publisher(for events: UIControl.Event) -> UIControlPublisher<Self> {
//        UIControlPublisher(control: self, events: events)
//    }
//}
extension UIControl {
    func publisher<Control: UIControl>(for events: UIControl.Event) -> UIControlPublisher<Control> {
        UIControlPublisher(control: self as! Control, events: events)
    }
        
    struct UIControlPublisher<Control: UIControl>: Publisher {
        typealias Output = Control
        typealias Failure = Never
        
        let control: Control
        let events: UIControl.Event
        
        func receive<S>(subscriber: S) where S: Subscriber, S.Input == Control, S.Failure == Never {
            let subscription = UIControlSubscription(subscriber: subscriber, control: control, event: events)
            subscriber.receive(subscription: subscription)
        }
    }
    
    private class UIControlSubscription<S: Subscriber, Control: UIControl>: Subscription where S.Input == Control, S.Failure == Never {
        private var subscriber: S?
        private weak var control: Control?
        private let events: UIControl.Event
        
        init(subscriber: S, control: Control, event: UIControl.Event) {
            self.subscriber = subscriber
            self.control = control
            self.events = event
            control.addTarget(self, action: #selector(eventDidOccur), for: event)
        }
        
        func request(_ demand: Subscribers.Demand) {}
        
        func cancel() {
            guard let control = control else { return }
            control.removeTarget(self, action: #selector(eventDidOccur), for: events)
            subscriber = nil
        }
        
        @objc private func eventDidOccur() {
            guard let control = control else { return }
            _ = subscriber?.receive(control)
        }
    }
}
