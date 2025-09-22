package go._internal.os;
@:structInit @:using(go._internal.os.Os_linkerror_static_extension.LinkError_static_extension) @:using(go._internal.os.Os_linkerror_static_extension.LinkError_static_extension) class LinkError {
    public var op : go.GoString = "";
    public var old : go.GoString = "";
    public var new_ : go.GoString = "";
    public var err : go.Error = (null : go.Error);
    public function new(?op:go.GoString, ?old:go.GoString, ?new_:go.GoString, ?err:go.Error) {
        if (op != null) this.op = op;
        if (old != null) this.old = old;
        if (new_ != null) this.new_ = new_;
        if (err != null) this.err = err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "op", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "old", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "new_", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new LinkError(op, old, new_, err);
    }
}
