// Mengukur lebar teks (pt) dalam Times New Roman 11 pt untuk titik-titik daftar isi.
// Pakai: swift alat/lebar-teks.swift daftar-isi.json > lebar-toc.json
import Foundation
import AppKit
let data = try! Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[1]))
let entri = try! JSONSerialization.jsonObject(with: data) as! [[String: Any]]
let biasa = NSFont(name: "Times New Roman", size: 11)!
let tebal = NSFont(name: "TimesNewRomanPS-BoldMT", size: 11)!
func lebar(_ s: String, _ f: NSFont) -> Double { Double((s as NSString).size(withAttributes: [.font: f]).width) }
var hasil: [String: Any] = ["titik": lebar(".", biasa), "titikTebal": lebar(".", tebal), "spasi": lebar(" ", biasa), "em": lebar("\u{2003}", biasa)]
var teks: [String: Double] = [:]
for e in entri {
  let t = e["teks"] as! String
  teks[t] = lebar(t, (e["level"] as! Int) == 1 ? tebal : biasa)
}
hasil["teks"] = teks
FileHandle.standardOutput.write(try! JSONSerialization.data(withJSONObject: hasil))
