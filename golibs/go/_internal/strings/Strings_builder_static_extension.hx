package go._internal.strings;
import go._internal.unicode.utf8.Utf8;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.strings.Strings.Builder_asInterface) class Builder_static_extension {
    @:keep
    @:tdfield
    static public function writeString( _b:go.Ref<go._internal.strings.Strings_builder.Builder>, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.strings.Strings_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L115"
        _b._copyCheck();
        (@:checkr _b ?? throw "null pointer dereference")._buf = ((@:checkr _b ?? throw "null pointer dereference")._buf.__append__(...(_s : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L117"
        return { _0 : (_s.length), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function writeRune( _b:go.Ref<go._internal.strings.Strings_builder.Builder>, _r:go.GoInt32):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.strings.Strings_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L106"
        _b._copyCheck();
        var _n = ((@:checkr _b ?? throw "null pointer dereference")._buf.length : go.GoInt);
        (@:checkr _b ?? throw "null pointer dereference")._buf = go._internal.unicode.utf8.Utf8_appendrune.appendRune((@:checkr _b ?? throw "null pointer dereference")._buf, _r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L109"
        return { _0 : (((@:checkr _b ?? throw "null pointer dereference")._buf.length) - _n : go.GoInt), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function writeByte( _b:go.Ref<go._internal.strings.Strings_builder.Builder>, _c:go.GoUInt8):go.Error {
        @:recv var _b:go.Ref<go._internal.strings.Strings_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L98"
        _b._copyCheck();
        (@:checkr _b ?? throw "null pointer dereference")._buf = ((@:checkr _b ?? throw "null pointer dereference")._buf.__append__(_c) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L100"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function write( _b:go.Ref<go._internal.strings.Strings_builder.Builder>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.strings.Strings_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L90"
        _b._copyCheck();
        (@:checkr _b ?? throw "null pointer dereference")._buf = ((@:checkr _b ?? throw "null pointer dereference")._buf.__append__(...(_p : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L92"
        return { _0 : (_p.length), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function grow( _b:go.Ref<go._internal.strings.Strings_builder.Builder>, _n:go.GoInt):Void {
        @:recv var _b:go.Ref<go._internal.strings.Strings_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L78"
        _b._copyCheck();
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L79"
        if ((_n < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L80"
            throw new go.AnyInterface(("strings.Builder.Grow: negative count" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L82"
        if ((((@:checkr _b ?? throw "null pointer dereference")._buf.capacity - ((@:checkr _b ?? throw "null pointer dereference")._buf.length) : go.GoInt) < _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L83"
            _b._grow(_n);
        };
    }
    @:keep
    @:tdfield
    static public function _grow( _b:go.Ref<go._internal.strings.Strings_builder.Builder>, _n:go.GoInt):Void {
        @:recv var _b:go.Ref<go._internal.strings.Strings_builder.Builder> = _b;
        var _buf = (go._internal.internal.bytealg.Bytealg_makenozero.makeNoZero((((2 : go.GoInt) * (@:checkr _b ?? throw "null pointer dereference")._buf.capacity : go.GoInt) + _n : go.GoInt)).__slice__(0, ((@:checkr _b ?? throw "null pointer dereference")._buf.length)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L70"
        _buf.__copyTo__((@:checkr _b ?? throw "null pointer dereference")._buf);
        (@:checkr _b ?? throw "null pointer dereference")._buf = _buf;
    }
    @:keep
    @:tdfield
    static public function reset( _b:go.Ref<go._internal.strings.Strings_builder.Builder>):Void {
        @:recv var _b:go.Ref<go._internal.strings.Strings_builder.Builder> = _b;
        (@:checkr _b ?? throw "null pointer dereference")._addr = null;
        (@:checkr _b ?? throw "null pointer dereference")._buf = (null : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function cap( _b:go.Ref<go._internal.strings.Strings_builder.Builder>):go.GoInt {
        @:recv var _b:go.Ref<go._internal.strings.Strings_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L58"
        return (@:checkr _b ?? throw "null pointer dereference")._buf.capacity;
    }
    @:keep
    @:tdfield
    static public function len( _b:go.Ref<go._internal.strings.Strings_builder.Builder>):go.GoInt {
        @:recv var _b:go.Ref<go._internal.strings.Strings_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strings/builder.go#L53"
        return ((@:checkr _b ?? throw "null pointer dereference")._buf.length);
    }
    @:keep
    @:tdfield
    static public function string( _b:go.Ref<go._internal.strings.Strings_builder.Builder>):go.GoString {
        return _b._buf;
    }
    @:keep
    @:tdfield
    static public function _copyCheck( _b:go.Ref<go._internal.strings.Strings_builder.Builder>):Void _b._addr = _b;
}
