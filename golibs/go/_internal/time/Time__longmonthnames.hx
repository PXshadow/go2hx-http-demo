package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
var _longMonthNames : go.Slice<go.GoString> = (new go.Slice<go.GoString>(12, 12, ...[
("January" : go.GoString),
("February" : go.GoString),
("March" : go.GoString),
("April" : go.GoString),
("May" : go.GoString),
("June" : go.GoString),
("July" : go.GoString),
("August" : go.GoString),
("September" : go.GoString),
("October" : go.GoString),
("November" : go.GoString),
("December" : go.GoString)]).__setString__() : go.Slice<go.GoString>);
