//
//  ContentView.swift
//  Lista De Tarefa
//
//  Created by Maelyson Machado Pinheiro on 22/02/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var inicial = ""
    @AppStorage("todolist") private var tarefasData: Data = Data()
    @State private var tarefas: [Tarefa] = []
    
    var body: some View {
        List {
            Text("Tarefas Pendentes: \(tarefas.filter { !$0.concluida }.count)")
            TextField("Digite a Tarefa", text: $inicial)
                .padding(5)
            
            Button("Registrar") {
                registrar()
            }
            .disabled(inicial.isEmpty)
            
            ForEach($tarefas) { $item in
                HStack {
                    Button {
                        item.concluida.toggle()
                        salvar()
                    } label: {
                        Image(systemName: item.concluida ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(item.concluida ? .green : .gray)
                    }
                    
                    Text(item.inicial)
                        .strikethrough(item.concluida)
                        .foregroundColor(item.concluida ? .gray : .primary)
                }
            }
            .onDelete(perform: deletar)
            
            if tarefas.isEmpty {
                Text("Nenhuma Tarefa Registrada")
            }
        }
        .onAppear {
            carregar()
        }
    }
    
    // MARK: - Funções
    
    func registrar() {
        tarefas.append(Tarefa(inicial: inicial))
        inicial = ""
        salvar()
    }
    
    func deletar(at offsets: IndexSet) {
        tarefas.remove(atOffsets: offsets)
        salvar()
    }
    
    func salvar() {
        do {
            let encoded = try JSONEncoder().encode(tarefas)
            tarefasData = encoded
        } catch {
            print("Erro ao salvar: \(error)")
        }
    }
    
    func carregar() {
        guard !tarefasData.isEmpty else { return }
        
        do {
            tarefas = try JSONDecoder().decode([Tarefa].self, from: tarefasData)
        } catch {
            print("Erro ao carregar: \(error)")
        }
    }
}
#Preview {
    ContentView()
}
