package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
function printf(_format:go.GoString, _a:haxe.Rest<go.AnyInterface>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _a = new go.Slice<go.AnyInterface>(_a.length, 0, ..._a);
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/fmt/print.go#L233"
        return go._internal.fmt.Fmt_fprintf.fprintf(go.Go.asInterface(go._internal.os.Os_stdout.stdout, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile })), _format?.__copy__(), ...(_a : Array<go.AnyInterface>));
    }
