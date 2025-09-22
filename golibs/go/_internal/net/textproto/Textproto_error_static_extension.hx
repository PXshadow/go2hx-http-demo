package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:keep @:allow(go._internal.net.textproto.Textproto.Error_asInterface) class Error_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go.Ref<go._internal.net.textproto.Textproto_error.Error>):go.GoString {
        @:recv var _e:go.Ref<go._internal.net.textproto.Textproto_error.Error> = _e;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/textproto.go#L41"
        return go._internal.fmt.Fmt_sprintf.sprintf(("%03d %s" : go.GoString), new go.AnyInterface((@:checkr _e ?? throw "null pointer dereference").code, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface((@:checkr _e ?? throw "null pointer dereference").msg, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))))?.__copy__();
    }
}
