package go._internal.os;
function _runtime_args():go.Slice<go.GoString> {
        #if (sys || hxnodejs) {
            final args:Array<go.GoString> = std.Sys.args().map(arg -> return (arg : go.GoString));
            args.unshift(std.Sys.getCwd());
            return new go.Slice<go.GoString>(args.length, args.length, ...args).__setString__();
        } #else null #end;
        #if js return new go.Slice<go.GoString>(1, 1, ".").__setString__() #else null #end;
    }
