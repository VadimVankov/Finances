# Состав проверенной конфигурации

[Выводы](README.md) · [Протокол проверки](checks.md)

Снимок `cd5e574`. В [описании конфигурации](../../../src/Configuration.xml) 67 объектов верхнего уровня 17 типов. Все 150 XML разобраны. Кроме них в выгрузке 39 файлов BSL, 5 PNG, 3 HTML и 1 GIF. Формы подсчитаны по файлам `Ext/Form.xml`.

## Объекты и точки входа

| Тип | Всего | Объекты |
| --- | ---: | --- |
| Language | 1 | [Русский](../../../src/Languages/Русский.xml) |
| Subsystem | 5 | [Деньги](../../../src/Subsystems/Деньги.xml), [НСИ](../../../src/Subsystems/НСИ.xml), [Облигации](../../../src/Subsystems/Облигации.xml), [УчетАкций](../../../src/Subsystems/УчетАкций.xml), [Функциональная](../../../src/Subsystems/Функциональная.xml) |
| CommonPicture | 4 | [УчетАкций](../../../src/CommonPictures/УчетАкций.xml), [НСИ](../../../src/CommonPictures/НСИ.xml), [Деньги](../../../src/CommonPictures/Деньги.xml), [Облигация](../../../src/CommonPictures/Облигация.xml) |
| FilterCriterion | 1 | [Уровни](../../../src/FilterCriteria/Уровни.xml) |
| CommonModule | 7 | [ОбщегоНазначения](../../../src/CommonModules/ОбщегоНазначения.xml), [ОбщегоНазначенияКлиентСервер](../../../src/CommonModules/ОбщегоНазначенияКлиентСервер.xml), [ОбщиеПроцедурыИФункции](../../../src/CommonModules/ОбщиеПроцедурыИФункции.xml), [ПолучитьИсториюЦен](../../../src/CommonModules/ПолучитьИсториюЦен.xml), [ПолучитьТекущиеЦены](../../../src/CommonModules/ПолучитьТекущиеЦены.xml), [РаботаСЗаявками](../../../src/CommonModules/РаботаСЗаявками.xml), [СлужебныйПолучитьСтавкуНДФЛ](../../../src/CommonModules/СлужебныйПолучитьСтавкуНДФЛ.xml) |
| ScheduledJob | 2 | [ПолучениеКурсовАкций](../../../src/ScheduledJobs/ПолучениеКурсовАкций.xml), [ЗагрузкаКурсовАкцийОнлайн](../../../src/ScheduledJobs/ЗагрузкаКурсовАкцийОнлайн.xml) |
| DefinedType | 2 | [ДенежныеСредства](../../../src/DefinedTypes/ДенежныеСредства.xml), [ДенежныеСредстваЦена](../../../src/DefinedTypes/ДенежныеСредстваЦена.xml) |
| CommandGroup | 2 | [Документы](../../../src/CommandGroups/Документы.xml), [Справочники](../../../src/CommandGroups/Справочники.xml) |
| Constant | 3 | [КомиссияБрокера](../../../src/Constants/КомиссияБрокера.xml), [ИмяФайлаЗагрузкиAccess](../../../src/Constants/ИмяФайлаЗагрузкиAccess.xml), [ОткланениеОтВремениБиржи](../../../src/Constants/ОткланениеОтВремениБиржи.xml) |
| Catalog | 8 | [БрокерскиеСчета](../../../src/Catalogs/БрокерскиеСчета.xml), [Контрагенты](../../../src/Catalogs/Контрагенты.xml), [Акции](../../../src/Catalogs/Акции.xml), [МестаХраненияДенежныхСредств](../../../src/Catalogs/МестаХраненияДенежныхСредств.xml), [СтатьиДвиженияДенежныхСредств](../../../src/Catalogs/СтатьиДвиженияДенежныхСредств.xml), [КодыКлиента](../../../src/Catalogs/КодыКлиента.xml), [Облигации](../../../src/Catalogs/Облигации.xml), [КатегорииАктивов](../../../src/Catalogs/КатегорииАктивов.xml) |
| Document | 8 | [ДивидентыПолученные](../../../src/Documents/ДивидентыПолученные.xml), [Заявка](../../../src/Documents/Заявка.xml), [ПокупкаАкций](../../../src/Documents/ПокупкаАкций.xml), [ПоступлениеДенежныхСредств](../../../src/Documents/ПоступлениеДенежныхСредств.xml), [ПродажаАкций](../../../src/Documents/ПродажаАкций.xml), [РаспределениеПоУровнямСделок](../../../src/Documents/РаспределениеПоУровнямСделок.xml), [РасходываниеДенежныхСредств](../../../src/Documents/РасходываниеДенежныхСредств.xml), [Уровни](../../../src/Documents/Уровни.xml) |
| DocumentJournal | 1 | [ДокументыУчетаАкций](../../../src/DocumentJournals/ДокументыУчетаАкций.xml) |
| Enum | 5 | [ТипыАкций](../../../src/Enums/ТипыАкций.xml), [НДФЛСтавки](../../../src/Enums/НДФЛСтавки.xml), [ТипыЗаявки](../../../src/Enums/ТипыЗаявки.xml), [ВидУчетаПоСтратегии](../../../src/Enums/ВидУчетаПоСтратегии.xml), [СтатусыДокумента](../../../src/Enums/СтатусыДокумента.xml) |
| Report | 5 | [ПортфельИтог](../../../src/Reports/ПортфельИтог.xml), [МестаХраненияДенежныхСредств](../../../src/Reports/МестаХраненияДенежныхСредств.xml), [График](../../../src/Reports/График.xml), [ОперативныеДанные](../../../src/Reports/ОперативныеДанные.xml), [ИсторияАкций](../../../src/Reports/ИсторияАкций.xml) |
| DataProcessor | 4 | [ВводСтратегии](../../../src/DataProcessors/ВводСтратегии.xml), [РабочееМестоТрейдера](../../../src/DataProcessors/РабочееМестоТрейдера.xml), [КонсольЗапросов](../../../src/DataProcessors/КонсольЗапросов.xml), [КонсольСистемыКомпоновкиДанных](../../../src/DataProcessors/КонсольСистемыКомпоновкиДанных.xml) |
| InformationRegister | 6 | [Лоты](../../../src/InformationRegisters/Лоты.xml), [КотировкиМинута](../../../src/InformationRegisters/КотировкиМинута.xml), [КотировкиДень](../../../src/InformationRegisters/КотировкиДень.xml), [Уровни](../../../src/InformationRegisters/Уровни.xml), [КотировкиВРеальномВремени](../../../src/InformationRegisters/КотировкиВРеальномВремени.xml), [УчетПоСтратегииАкций](../../../src/InformationRegisters/УчетПоСтратегииАкций.xml) |
| AccumulationRegister | 3 | [УчетАкций](../../../src/AccumulationRegisters/УчетАкций.xml), [СвободныеУровни](../../../src/AccumulationRegisters/СвободныеУровни.xml), [ДенежныеСредства](../../../src/AccumulationRegisters/ДенежныеСредства.xml) |

