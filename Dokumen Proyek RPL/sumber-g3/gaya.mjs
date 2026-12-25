// Disalin dari sumber-g2/gaya.mjs. Tambahan G3: opsi `utuh` (tabel tidak terpotong antarhalaman).
// Helper gaya dokumen mengikuti contoh-penulisan.pdf:
// Times New Roman 12, spasi 1,5, rata kiri-kanan, indentasi baris pertama 1,25 cm,
// judul bab di tengah tebal, tabel ber-header biru muda, "Tabel x.y" di atas, "Gambar x.y" di bawah.
import { readFileSync } from 'node:fs';
import {
  Paragraph, TextRun, HeadingLevel, AlignmentType, Table, TableRow, TableCell, WidthType,
  ShadingType, ImageRun, BorderStyle, VerticalAlign,
} from 'docx';

export const FONT = 'Times New Roman';
export const LEBAR_ISI = 8788; // DXA: A4 11906 − kiri 1701 − kanan 1417
export const BIRU = 'DEEAF6';

// Markah sebaris: **tebal**, *miring*, `kode`
export function runs(teks, dasar = {}) {
  if (Array.isArray(teks)) return teks;
  const bagian = String(teks).split(/(\*\*[^*]+\*\*|\*[^*]+\*|`[^`]+`)/g).filter(Boolean);
  return bagian.map((b) => {
    const d = Object.fromEntries(Object.entries(dasar).filter(([, v]) => v !== undefined));
    if (b.startsWith('**')) return new TextRun({ font: FONT, ...d, text: b.slice(2, -2), bold: true });
    if (b.startsWith('`')) return new TextRun({ ...d, text: b.slice(1, -1), font: 'Courier New', size: (d.size ?? 24) - 4 });
    if (b.startsWith('*')) return new TextRun({ font: FONT, ...d, text: b.slice(1, -1), italics: true });
    return new TextRun({ font: FONT, ...d, text: b });
  });
}

export function judulBab(romawi, judul) {
  return [new Paragraph({
    heading: HeadingLevel.HEADING_1, alignment: AlignmentType.CENTER, pageBreakBefore: true,
    spacing: { before: 0, after: 240, line: 360 },
    children: [new TextRun({ text: `BAB ${romawi}`, bold: true, font: FONT, size: 28 }),
      new TextRun({ text: judul.toUpperCase(), bold: true, font: FONT, size: 28, break: 1 })],
  })];
}
export function judulTanpaNomor(judul, pisahHalaman = true) {
  return new Paragraph({
    heading: HeadingLevel.HEADING_1, alignment: AlignmentType.CENTER, pageBreakBefore: pisahHalaman,
    spacing: { before: 0, after: 240, line: 360 },
    children: [new TextRun({ text: judul.toUpperCase(), bold: true, font: FONT, size: 28 })],
  });
}
export const subbab = (teks) => new Paragraph({ heading: HeadingLevel.HEADING_2, spacing: { before: 200, after: 80, line: 360 }, keepNext: true, children: runs(teks, { bold: true }) });
export const subsubbab = (teks) => new Paragraph({ heading: HeadingLevel.HEADING_3, spacing: { before: 120, after: 60, line: 360 }, keepNext: true, children: runs(teks, { bold: true }) });

export const paragraf = (teks, opsi = {}) => new Paragraph({
  alignment: AlignmentType.JUSTIFIED,
  indent: opsi.tanpaIndent ? undefined : { firstLine: 709 },
  spacing: { before: 0, after: opsi.after ?? 60, line: 360 },
  keepNext: opsi.keepNext,
  children: runs(teks),
});

// Daftar bernomor/berpoin manual (lebih stabil di Google Docs & LibreOffice).
export function daftar(item, bernomor = true) {
  return item.map((x, i) => new Paragraph({
    alignment: AlignmentType.JUSTIFIED,
    indent: { left: 567, hanging: 340 },
    spacing: { before: 0, after: 20, line: 360 },
    children: [new TextRun({ text: bernomor ? `${i + 1}.\t` : '•\t', font: FONT }), ...runs(x)],
    tabStops: [{ type: 'left', position: 567 }],
  }));
}

const garis = { style: BorderStyle.SINGLE, size: 4, color: '000000' };
const semuaGaris = { top: garis, bottom: garis, left: garis, right: garis };

