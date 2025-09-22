package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:structInit @:using(go._internal.net.textproto.Textproto_error_static_extension.Error_static_extension) @:using(go._internal.net.textproto.Textproto_error_static_extension.Error_static_extension) class Error {
    public var code : go.GoInt = 0;
    public var msg : go.GoString = "";
    public function new(?code:go.GoInt, ?msg:go.GoString) {
        if (code != null) this.code = code;
        if (msg != null) this.msg = msg;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "code", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "msg", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new Error(code, msg);
    }
}