## Регистры

| Регистр | Вид или периодичность | Измерения | Ресурсы |
| --- | --- | --- | --- |
| [ДенежныеСредства](../../../src/AccumulationRegisters/ДенежныеСредства.xml) | Balance | МестоХранения, СтатьяДвиженияДенежныхСредств | Сумма |
| [СвободныеУровни](../../../src/AccumulationRegisters/СвободныеУровни.xml) | Balance | Уровень | КоличествоПокупки |
| [УчетАкций](../../../src/AccumulationRegisters/УчетАкций.xml) | Balance | БрокерскийСчет, Акция, Уровень | Количество, Сумма, СуммаДоходов, СуммаРасходов |
| [КотировкиВРеальномВремени](../../../src/InformationRegisters/КотировкиВРеальномВремени.xml) | Second | Акция | Цена |
| [КотировкиДень](../../../src/InformationRegisters/КотировкиДень.xml) | Day | Акция | ЦенаH, ЦенаL, ЦенаO, ЦенаC, Value, Volume |
| [КотировкиМинута](../../../src/InformationRegisters/КотировкиМинута.xml) | Second | Акция | ЦенаH, ЦенаL, ЦенаO, ЦенаC, Value, Volume |
| [Лоты](../../../src/InformationRegisters/Лоты.xml) | Day | Акция | Количество |
| [Уровни](../../../src/InformationRegisters/Уровни.xml) | Second | БрокерскийСчет, Акция, Уровень, АктивностьУровня | ЦенаПокупки, КоличествоПокупки, ЦенаПродажи, КоличествоПродажи |
| [УчетПоСтратегииАкций](../../../src/InformationRegisters/УчетПоСтратегииАкций.xml) | Day | БрокерскийСчет, Акция | ВестиУчет |

## Модули

Число строк включает пустые строки и комментарии. Число методов получено по объявлениям процедур и функций в начале строк, включая асинхронные. В 13 модулях двух консолей 12 072 строки и 483 метода. В остальных 26 файлах 1 637 строк и 71 метод. Итого 13 709 строк и 554 метода. Объём кода сам по себе не характеризует сложность или скорость работы.

