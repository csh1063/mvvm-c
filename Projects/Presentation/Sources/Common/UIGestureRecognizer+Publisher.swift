//
//  UIGestureRecognizer+Publisher.swift
//  Presentation
//
//  Created by sanghyeon on 11/19/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import UIKit
import Combine

extension UIGestureRecognizer {
    var eventPublisher: AnyPublisher<UIGestureRecognizer, Never> {
        GesturePublisher(gesture: self)
            .eraseToAnyPublisher()
    }
}

final class GesturePublisher: Publisher {
    typealias Output = UIGestureRecognizer
    typealias Failure = Never

    private let gesture: UIGestureRecognizer

    init(gesture: UIGestureRecognizer) {
        self.gesture = gesture
    }

    func receive<S>(subscriber: S) where S : Subscriber, Never == S.Failure, UIGestureRecognizer == S.Input {
        let subscription = GestureSubscription(subscriber: subscriber, gesture: gesture)
        subscriber.receive(subscription: subscription)
    }
}

final class GestureSubscription<S: Subscriber>: Subscription where S.Input == UIGestureRecognizer {
    private var subscriber: S?
    private weak var gesture: UIGestureRecognizer?

    init(subscriber: S, gesture: UIGestureRecognizer) {
        self.subscriber = subscriber
        self.gesture = gesture

        gesture.addTarget(self, action: #selector(handle))
    }

    func request(_ demand: Subscribers.Demand) {}

    func cancel() {
        subscriber = nil
    }

    @objc private func handle() {
        guard let gesture else { return }
        _ = subscriber?.receive(gesture)
    }
}