function sel(isi, lebar, opsi = {}) {
  const ukuran = opsi.ukuran ?? 20;
  const baris = Array.isArray(isi) && !(isi[0] instanceof TextRun) ? isi : [isi];
  return new TableCell({
    width: { size: lebar, type: WidthType.DXA },
    borders: semuaGaris,
    shading: opsi.kepala ? { type: ShadingType.CLEAR, color: 'auto', fill: BIRU } : undefined,
    verticalAlign: opsi.kepala ? VerticalAlign.CENTER : VerticalAlign.TOP,
    margins: { top: 40, bottom: 40, left: 80, right: 80 },
    children: baris.map((b) => new Paragraph({
      alignment: opsi.kepala ? AlignmentType.CENTER : (opsi.rata ?? AlignmentType.LEFT),
      spacing: { before: 0, after: 0, line: 240 }, keepNext: opsi.utuh,
      children: runs(b, { size: ukuran, bold: opsi.kepala || undefined, font: opsi.mono ? 'Courier New' : FONT }),
    })),
  });
}

export function captionTabel(nomor, judul) {
  return new Paragraph({ alignment: AlignmentType.CENTER, keepNext: true, spacing: { before: 120, after: 60, line: 240 },
    children: [new TextRun({ text: `Tabel ${nomor} `, bold: true, font: FONT, size: 22 }), new TextRun({ text: judul, font: FONT, size: 22 })] });
}

// kepala: string[]; baris: (string|string[])[][]; lebar: pecahan (jumlah = 1)
export function tabel(nomor, judul, kepala, baris, lebar, opsi = {}) {
  const dxa = lebar.map((f) => Math.round(f * LEBAR_ISI));
  dxa[dxa.length - 1] = LEBAR_ISI - dxa.slice(0, -1).reduce((a, b) => a + b, 0);
  const t = new Table({
    width: { size: LEBAR_ISI, type: WidthType.DXA },
    columnWidths: dxa,
    rows: [
      ...(kepala ? [new TableRow({ tableHeader: true, cantSplit: true, children: kepala.map((k, i) => sel(k, dxa[i], { kepala: true, ukuran: opsi.ukuran, utuh: opsi.utuh })) })] : []),
      ...baris.map((b, n) => new TableRow({ cantSplit: opsi.bolehPecah ? false : true, children: b.map((isi, i) => sel(isi, dxa[i], { utuh: opsi.utuh && n < baris.length - 1, ukuran: opsi.ukuran, mono: opsi.monoKolom?.includes(i), rata: opsi.rata })) })),
    ],
  });
  const hasil = [];
  if (nomor) hasil.push(captionTabel(nomor, judul));
  hasil.push(t);
  if (!opsi.tanpaSpasi) hasil.push(new Paragraph({ spacing: { before: 0, after: 0, line: 200 }, children: [new TextRun({ text: '', size: 8 })] }));
  return hasil;
}

// Tabel dua kolom tanpa header, kolom kiri berlatar biru (untuk templat REQ/PSPEC).
export function tabelLabel(baris, opsi = {}) {
  const kiri = Math.round((opsi.kiri ?? 0.2) * LEBAR_ISI);
  const kanan = LEBAR_ISI - kiri;
  return [new Table({
    width: { size: LEBAR_ISI, type: WidthType.DXA },
    columnWidths: [kiri, kanan],
    rows: baris.map(([l, isi], n) => new TableRow({ cantSplit: true, children: [
      new TableCell({ width: { size: kiri, type: WidthType.DXA }, borders: semuaGaris, shading: { type: ShadingType.CLEAR, color: 'auto', fill: BIRU }, margins: { top: 30, bottom: 30, left: 80, right: 80 },
        children: [new Paragraph({ spacing: { before: 0, after: 0, line: 240 }, keepNext: opsi.utuh && n < baris.length - 1, children: runs(l, { size: opsi.ukuran ?? 19, bold: true }) })] }),
      sel(isi, kanan, { ukuran: opsi.ukuran ?? 19, utuh: opsi.utuh && n < baris.length - 1 }),
    ] })),
  }), ...(opsi.tanpaSpasi ? [] : [new Paragraph({ spacing: { before: 0, after: 0, line: 160 }, children: [new TextRun({ text: '', size: 8 })] })])];
}

