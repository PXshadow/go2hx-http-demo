package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.time.Time.ParseError_asInterface) class ParseError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.time.Time_parseerror.ParseError>):go.GoString {
        @:recv var _e:go.Ref<go._internal.time.Time_parseerror.ParseError> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L887"
        if ((@:checkr _e ?? throw "null pointer dereference").message == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L888"
            return (((((((("parsing time " : go.GoString) + go._internal.time.Time__quote._quote((@:checkr _e ?? throw "null pointer dereference").value?.__copy__())?.__copy__() : go.GoString) + (" as " : go.GoString)?.__copy__() : go.GoString) + go._internal.time.Time__quote._quote((@:checkr _e ?? throw "null pointer dereference").layout?.__copy__())?.__copy__() : go.GoString) + (": cannot parse " : go.GoString)?.__copy__() : go.GoString) + go._internal.time.Time__quote._quote((@:checkr _e ?? throw "null pointer dereference").valueElem?.__copy__())?.__copy__() : go.GoString) + (" as " : go.GoString)?.__copy__() : go.GoString) + go._internal.time.Time__quote._quote((@:checkr _e ?? throw "null pointer dereference").layoutElem?.__copy__())?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L894"
        return ((("parsing time " : go.GoString) + go._internal.time.Time__quote._quote((@:checkr _e ?? throw "null pointer dereference").value?.__copy__())?.__copy__() : go.GoString) + (@:checkr _e ?? throw "null pointer dereference").message?.__copy__() : go.GoString)?.__copy__();
    }
}
