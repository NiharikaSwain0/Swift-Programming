//
//  DataModel.swift
//  Navigation
//
//  Created by Niharika Swain on 04/12/26.
//

import Foundation

struct Note: Identifiable{
    var title: String
    var subtitle:String
    var description: String
    var id:String{ title + subtitle + description}
    static var sampleNotes=[Note(title: "title1", subtitle: "subtitle 1", description: "description 1"),
                            Note(title: "title2", subtitle: "subtitle 2", description: "description 2"),
                            Note(title: "title3", subtitle: "subtitle 3", description: "description 3"),
                            Note(title: "title4", subtitle: "subtitle 4", description: "description 4")]
}