| Объект | Файл | Строк | Методов |
| --- | --- | ---: | ---: |
| СвободныеУровни | [Ext/ManagerModule.bsl](../../../src/AccumulationRegisters/СвободныеУровни/Ext/ManagerModule.bsl) | 36 | 1 |
| Акции | [Commands/ЗагрузитьКурсы/Ext/CommandModule.bsl](../../../src/Catalogs/Акции/Commands/ЗагрузитьКурсы/Ext/CommandModule.bsl) | 18 | 2 |
| Акции | [Commands/ПолучитьКурс/Ext/CommandModule.bsl](../../../src/Catalogs/Акции/Commands/ПолучитьКурс/Ext/CommandModule.bsl) | 16 | 2 |
| Акции | [Ext/ManagerModule.bsl](../../../src/Catalogs/Акции/Ext/ManagerModule.bsl) | 0 | 0 |
| Акции | [Ext/ObjectModule.bsl](../../../src/Catalogs/Акции/Ext/ObjectModule.bsl) | 26 | 1 |
| Акции | [Forms/ФормаЭлемента/Ext/Form/Module.bsl](../../../src/Catalogs/Акции/Forms/ФормаЭлемента/Ext/Form/Module.bsl) | 18 | 3 |
| ОбщегоНазначенияКлиентСервер | [Ext/Module.bsl](../../../src/CommonModules/ОбщегоНазначенияКлиентСервер/Ext/Module.bsl) | 46 | 2 |
| ОбщиеПроцедурыИФункции | [Ext/Module.bsl](../../../src/CommonModules/ОбщиеПроцедурыИФункции/Ext/Module.bsl) | 29 | 2 |
| ПолучитьИсториюЦен | [Ext/Module.bsl](../../../src/CommonModules/ПолучитьИсториюЦен/Ext/Module.bsl) | 165 | 4 |
| ПолучитьТекущиеЦены | [Ext/Module.bsl](../../../src/CommonModules/ПолучитьТекущиеЦены/Ext/Module.bsl) | 82 | 2 |
| РаботаСЗаявками | [Ext/Module.bsl](../../../src/CommonModules/РаботаСЗаявками/Ext/Module.bsl) | 354 | 7 |
| СлужебныйПолучитьСтавкуНДФЛ | [Ext/Module.bsl](../../../src/CommonModules/СлужебныйПолучитьСтавкуНДФЛ/Ext/Module.bsl) | 30 | 1 |
| КонсольЗапросов | [Ext/ObjectModule.bsl](../../../src/DataProcessors/КонсольЗапросов/Ext/ObjectModule.bsl) | 3380 | 88 |
| КонсольЗапросов | [Forms/ВыборЗапроса/Ext/Form/Module.bsl](../../../src/DataProcessors/КонсольЗапросов/Forms/ВыборЗапроса/Ext/Form/Module.bsl) | 556 | 29 |
| КонсольЗапросов | [Forms/Граница/Ext/Form/Module.bsl](../../../src/DataProcessors/КонсольЗапросов/Forms/Граница/Ext/Form/Module.bsl) | 226 | 16 |
| КонсольЗапросов | [Forms/МоментВремени/Ext/Form/Module.bsl](../../../src/DataProcessors/КонсольЗапросов/Forms/МоментВремени/Ext/Form/Module.bsl) | 124 | 7 |
| КонсольЗапросов | [Forms/Настройки/Ext/Form/Module.bsl](../../../src/DataProcessors/КонсольЗапросов/Forms/Настройки/Ext/Form/Module.bsl) | 55 | 4 |
| КонсольЗапросов | [Forms/ПланВыполненияЗапроса/Ext/Form/Module.bsl](../../../src/DataProcessors/КонсольЗапросов/Forms/ПланВыполненияЗапроса/Ext/Form/Module.bsl) | 292 | 13 |
| КонсольЗапросов | [Forms/РезультатЗапроса/Ext/Form/Module.bsl](../../../src/DataProcessors/КонсольЗапросов/Forms/РезультатЗапроса/Ext/Form/Module.bsl) | 27 | 2 |
| КонсольЗапросов | [Forms/ТаблицаЗначений/Ext/Form/Module.bsl](../../../src/DataProcessors/КонсольЗапросов/Forms/ТаблицаЗначений/Ext/Form/Module.bsl) | 514 | 22 |
| КонсольЗапросов | [Forms/ТекстЗапросаДляКонфигуратора/Ext/Form/Module.bsl](../../../src/DataProcessors/КонсольЗапросов/Forms/ТекстЗапросаДляКонфигуратора/Ext/Form/Module.bsl) | 44 | 2 |
| КонсольЗапросов | [Forms/Форма/Ext/Form/Module.bsl](../../../src/DataProcessors/КонсольЗапросов/Forms/Форма/Ext/Form/Module.bsl) | 2315 | 101 |
| КонсольСистемыКомпоновкиДанных | [Forms/Форма/Ext/Form/Module.bsl](../../../src/DataProcessors/КонсольСистемыКомпоновкиДанных/Forms/Форма/Ext/Form/Module.bsl) | 4093 | 173 |
| КонсольСистемыКомпоновкиДанных | [Forms/ФормаВарианта/Ext/Form/Module.bsl](../../../src/DataProcessors/КонсольСистемыКомпоновкиДанных/Forms/ФормаВарианта/Ext/Form/Module.bsl) | 356 | 20 |
| КонсольСистемыКомпоновкиДанных | [Forms/ФормаРасшифровки/Ext/Form/Module.bsl](../../../src/DataProcessors/КонсольСистемыКомпоновкиДанных/Forms/ФормаРасшифровки/Ext/Form/Module.bsl) | 90 | 6 |
| ДивидентыПолученные | [Ext/ObjectModule.bsl](../../../src/Documents/ДивидентыПолученные/Ext/ObjectModule.bsl) | 26 | 2 |
| ДивидентыПолученные | [Forms/ФормаДокумента/Ext/Form/Module.bsl](../../../src/Documents/ДивидентыПолученные/Forms/ФормаДокумента/Ext/Form/Module.bsl) | 64 | 6 |
| Заявка | [Forms/ФормаДокумента/Ext/Form/Module.bsl](../../../src/Documents/Заявка/Forms/ФормаДокумента/Ext/Form/Module.bsl) | 55 | 5 |
| ПокупкаАкций | [Ext/ObjectModule.bsl](../../../src/Documents/ПокупкаАкций/Ext/ObjectModule.bsl) | 70 | 2 |
| ПокупкаАкций | [Forms/ФормаДокумента/Ext/Form/Module.bsl](../../../src/Documents/ПокупкаАкций/Forms/ФормаДокумента/Ext/Form/Module.bsl) | 66 | 7 |
| ПоступлениеДенежныхСредств | [Ext/ObjectModule.bsl](../../../src/Documents/ПоступлениеДенежныхСредств/Ext/ObjectModule.bsl) | 30 | 2 |
| ПродажаАкций | [Ext/ObjectModule.bsl](../../../src/Documents/ПродажаАкций/Ext/ObjectModule.bsl) | 220 | 5 |
| ПродажаАкций | [Forms/ФормаДокумента/Ext/Form/Module.bsl](../../../src/Documents/ПродажаАкций/Forms/ФормаДокумента/Ext/Form/Module.bsl) | 71 | 6 |
| РаспределениеПоУровнямСделок | [Ext/ObjectModule.bsl](../../../src/Documents/РаспределениеПоУровнямСделок/Ext/ObjectModule.bsl) | 25 | 1 |
| РаспределениеПоУровнямСделок | [Forms/ФормаДокумента/Ext/Form/Module.bsl](../../../src/Documents/РаспределениеПоУровнямСделок/Forms/ФормаДокумента/Ext/Form/Module.bsl) | 94 | 3 |
| РасходываниеДенежныхСредств | [Ext/ObjectModule.bsl](../../../src/Documents/РасходываниеДенежныхСредств/Ext/ObjectModule.bsl) | 27 | 2 |
| Уровни | [Ext/ObjectModule.bsl](../../../src/Documents/Уровни/Ext/ObjectModule.bsl) | 28 | 1 |
| Лоты | [Ext/ManagerModule.bsl](../../../src/InformationRegisters/Лоты/Ext/ManagerModule.bsl) | 14 | 1 |
| УчетПоСтратегииАкций | [Ext/ManagerModule.bsl](../../../src/InformationRegisters/УчетПоСтратегииАкций/Ext/ManagerModule.bsl) | 27 | 1 |

