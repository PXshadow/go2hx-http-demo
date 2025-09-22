package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.SectionReader_asInterface) class SectionReader_static_extension {
    @:keep
    @:tdfield
    static public function size( _s:go.Ref<go._internal.io.Io_sectionreader.SectionReader>):go.GoInt64 {
        @:recv var _s:go.Ref<go._internal.io.Io_sectionreader.SectionReader> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L559"
        return ((@:checkr _s ?? throw "null pointer dereference")._limit - (@:checkr _s ?? throw "null pointer dereference")._base : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function readAt( _s:go.Ref<go._internal.io.Io_sectionreader.SectionReader>, _p:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.io.Io_sectionreader.SectionReader> = _s;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L543"
        if (((_off < (0i64 : go.GoInt64) : Bool) || (_off >= ((@:checkr _s ?? throw "null pointer dereference")._limit - (@:checkr _s ?? throw "null pointer dereference")._base : go.GoInt64) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L544"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        _off = (_off + ((@:checkr _s ?? throw "null pointer dereference")._base) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L547"
        {
            var _max = ((@:checkr _s ?? throw "null pointer dereference")._limit - _off : go.GoInt64);
            if (((_p.length : go.GoInt64) > _max : Bool)) {
                _p = (_p.__slice__((0 : go.GoInt), _max) : go.Slice<go.GoUInt8>);
                {
                    var __tmp__ = (@:checkr _s ?? throw "null pointer dereference")._r.readAt(_p, _off);
                    _n = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L550"
                if (_err == null) {
                    _err = go._internal.io.Io_eof.eOF;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L553"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L555"
        return (@:checkr _s ?? throw "null pointer dereference")._r.readAt(_p, _off);
    }
    @:keep
    @:tdfield
    static public function seek( _s:go.Ref<go._internal.io.Io_sectionreader.SectionReader>, _offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.io.Io_sectionreader.SectionReader> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L525"
        {
            final __value__ = _whence;
            if (__value__ == ((0 : go.GoInt))) {
                _offset = (_offset + ((@:checkr _s ?? throw "null pointer dereference")._base) : go.GoInt64);
            } else if (__value__ == ((1 : go.GoInt))) {
                _offset = (_offset + ((@:checkr _s ?? throw "null pointer dereference")._off) : go.GoInt64);
            } else if (__value__ == ((2 : go.GoInt))) {
                _offset = (_offset + ((@:checkr _s ?? throw "null pointer dereference")._limit) : go.GoInt64);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L527"
                return { _0 : (0i64 : go.GoInt64), _1 : go._internal.io.Io__errwhence._errWhence };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L535"
        if ((_offset < (@:checkr _s ?? throw "null pointer dereference")._base : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L536"
            return { _0 : (0i64 : go.GoInt64), _1 : go._internal.io.Io__erroffset._errOffset };
        };
        (@:checkr _s ?? throw "null pointer dereference")._off = _offset;
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L539"
        return { _0 : (_offset - (@:checkr _s ?? throw "null pointer dereference")._base : go.GoInt64), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function read( _s:go.Ref<go._internal.io.Io_sectionreader.SectionReader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _s:go.Ref<go._internal.io.Io_sectionreader.SectionReader> = _s;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L510"
        if (((@:checkr _s ?? throw "null pointer dereference")._off >= (@:checkr _s ?? throw "null pointer dereference")._limit : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L511"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L513"
        {
            var _max = ((@:checkr _s ?? throw "null pointer dereference")._limit - (@:checkr _s ?? throw "null pointer dereference")._off : go.GoInt64);
            if (((_p.length : go.GoInt64) > _max : Bool)) {
                _p = (_p.__slice__((0 : go.GoInt), _max) : go.Slice<go.GoUInt8>);
            };
        };
        {
            var __tmp__ = (@:checkr _s ?? throw "null pointer dereference")._r.readAt(_p, (@:checkr _s ?? throw "null pointer dereference")._off);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        (@:checkr _s ?? throw "null pointer dereference")._off = ((@:checkr _s ?? throw "null pointer dereference")._off + ((_n : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L518"
        return { _0 : _n, _1 : _err };
    }
}
