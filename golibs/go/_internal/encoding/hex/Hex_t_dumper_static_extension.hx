package go._internal.encoding.hex;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
@:keep @:allow(go._internal.encoding.hex.Hex.T_dumper_asInterface) class T_dumper_static_extension {
    @:keep
    @:tdfield
    static public function close( _h:go.Ref<go._internal.encoding.hex.Hex_t_dumper.T_dumper>):go.Error {
        @:recv var _h:go.Ref<go._internal.encoding.hex.Hex_t_dumper.T_dumper> = _h;
        var _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L305"
        if ((@:checkr _h ?? throw "null pointer dereference")._closed) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L306"
            return _err;
        };
        (@:checkr _h ?? throw "null pointer dereference")._closed = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L309"
        if ((@:checkr _h ?? throw "null pointer dereference")._used == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L310"
            return _err;
        };
        (@:checkr _h ?? throw "null pointer dereference")._buf[(0 : go.GoInt)] = (32 : go.GoUInt8);
        (@:checkr _h ?? throw "null pointer dereference")._buf[(1 : go.GoInt)] = (32 : go.GoUInt8);
        (@:checkr _h ?? throw "null pointer dereference")._buf[(2 : go.GoInt)] = (32 : go.GoUInt8);
        (@:checkr _h ?? throw "null pointer dereference")._buf[(3 : go.GoInt)] = (32 : go.GoUInt8);
        (@:checkr _h ?? throw "null pointer dereference")._buf[(4 : go.GoInt)] = (124 : go.GoUInt8);
        var _nBytes = ((@:checkr _h ?? throw "null pointer dereference")._used : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L318"
        while (((@:checkr _h ?? throw "null pointer dereference")._used < (16 : go.GoInt) : Bool)) {
            var _l = (3 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L320"
            if ((@:checkr _h ?? throw "null pointer dereference")._used == ((7 : go.GoInt))) {
                _l = (4 : go.GoInt);
            } else if ((@:checkr _h ?? throw "null pointer dereference")._used == ((15 : go.GoInt))) {
                _l = (5 : go.GoInt);
            };
            {
                var __tmp__ = (@:checkr _h ?? throw "null pointer dereference")._w.write(((@:checkr _h ?? throw "null pointer dereference")._buf.__slice__(0, _l) : go.Slice<go.GoUInt8>));
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L326"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L327"
                return _err;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L329"
            (@:checkr _h ?? throw "null pointer dereference")._used++;
        };
        (@:checkr _h ?? throw "null pointer dereference")._rightChars[(_nBytes : go.GoInt)] = (124 : go.GoUInt8);
        (@:checkr _h ?? throw "null pointer dereference")._rightChars[(_nBytes + (1 : go.GoInt) : go.GoInt)] = (10 : go.GoUInt8);
        {
            var __tmp__ = (@:checkr _h ?? throw "null pointer dereference")._w.write(((@:checkr _h ?? throw "null pointer dereference")._rightChars.__slice__(0, (_nBytes + (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>));
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L334"
        return _err;
    }
    @:keep
    @:tdfield
    static public function write( _h:go.Ref<go._internal.encoding.hex.Hex_t_dumper.T_dumper>, _data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _h:go.Ref<go._internal.encoding.hex.Hex_t_dumper.T_dumper> = _h;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L245"
        if ((@:checkr _h ?? throw "null pointer dereference")._closed) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L246"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.errors.Errors_new_.new_(("encoding/hex: dumper closed" : go.GoString)) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L252"
        if (_data != null) for (_i => _ in _data) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L253"
            if ((@:checkr _h ?? throw "null pointer dereference")._used == ((0 : go.GoInt))) {
                (@:checkr _h ?? throw "null pointer dereference")._buf[(0 : go.GoInt)] = (((@:checkr _h ?? throw "null pointer dereference")._n >> (24i64 : go.GoUInt64) : go.GoUInt) : go.GoUInt8);
                (@:checkr _h ?? throw "null pointer dereference")._buf[(1 : go.GoInt)] = (((@:checkr _h ?? throw "null pointer dereference")._n >> (16i64 : go.GoUInt64) : go.GoUInt) : go.GoUInt8);
                (@:checkr _h ?? throw "null pointer dereference")._buf[(2 : go.GoInt)] = (((@:checkr _h ?? throw "null pointer dereference")._n >> (8i64 : go.GoUInt64) : go.GoUInt) : go.GoUInt8);
                (@:checkr _h ?? throw "null pointer dereference")._buf[(3 : go.GoInt)] = ((@:checkr _h ?? throw "null pointer dereference")._n : go.GoUInt8);
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L260"
                go._internal.encoding.hex.Hex_encode.encode(((@:checkr _h ?? throw "null pointer dereference")._buf.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>), ((@:checkr _h ?? throw "null pointer dereference")._buf.__slice__(0, (4 : go.GoInt)) : go.Slice<go.GoUInt8>));
                (@:checkr _h ?? throw "null pointer dereference")._buf[(12 : go.GoInt)] = (32 : go.GoUInt8);
                (@:checkr _h ?? throw "null pointer dereference")._buf[(13 : go.GoInt)] = (32 : go.GoUInt8);
                {
                    var __tmp__ = (@:checkr _h ?? throw "null pointer dereference")._w.write(((@:checkr _h ?? throw "null pointer dereference")._buf.__slice__((4 : go.GoInt)) : go.Slice<go.GoUInt8>));
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L264"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L265"
                    return { _0 : _n, _1 : _err };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L268"
            go._internal.encoding.hex.Hex_encode.encode(((@:checkr _h ?? throw "null pointer dereference")._buf.__slice__(0) : go.Slice<go.GoUInt8>), (_data.__slice__(_i, (_i + (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>));
            (@:checkr _h ?? throw "null pointer dereference")._buf[(2 : go.GoInt)] = (32 : go.GoUInt8);
            var _l = (3 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L271"
            if ((@:checkr _h ?? throw "null pointer dereference")._used == ((7 : go.GoInt))) {
                (@:checkr _h ?? throw "null pointer dereference")._buf[(3 : go.GoInt)] = (32 : go.GoUInt8);
                _l = (4 : go.GoInt);
            } else if ((@:checkr _h ?? throw "null pointer dereference")._used == ((15 : go.GoInt))) {
                (@:checkr _h ?? throw "null pointer dereference")._buf[(3 : go.GoInt)] = (32 : go.GoUInt8);
                (@:checkr _h ?? throw "null pointer dereference")._buf[(4 : go.GoInt)] = (124 : go.GoUInt8);
                _l = (5 : go.GoInt);
            };
            {
                var __tmp__ = (@:checkr _h ?? throw "null pointer dereference")._w.write(((@:checkr _h ?? throw "null pointer dereference")._buf.__slice__(0, _l) : go.Slice<go.GoUInt8>));
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L283"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L284"
                return { _0 : _n, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L286"
            _n++;
            (@:checkr _h ?? throw "null pointer dereference")._rightChars[((@:checkr _h ?? throw "null pointer dereference")._used : go.GoInt)] = go._internal.encoding.hex.Hex__tochar._toChar(_data[(_i : go.GoInt)]);
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L288"
            (@:checkr _h ?? throw "null pointer dereference")._used++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L289"
            (@:checkr _h ?? throw "null pointer dereference")._n++;
            //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L290"
            if ((@:checkr _h ?? throw "null pointer dereference")._used == ((16 : go.GoInt))) {
                (@:checkr _h ?? throw "null pointer dereference")._rightChars[(16 : go.GoInt)] = (124 : go.GoUInt8);
                (@:checkr _h ?? throw "null pointer dereference")._rightChars[(17 : go.GoInt)] = (10 : go.GoUInt8);
                {
                    var __tmp__ = (@:checkr _h ?? throw "null pointer dereference")._w.write(((@:checkr _h ?? throw "null pointer dereference")._rightChars.__slice__(0) : go.Slice<go.GoUInt8>));
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L294"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L295"
                    return { _0 : _n, _1 : _err };
                };
                (@:checkr _h ?? throw "null pointer dereference")._used = (0 : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/hex/hex.go#L300"
        return { _0 : _n, _1 : _err };
    }
}
