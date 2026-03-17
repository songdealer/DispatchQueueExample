//
//  CacheStore.swift
//  DispatchQueueExample
//
//  Created by user on 3/17/26.
//

import Foundation

// Concurrent
final class CacheStore<K: Hashable, V> {
    
    private var storage: [K: V] = [:] // Dictionary는 thread-safe가 아님. set할 때 resize하면서 이전 메모리를 날림.
    private let queue = DispatchQueue(label: "cache.queue", attributes: .concurrent)

    func value(for key: K) -> V? {
        queue.sync {
            return storage[key]
        }
    }

    func set(_ value: V, for key: K) {
        queue.async(flags: .barrier) { [weak self] in // barrier은 일시적으로 동기화 포인트를 만듦. 이 코드가 실행되기 전까지의 queue에서의 작업을 다 끝내고, 아래의 코드가 실행되고, 그다음 queue에 쌓인 것들을 실행한다.
            self?.storage[key] = value
        }
    }
}
