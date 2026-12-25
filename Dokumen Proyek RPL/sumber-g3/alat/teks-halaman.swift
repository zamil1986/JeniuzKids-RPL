// Mencetak teks setiap halaman PDF sebagai JSON array. Pakai: swift alat/teks-halaman.swift berkas.pdf > halaman-teks.json
import Foundation
import PDFKit
let doc = PDFDocument(url: URL(fileURLWithPath: CommandLine.arguments[1]))!
var arr: [String] = []
for i in 0..<doc.pageCount { arr.append(doc.page(at: i)?.string ?? "") }
let data = try! JSONSerialization.data(withJSONObject: arr)
FileHandle.standardOutput.write(data)