## Формы

В таблице приведены все 27 описаний управляемых форм. Отсутствие собственного модуля допустимо для декларативных форм.

| Объект | Форма | Свой модуль |
| --- | --- | --- |
| Акции | [ФормаЭлемента](../../../src/Catalogs/Акции/Forms/ФормаЭлемента/Ext/Form.xml) | Есть |
| БрокерскиеСчета | [ФормаЭлемента](../../../src/Catalogs/БрокерскиеСчета/Forms/ФормаЭлемента/Ext/Form.xml) | Нет |
| КодыКлиента | [ФормаСписка](../../../src/Catalogs/КодыКлиента/Forms/ФормаСписка/Ext/Form.xml) | Нет |
| КодыКлиента | [ФормаЭлемента](../../../src/Catalogs/КодыКлиента/Forms/ФормаЭлемента/Ext/Form.xml) | Нет |
| КонсольЗапросов | [ВыборЗапроса](../../../src/DataProcessors/КонсольЗапросов/Forms/ВыборЗапроса/Ext/Form.xml) | Есть |
| КонсольЗапросов | [Граница](../../../src/DataProcessors/КонсольЗапросов/Forms/Граница/Ext/Form.xml) | Есть |
| КонсольЗапросов | [МоментВремени](../../../src/DataProcessors/КонсольЗапросов/Forms/МоментВремени/Ext/Form.xml) | Есть |
| КонсольЗапросов | [Настройки](../../../src/DataProcessors/КонсольЗапросов/Forms/Настройки/Ext/Form.xml) | Есть |
| КонсольЗапросов | [ПланВыполненияЗапроса](../../../src/DataProcessors/КонсольЗапросов/Forms/ПланВыполненияЗапроса/Ext/Form.xml) | Есть |
| КонсольЗапросов | [РезультатЗапроса](../../../src/DataProcessors/КонсольЗапросов/Forms/РезультатЗапроса/Ext/Form.xml) | Есть |
| КонсольЗапросов | [ТаблицаЗначений](../../../src/DataProcessors/КонсольЗапросов/Forms/ТаблицаЗначений/Ext/Form.xml) | Есть |
| КонсольЗапросов | [ТекстЗапросаДляКонфигуратора](../../../src/DataProcessors/КонсольЗапросов/Forms/ТекстЗапросаДляКонфигуратора/Ext/Form.xml) | Есть |
| КонсольЗапросов | [Форма](../../../src/DataProcessors/КонсольЗапросов/Forms/Форма/Ext/Form.xml) | Есть |
| КонсольСистемыКомпоновкиДанных | [Форма](../../../src/DataProcessors/КонсольСистемыКомпоновкиДанных/Forms/Форма/Ext/Form.xml) | Есть |
| КонсольСистемыКомпоновкиДанных | [ФормаВарианта](../../../src/DataProcessors/КонсольСистемыКомпоновкиДанных/Forms/ФормаВарианта/Ext/Form.xml) | Есть |
| КонсольСистемыКомпоновкиДанных | [ФормаРасшифровки](../../../src/DataProcessors/КонсольСистемыКомпоновкиДанных/Forms/ФормаРасшифровки/Ext/Form.xml) | Есть |
| РабочееМестоТрейдера | [Список](../../../src/DataProcessors/РабочееМестоТрейдера/Forms/Список/Ext/Form.xml) | Нет |
| ДивидентыПолученные | [ФормаДокумента](../../../src/Documents/ДивидентыПолученные/Forms/ФормаДокумента/Ext/Form.xml) | Есть |
| ДивидентыПолученные | [ФормаСписка](../../../src/Documents/ДивидентыПолученные/Forms/ФормаСписка/Ext/Form.xml) | Нет |
| Заявка | [ФормаДокумента](../../../src/Documents/Заявка/Forms/ФормаДокумента/Ext/Form.xml) | Есть |
| ПокупкаАкций | [ФормаВыбора](../../../src/Documents/ПокупкаАкций/Forms/ФормаВыбора/Ext/Form.xml) | Нет |
| ПокупкаАкций | [ФормаДокумента](../../../src/Documents/ПокупкаАкций/Forms/ФормаДокумента/Ext/Form.xml) | Есть |
| ПродажаАкций | [ФормаДокумента](../../../src/Documents/ПродажаАкций/Forms/ФормаДокумента/Ext/Form.xml) | Есть |
| РаспределениеПоУровнямСделок | [ФормаДокумента](../../../src/Documents/РаспределениеПоУровнямСделок/Forms/ФормаДокумента/Ext/Form.xml) | Есть |
| Уровни | [ФормаВыбора](../../../src/Documents/Уровни/Forms/ФормаВыбора/Ext/Form.xml) | Нет |
| Уровни | [ФормаСписка](../../../src/Documents/Уровни/Forms/ФормаСписка/Ext/Form.xml) | Нет |
| УчетПоСтратегииАкций | [ФормаЗаписи](../../../src/InformationRegisters/УчетПоСтратегииАкций/Forms/ФормаЗаписи/Ext/Form.xml) | Нет |
