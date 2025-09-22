package go._internal.os;
var stderr : go.Ref<go._internal.os.Os_file.File> = {
        final output:haxe.io.Output = #if (sys || hxnodejs) std.Sys.stderr() #else null #end;
        new go._internal.os.Os_file.File(null, output);
    };
