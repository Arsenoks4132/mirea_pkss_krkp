// Из папки report: typst compile --root ../.. main.typ main.pdf
// Рисунки 1.3 и 1.4 — экспорт из diagrams/geoservice.rsf в Ramus.
// Первый лист сохраняйте в artifacts/context.png, второй — в artifacts/functions.png.
// SVG уже подготовлены. Для повторной генерации SVG и diagrams/models.drawio
// из исходников tools/ запустите python3 -B tools/figures.py.
// Правки в diagrams.net сохраняйте отдельно от вновь генерируемого файла.
// Только пересчёт контрольных примеров: python3 tools/example.py.

#import "/base/template.typ": report
#import "/base/const.typ": outline-indent
#import "content/parts.typ": head
#set document(title: "Проектирование клиент-серверной системы геоинформационного сервиса с маршрутизацией и зонами обслуживания", author: "Данов Арсений Иванович")
#show: report

#include "content/00-title.typ"
#include "content/01-abstract.typ"
#head(contents: false)[СОДЕРЖАНИЕ] // оглавление не включает само себя
#outline(title: none, indent: outline-indent, depth: 2)
#include "content/06-glossary.typ"
#include "content/02-intro.typ"
#include "content/coursework/concept.typ"
#include "content/coursework/logic.typ"
#include "content/05-conclusion.typ"
#include "content/07-sources.typ"
