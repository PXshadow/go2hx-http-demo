package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.net.url.Url_error_static_extension.Error_static_extension) @:using(go._internal.net.url.Url_error_static_extension.Error_static_extension) class Error {
    public var op : go.GoString = "";
    public var uRL : go.GoString = "";
    public var err : go.Error = (null : go.Error);
    public function new(?op:go.GoString, ?uRL:go.GoString, ?err:go.Error) {
        if (op != null) this.op = op;
        if (uRL != null) this.uRL = uRL;
        if (err != null) this.err = err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "op", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "uRL", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new Error(op, uRL, err);
    }
}
