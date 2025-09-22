package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.OffsetWriter_asInterface) class OffsetWriter_static_extension {
    @:keep
    @:tdfield
    static public function seek( _o:go.Ref<go._internal.io.Io_offsetwriter.OffsetWriter>, _offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _o:go.Ref<go._internal.io.Io_offsetwriter.OffsetWriter> = _o;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L590"
        {
            final __value__ = _whence;
            if (__value__ == ((0 : go.GoInt))) {
                _offset = (_offset + ((@:checkr _o ?? throw "null pointer dereference")._base) : go.GoInt64);
            } else if (__value__ == ((1 : go.GoInt))) {
                _offset = (_offset + ((@:checkr _o ?? throw "null pointer dereference")._off) : go.GoInt64);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L592"
                return { _0 : (0i64 : go.GoInt64), _1 : go._internal.io.Io__errwhence._errWhence };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L598"
        if ((_offset < (@:checkr _o ?? throw "null pointer dereference")._base : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L599"
            return { _0 : (0i64 : go.GoInt64), _1 : go._internal.io.Io__erroffset._errOffset };
        };
        (@:checkr _o ?? throw "null pointer dereference")._off = _offset;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L602"
        return { _0 : (_offset - (@:checkr _o ?? throw "null pointer dereference")._base : go.GoInt64), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function writeAt( _o:go.Ref<go._internal.io.Io_offsetwriter.OffsetWriter>, _p:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _o:go.Ref<go._internal.io.Io_offsetwriter.OffsetWriter> = _o;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L581"
        if ((_off < (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L582"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io__erroffset._errOffset };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        _off = (_off + ((@:checkr _o ?? throw "null pointer dereference")._base) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L586"
        return (@:checkr _o ?? throw "null pointer dereference")._w.writeAt(_p, _off);
    }
    @:keep
    @:tdfield
    static public function write( _o:go.Ref<go._internal.io.Io_offsetwriter.OffsetWriter>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _o:go.Ref<go._internal.io.Io_offsetwriter.OffsetWriter> = _o;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        {
            var __tmp__ = (@:checkr _o ?? throw "null pointer dereference")._w.writeAt(_p, (@:checkr _o ?? throw "null pointer dereference")._off);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        (@:checkr _o ?? throw "null pointer dereference")._off = ((@:checkr _o ?? throw "null pointer dereference")._off + ((_n : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L577"
        return { _0 : _n, _1 : _err };
    }
}
