import Foundation

enum SeedData {
    static let buildings: [Building] = [
        .init(id: 1, name: "Cursor",   baseCost: 50,    cpm: 0.2,  owned: 0),
        .init(id: 2, name: "Mina",     baseCost: 750,   cpm: 3.0,  owned: 0),
        .init(id: 3, name: "Fábrica",  baseCost: 1250,  cpm: 6.0,  owned: 0),
        .init(id: 4, name: "Templo",   baseCost: 8760,  cpm: 25.0, owned: 0),
        .init(id: 5, name: "Granja",   baseCost: 21650, cpm: 60.0, owned: 0),
        .init(id: 6, name: "Banco",    baseCost: 67890, cpm: 180.0, owned: 0)
    ]
    
    // Logros (puedes ajustar textos/umbrales a gusto)
    static let achievements: [Achievement] = [
        .init(id: 1,  title: "Cookie Chase 1",      detail: "Acumula 1.000 cookies.",            kind: .totalCookies(1_000)),
        .init(id: 2,  title: "Cookie Chase 2",       detail: "Acumula 10.000 cookies.",           kind: .totalCookies(10_000)),
        .init(id: 3,  title: "Cookie Chase 3", detail: "Acumula 100.000 cookies.",          kind: .totalCookies(100_000)),

        .init(id: 4,  title: "Consistency 1",         detail: "Completa 5 sesiones.",              kind: .sessionsCompleted(5)),
        .init(id: 5,  title: "Consistency 2",             detail: "Completa 25 sesiones.",             kind: .sessionsCompleted(25)),
        .init(id: 6,  title: "Consistency 3",         detail: "Completa 100 sesiones.",            kind: .sessionsCompleted(100)),

        .init(id: 7,  title: "Dedication 1",    detail: "Logra una sesión de 60 minutos.",   kind: .longestSessionMinutes(60)),
        .init(id: 8,  title: "Dedication 2",    detail: "Logra una sesión de 120 minutos.",  kind: .longestSessionMinutes(120)),
        .init(id: 9,  title: "Dedication 3",  detail: "Logra una sesión de 180 minutos.",  kind: .longestSessionMinutes(180))
    ]

    // 10 y 10 (igual que Android)
    static let tips: [Tip] = {
        let conc = [
            "Respira 4-7-8 por 1 min antes de empezar.",
            "Silencia notificaciones del móvil en el bloque.",
            "Técnica Pomodoro: 25/5 durante 4 ciclos.",
            "Escribe una meta clara para el bloque.",
            "Agrupa tareas similares para menos cambio de contexto.",
            "Modo avión si no necesitas Internet.",
            "Oculta apps o marcadores distractores.",
            "Una sola pestaña del navegador.",
            "Checklist de micro-tareas (máx. 5 al inicio).",
            "Revisión al final, no durante."
        ]
        let time = [
            "Planifica 3 tareas clave para hoy.",
            "Bloques de calendario para tareas profundas.",
            "Regla de los 2 minutos: hazlo al instante.",
            "Batching de correos 2-3 veces al día.",
            "Matriz de Eisenhower para priorizar.",
            "Programa descansos activos breves.",
            "Revisa mañana hoy: 3′ al cierre del día.",
            "Pon límite de tiempo a cada tarea.",
            "Aplica 80/20: identifica el 20% crítico.",
            "Cierre de día: reflexión de 5 minutos."
        ]
        
        
        let thresholds: [Int64] = [0,0,1_000,5_000,10_000,50_000,100_000,250_000,500_000,1_000_000]
        var id = 1
        var out: [Tip] = []
        for i in 0..<10 { out.append(.init(id: id, category: .concentration, text: conc[i], thresholdCookies: thresholds[i])); id += 1 }
        for i in 0..<10 { out.append(.init(id: id, category: .time,           text: time[i], thresholdCookies: thresholds[i])); id += 1 }
        return out
    }()
}
