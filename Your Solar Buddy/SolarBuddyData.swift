//
//  File.swift
//  Your Solar Buddy
//
//  Created by Baziq100 on 20/02/2025.
//

import Foundation

protocol DropDownItems {
    var name: String { get }
    var value: Int { get }
}

struct SolarSystemInfo: Codable {
    
    let houseNo: String
    let houseAddress: String
    let onGridSystemType: Bool
    let hybridSystemType: Bool
    let inverterType: String
    let solarPanelType: String
    let numberOfSolarPanels: Int
    let frameType: String
    let netMetering: Bool
    let fireProtector: Bool
    let surgeProtector: Bool
    let waterProofPiping: Bool
    let discount: Double
    
}

struct Inverter: DropDownItems {
    let name: String
    let value: Int
    
    static let allInverters: [Inverter] = [
        Inverter(name: "Homage - 100", value: 20),
        Inverter(name: "Homage - 300", value: 20),
        Inverter(name: "Inverex - 300", value: 30),
        Inverter(name: "Inverex - 600", value: 30)
    ]
}

struct SolarPanel: DropDownItems {
    let name: String
    let value: Int
    
    static let allSolarPanels: [SolarPanel] = [
        SolarPanel(name: "Homage - 1200", value: 200),
        SolarPanel(name: "Inverex - 300", value: 300)
    ]
}

struct FrameType: DropDownItems {
    let name: String
    let value: Int
    
    static let allFrameTypes: [FrameType] = [
        FrameType(name: "Aluminium Frame - Steel Bolts (For 1 Panel)", value: 200),
        FrameType(name: "Aluminium Frame - Steel Bolts (For 2 - 5  Panels)", value: 300),
        FrameType(name: "Aluminium Frame - Steel Bolts (For 6 - 10  Panels)", value: 500),
        FrameType(name: "Aluminium Frame - Steel Bolts (For 10 - 20  Panels)", value: 300)
    ]
}
