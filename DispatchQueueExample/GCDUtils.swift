//
//  GCDUtils.swift
//  DispatchQueueExample
//
//  Created by user on 3/17/26.
//

import Foundation

/// - serial: Queue에서 작업을 순차적으로 GCD Scheduler에게 넘긴다.
/// - concurrent: Queue에서 작업을 병렬적으로 GCD Scheduler에게 넘긴다.

/// - sync: 호출한 스레드를 sync 내의 코드 블럭을 Queue에 넘기고 끝날 때까지 통제권을 block한다.
/// - async: 호출한 스레드에서 async 내의 코드 블럭을 Queue에 넘기고 호출한 스레드의 통제권을 넘긴다.


/// - qos: User-interactive   => 즉시 끝내야만 하는 작업, 우선순위 최상
/// - qos: User-initiated       => UI에 필요한 비동기 작업, 우선순위 상
/// - qos: Default                 =>
/// - qos: Utility                   => 오랜시간 작동하는 작업, 우선순위 하
/// - qos: Background         => 시간에 구애받지 않는 작업, 우선순위 최하

final class GCDUtils {
    
    private let serialQueue: DispatchQueue = DispatchQueue(label: "SerialQueue")
    private let concurrentQueue: DispatchQueue = DispatchQueue(label: "ConcurrentQueue", attributes: .concurrent)
    
    func workInSerialSync(task: @escaping () -> Void) {
        serialQueue.sync {
            task()
        }
    }
    func workInSerialAsync(task: @escaping () -> Void) {
        serialQueue.async {
            task()
        }
    }
    
    func workInConcurrentSync(task: @escaping () -> Void) {
        concurrentQueue.sync {
            task()
        }
    }
    
    func workInConcurrentAsync(task: @escaping () -> Void) {
        concurrentQueue.async {
            task()
        }
    }
}
