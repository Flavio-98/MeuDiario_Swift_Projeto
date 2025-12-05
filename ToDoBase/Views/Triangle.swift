//
//  Triangle.swift
//  ToDoBase
//
//  Created by Diego Saragoza Da Silva on 01/12/25.
//

import SwiftUI

// From: https://www.hackingwithswift.com/books/ios-swiftui/paths-vs-shapes-in-swiftui
struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()

        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.minY))

        return path
    }
}
