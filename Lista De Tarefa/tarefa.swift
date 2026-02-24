//
//  tarefa.swift
//  Lista De Tarefa
//
//  Created by Maelyson Machado Pinheiro on 22/02/26.
//
import Foundation

struct Tarefa: Identifiable, Codable {
    var id: UUID
    var inicial: String
    var concluida: Bool
    
    init(id: UUID = UUID(), inicial: String, concluida: Bool = false) {
        self.id = id
        self.inicial = inicial
        self.concluida = concluida
    }
}
