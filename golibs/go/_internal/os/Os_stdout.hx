package go._internal.os;
var stdout : go.Ref<go._internal.os.Os_file.File> = {
        var output:haxe.io.Output = null;
        #if js (output = new go._internal.os.Os_jsoutput.JsOutput()) #else null #end;
        #if (sys || hxnodejs) (output = std.Sys.stdout()) #else null #end;
        new go._internal.os.Os_file.File(null, output);
    };