function ukuranPng(path) {
  const b = readFileSync(path);
  return { w: b.readUInt32BE(16), h: b.readUInt32BE(20) };
}

// Beberapa gambar berdampingan dalam tabel tanpa garis; item: [png, nomor, judul].
export function gambarGrid(item, lebarCm) {
  const kol = Math.round(LEBAR_ISI / item.length);
  const tanpa = { style: BorderStyle.NONE, size: 0, color: 'FFFFFF' };
  return [new Table({
    width: { size: LEBAR_ISI, type: WidthType.DXA }, columnWidths: item.map(() => kol),
    rows: [new TableRow({ cantSplit: true, children: item.map(([path, nomor, judul]) => {
      const { w, h } = ukuranPng(path);
      const lebarPx = lebarCm * 37.8;
      return new TableCell({ width: { size: kol, type: WidthType.DXA }, borders: { top: tanpa, bottom: tanpa, left: tanpa, right: tanpa },
        children: [
          new Paragraph({ alignment: AlignmentType.CENTER, children: [new ImageRun({ type: 'png', data: readFileSync(path), transformation: { width: Math.round(lebarPx), height: Math.round((lebarPx * h) / w) } })] }),
          new Paragraph({ alignment: AlignmentType.CENTER, spacing: { before: 40, after: 60, line: 240 },
            children: [new TextRun({ text: `Gambar ${nomor} `, bold: true, font: FONT, size: 22 }), new TextRun({ text: judul, font: FONT, size: 22 })] }),
        ] });
    }) })],
  })];
}

// lebarCm: lebar tampil; tinggi dibatasi maksTinggiCm.
export function gambar(path, nomor, judul, bacaannya, lebarCm = 15.5, maksTinggiCm = 20, opsi = {}) {
  const { w, h } = ukuranPng(path);
  let lebarPx = lebarCm * 37.8; // 96 dpi
  let tinggiPx = (lebarPx * h) / w;
  if (tinggiPx > maksTinggiCm * 37.8) { tinggiPx = maksTinggiCm * 37.8; lebarPx = (tinggiPx * w) / h; }
  return [
    new Paragraph({ alignment: AlignmentType.CENTER, keepNext: true, pageBreakBefore: !!opsi.pisah, spacing: { before: opsi.pisah ? 0 : 120, after: 40 },
      children: [new ImageRun({ type: 'png', data: readFileSync(path), transformation: { width: Math.round(lebarPx), height: Math.round(tinggiPx) } })] }),
    new Paragraph({ alignment: AlignmentType.CENTER, keepNext: !!bacaannya, spacing: { before: 0, after: 60, line: 240 },
      children: [new TextRun({ text: `Gambar ${nomor} `, bold: true, font: FONT, size: 22 }), new TextRun({ text: judul, font: FONT, size: 22 })] }),
    ...(Array.isArray(bacaannya) ? [paragraf(`**Pertanyaan yang dijawab:** ${bacaannya[0]} **Bacaannya:** ${bacaannya[1]}`)] : bacaannya ? [paragraf(`**Bacaannya:** ${bacaannya}`)] : []),
  ];
}

// Tabel tanpa garis (sampul, daftar isi): baris = [kiri, kanan], lebar dalam DXA.
export function tabelPolos(baris, lebar, ukuran = 22, rata = [AlignmentType.LEFT, AlignmentType.LEFT]) {
  const tanpa = { style: BorderStyle.NONE, size: 0, color: 'FFFFFF' };
  const total = lebar.reduce((a, b) => a + b, 0);
  return new Table({
    width: { size: total, type: WidthType.DXA }, columnWidths: lebar, alignment: AlignmentType.CENTER,
    borders: { top: tanpa, bottom: tanpa, left: tanpa, right: tanpa, insideHorizontal: tanpa, insideVertical: tanpa },
    rows: baris.map((b) => new TableRow({ children: b.map((isi, i) => new TableCell({
      width: { size: lebar[i], type: WidthType.DXA }, borders: { top: tanpa, bottom: tanpa, left: tanpa, right: tanpa },
      margins: { top: 0, bottom: 0, left: 40, right: 40 },
      children: [new Paragraph({ alignment: rata[i], spacing: { before: 0, after: 0, line: 300 }, children: runs(isi, { size: ukuran }) })],
    })) })),
  });
}
