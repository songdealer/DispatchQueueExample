//
//  LogManager.swift
//  DispatchQueueExample
//
//  Created by user on 3/17/26.
//

import Foundation

// Serial
final class LogManager { // 로컬로 logs에 log 데이터를 순차적으로 쌓아야할 때
    private let queue = DispatchQueue(label: "log.queue")
    private var logs: [String] = []
    
    func append(_ log: String) {
        // Queue에 순차적으로 task를 넣고, 다음 코드를 실행하지않고 work가 끝날 때 까지 기다린다.
        // async로 하면, 내부 코드 블럭에서 enqueue 시점이 언제 일 지 모르기 때문에 allLogs와의 시점 일관성을 위해 sync로 처리
        // append와 allLogs가 서로 다른 스레드에서 실행할 경우에는 async로 해도 결과는 비슷하다고 생각됨(결국엔 내부 코드 블럭이 언제 실행 될 지 모르니까)
        
        queue.sync {
            logs.append(log)
            print("logs: \(logs)")
        }
        
        // sync와 async 차이는 여기!
        // 내부 코드 블럭을 queue에게 던지고 바로 오느냐(통제권 바로 리턴) -> async , queue에게 던지고 코드 실행 뒤에 오느냐(통제권 대기) -> sync
    }
    
    func allLogs() -> [String] {
        queue.sync {
            logs
        }
    }
}
