//
//  ViewController.swift
//  DispatchQueueExample
//
//  Created by user on 3/16/26.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        serialSyncExample()
        concurrentSyncAsyncExample()
        // Do any additional setup after loading the view.
    }
    
    func serialSyncExample() {
        let workerQueue = DispatchQueue(label: "worker")
        
        let logManager = LogManager()
        let logList = ["a", "b", "c", "d", "e"]
        
        for log in logList {
            workerQueue.async { // 멀티스레드 환경에서 logList 순서로 logManager에 데이터를 추가한다고 가정
                logManager.append(log)
                let all = logManager.allLogs()
                
                print("all: \(all)")
            }
        }
        
    }
    
    func concurrentSyncAsyncExample() {
        let workerQueue = DispatchQueue(label: "worker", attributes: .concurrent)
        
        let cacheStore = CacheStore<String, String>()
        let kvList = ["a", "b", "c", "d", "e"]
        
        for kv in kvList {
            workerQueue.async { // 멀티스레드 환경에서 kvList의 원소들을 하나씩(순서 상관없이) 캐시에 저장한다고 가정
                cacheStore.set(kv, for: kv) // concurrent async
                let value = cacheStore.value(for: kv) // concurrent sync
                
                print("value: \(value)")
            }
        }
    }
    
}
