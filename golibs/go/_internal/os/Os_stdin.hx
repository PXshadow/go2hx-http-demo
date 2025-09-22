package go._internal.os;
var stdin : go.Ref<go._internal.os.Os_file.File> = {
        final input:haxe.io.Input = #if (sys || hxnodejs) std.Sys.stdin() #else null #end;
        new go._internal.os.Os_file.File(input, null);
    };
