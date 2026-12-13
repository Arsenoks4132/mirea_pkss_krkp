#import "parts.typ": head, list-sources
#head[СПИСОК ИСПОЛЬЗОВАННЫХ ИСТОЧНИКОВ]

// Печатные документы с активными заглавиями. У сетевых ресурсов
// отдельно указаны адрес и дата. У статей – DOI и дата публикации.
#let url(s) = link(s, s)
#let web(title, site, address) = [#title. – Текст : электронный #"//" #site. – URL: #url(address) (дата обращения: 13.12.2026).]
#let article(title, by, doi, journal, data, address, date) = [#title / #by. – DOI~#box(link("https://doi.org/"+doi,doi)). – Текст : электронный #"//" #journal. – #data – URL: #url(address). – Дата публикации: #date.]
#let refs = (
  tatit: article([Tatit, P. Navigating the Maps: Euclidean vs. Road Network Distances in Spatial Queries],
    [P.~Tatit, K.~Adhinugraha, D.~Taniar], "10.3390/a17010029",
    [Algorithms], [#(2024). – Vol.~17, no.~1. – Art.~29.],
    "https://www.mdpi.com/1999-4893/17/1/29", "10.01.2024"),
  grujic: article([Grujic, Z. Optimal Routing in Urban Road Networks: A Graph-Based Approach Using Dijkstra’s Algorithm],
    [Z.~Grujic, B.~Grujic], "10.3390/app15084162",
    [Applied Sciences], [#(2025). – Vol.~15, no.~8. – Art.~4162.],
    "https://www.mdpi.com/2076-3417/15/8/4162", "10.04.2025"),
  zhao: article([Zhao, Y. Isochrone-Based Accessibility Analysis of Pre-Hospital Emergency Medical Facilities: A Case Study of Central Districts of Beijing],
    [Y.~Zhao, Y.~Zhou], "10.3390/ijgi13080288",
    [ISPRS International Journal of Geo-Information], [#(2024). – Vol.~13, no.~8. – Art.~288.],
    "https://www.mdpi.com/2220-9964/13/8/288", "16.08.2024"),
  law149: web([Об информации, информационных технологиях и о защите информации : Федеральный закон от 27 июля 2006~г. №~#box[149-ФЗ]], [КонсультантПлюс],
    "https://www.consultant.ru/document/cons_doc_LAW_61798/"),
  law152: web([О персональных данных : Федеральный закон от 27 июля 2006~г. №~#box[152-ФЗ]], [КонсультантПлюс],
    "https://www.consultant.ru/document/cons_doc_LAW_61801/"),
  tz: [#link("https://www.swrit.ru/doc/gost34/34.602-2020.pdf")[ГОСТ 34.602–2020. Информационные технологии. Комплекс стандартов на автоматизированные системы. Техническое задание на создание автоматизированной системы] : межгосударственный стандарт : дата введения 2022-01-01. – Москва : Российский институт стандартизации, 2021. – 8~с. – Текст : непосредственный.],
  alg: [#link("https://portal.tpu.ru/SHARED/k/KIM/StudyWork/Standards/19.701-90_0.pdf")[ГОСТ 19.701–90 (ИСО 5807–85). Единая система программной документации. Схемы алгоритмов, программ, данных и систем. Условные обозначения и правила выполнения] : дата введения 1992-01-01. – Москва : Издательство стандартов, 1991. – 26~с. – Текст : непосредственный.],
  report: [#link("https://search.rsl.ru/ru/record/01009489409")[ГОСТ 7.32–2017. Система стандартов по информации, библиотечному и издательскому делу. Отчёт о научно-исследовательской работе. Структура и правила оформления] : межгосударственный стандарт : дата введения 2018-07-01. – Москва : Стандартинформ, 2017. – IV, 27~с. – Текст : непосредственный.],
  bib: [#link("https://lib.bgarf.ru/upload/docs/GOST_R_7.0.100-2018.pdf")[ГОСТ Р 7.0.100–2018. Система стандартов по информации, библиотечному и издательскому делу. Библиографическая запись. Библиографическое описание. Общие требования и правила составления] : национальный стандарт Российской Федерации : дата введения 2019-07-01. – Москва : Стандартинформ, 2018. – IV, 65~с. – Текст : непосредственный.],
  dgpath: web([Routing API. Обзор],[2ГИС : документация],
    "https://docs.2gis.com/api/navigation/routing/overview"),
  dgiso: web([Isochrone API. Обзор],[2ГИС : документация],
    "https://docs.2gis.com/api/navigation/isochrone/overview"),
  yapath: web([API Получение деталей маршрута. Формат ответа],[API Яндекс Карт : документация],
    "https://yandex.ru/maps-api/docs/router-api/response.html"),
  yaiso: web([Isochrone API. Формат ответа],[API Яндекс Карт : документация],
    "https://yandex.ru/maps-api/docs/isoline-api/response.html"),
  yazone: web([Свойства транспортных средств],[Яндекс Маршрутизация : документация],
    "https://yandex.ru/routing/doc/ru/vrp/properties-of-vehicles"),
  draw: web([Business Process Model Notation diagrams – BPMN 2.0],[draw.io : documentation],
    "https://www.drawio.com/docs/diagram-types/bpmn-2-0/"),
  rocchini: article([Rocchini, D. Déjà vu: point pattern analysis and point-in-polygon methods in ecological coding adventures],
    [D.~Rocchini], "10.1007/s10651-026-00750-5",
    [Environmental and Ecological Statistics], [#(2026). – Vol.~33, no.~3. – P.~1719–1742.],
    "https://link.springer.com/article/10.1007/s10651-026-00750-5", "30.07.2026"),
  postgis: web([PostGIS 3.6.2 Manual],[PostGIS : documentation],
    "https://postgis.net/stuff/postgis-3.6.2-en.pdf"),
  fleet: article([Route Planning Algorithms for Fleets of Connected Vehicles: State of the Art, Implementation, and Deployment],
    [M.~D’Emidio, E.~Delfaraz, G.~Di~Stefano, G.~Frittella, E.~Vittoria], "10.3390/app14072884",
    [Applied Sciences], [#(2024). – Vol.~14, no.~7. – Art.~2884.],
    "https://www.mdpi.com/2076-3417/14/7/2884", "29.03.2024"),
  ports: web([Hexagonal architecture pattern],[AWS Prescriptive Guidance],
    "https://docs.aws.amazon.com/prescriptive-guidance/latest/cloud-design-patterns/hexagonal-architecture.html"),
  tang: article([Enhanced route planning with calibrated uncertainty set],
    [L.~Tang, R.~Luo, Z.~Zhou, N.~Colombo], "10.1007/s10994-024-06697-7",
    [Machine Learning], [#(2025). – Vol.~114, no.~5. – Art.~129.],
    "https://link.springer.com/article/10.1007/s10994-024-06697-7", "26.03.2025"),
)
#list-sources(refs)
