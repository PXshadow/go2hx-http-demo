package go._internal.mime.quotedprintable;
import go._internal.bufio.Bufio;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
@:keep @:allow(go._internal.mime.quotedprintable.Quotedprintable.Writer_asInterface) class Writer_static_extension {
    @:keep
    @:tdfield
    static public function _flush( _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer>):go.Error {
        @:recv var _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L162"
        {
            var __tmp__ = (@:checkr _w ?? throw "null pointer dereference")._w.write(((@:checkr _w ?? throw "null pointer dereference")._line.__slice__(0, (@:checkr _w ?? throw "null pointer dereference")._i) : go.Slice<go.GoUInt8>)), __0:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L163"
                return _err;
            };
        };
        (@:checkr _w ?? throw "null pointer dereference")._i = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L167"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _insertCRLF( _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer>):go.Error {
        @:recv var _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer> = _w;
        (@:checkr _w ?? throw "null pointer dereference")._line[((@:checkr _w ?? throw "null pointer dereference")._i : go.GoInt)] = (13 : go.GoUInt8);
        (@:checkr _w ?? throw "null pointer dereference")._line[((@:checkr _w ?? throw "null pointer dereference")._i + (1 : go.GoInt) : go.GoInt)] = (10 : go.GoUInt8);
        (@:checkr _w ?? throw "null pointer dereference")._i = ((@:checkr _w ?? throw "null pointer dereference")._i + ((2 : go.GoInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L158"
        return _w._flush();
    }
    @:keep
    @:tdfield
    static public function _insertSoftLineBreak( _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer>):go.Error {
        @:recv var _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer> = _w;
        (@:checkr _w ?? throw "null pointer dereference")._line[((@:checkr _w ?? throw "null pointer dereference")._i : go.GoInt)] = (61 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L148"
        (@:checkr _w ?? throw "null pointer dereference")._i++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L150"
        return _w._insertCRLF();
    }
    @:keep
    @:tdfield
    static public function _checkLastByte( _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer>):go.Error {
        @:recv var _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L131"
        if ((@:checkr _w ?? throw "null pointer dereference")._i == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L132"
            return (null : go.Error);
        };
        var _b = ((@:checkr _w ?? throw "null pointer dereference")._line[((@:checkr _w ?? throw "null pointer dereference")._i - (1 : go.GoInt) : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L136"
        if (go._internal.mime.quotedprintable.Quotedprintable__iswhitespace._isWhitespace(_b)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L137"
            (@:checkr _w ?? throw "null pointer dereference")._i--;
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L138"
            {
                var _err = (_w._encode(_b) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L139"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L143"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _encode( _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer>, _b:go.GoUInt8):go.Error {
        @:recv var _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L113"
        if ((((75 : go.GoInt) - (@:checkr _w ?? throw "null pointer dereference")._i : go.GoInt) < (3 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L114"
            {
                var _err = (_w._insertSoftLineBreak() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L115"
                    return _err;
                };
            };
        };
        (@:checkr _w ?? throw "null pointer dereference")._line[((@:checkr _w ?? throw "null pointer dereference")._i : go.GoInt)] = (61 : go.GoUInt8);
        (@:checkr _w ?? throw "null pointer dereference")._line[((@:checkr _w ?? throw "null pointer dereference")._i + (1 : go.GoInt) : go.GoInt)] = ("0123456789ABCDEF" : go.GoString)[((_b >> (4i64 : go.GoUInt64) : go.GoUInt8) : go.GoInt)];
        (@:checkr _w ?? throw "null pointer dereference")._line[((@:checkr _w ?? throw "null pointer dereference")._i + (2 : go.GoInt) : go.GoInt)] = ("0123456789ABCDEF" : go.GoString)[((_b & (15 : go.GoUInt8) : go.GoUInt8) : go.GoInt)];
        (@:checkr _w ?? throw "null pointer dereference")._i = ((@:checkr _w ?? throw "null pointer dereference")._i + ((3 : go.GoInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L124"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _write( _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer>, _p:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L77"
        if (_p != null) for (__0 => _b in _p) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L78"
            if (((_b == (10 : go.GoUInt8)) || (_b == (13 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L80"
                if (((@:checkr _w ?? throw "null pointer dereference")._cr && (_b == (10 : go.GoUInt8)) : Bool)) {
                    (@:checkr _w ?? throw "null pointer dereference")._cr = false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L82"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L85"
                if (_b == ((13 : go.GoUInt8))) {
                    (@:checkr _w ?? throw "null pointer dereference")._cr = true;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L89"
                {
                    var _err = (_w._checkLastByte() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L90"
                        return _err;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L92"
                {
                    var _err = (_w._insertCRLF() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L93"
                        return _err;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L95"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L98"
            if ((@:checkr _w ?? throw "null pointer dereference")._i == ((75 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L99"
                {
                    var _err = (_w._insertSoftLineBreak() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L100"
                        return _err;
                    };
                };
            };
            (@:checkr _w ?? throw "null pointer dereference")._line[((@:checkr _w ?? throw "null pointer dereference")._i : go.GoInt)] = _b;
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L105"
            (@:checkr _w ?? throw "null pointer dereference")._i++;
            (@:checkr _w ?? throw "null pointer dereference")._cr = false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L109"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function close( _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer>):go.Error {
        @:recv var _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L68"
        {
            var _err = (_w._checkLastByte() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L69"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L72"
        return _w._flush();
    }
    @:keep
    @:tdfield
    static public function write( _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.mime.quotedprintable.Quotedprintable_writer.Writer> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L32"
        if (_p != null) for (_i => _b in _p) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L33"
            if ((((_b >= (33 : go.GoUInt8) : Bool) && (_b <= (126 : go.GoUInt8) : Bool) : Bool) && (_b != (61 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L36"
                continue;
            } else if ((go._internal.mime.quotedprintable.Quotedprintable__iswhitespace._isWhitespace(_b) || (!(@:checkr _w ?? throw "null pointer dereference").binary && (((_b == (10 : go.GoUInt8)) || (_b == (13 : go.GoUInt8)) : Bool)) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L38"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L41"
            if ((_i > _n : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L42"
                {
                    var _err = (_w._write((_p.__slice__(_n, _i) : go.Slice<go.GoUInt8>)) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L43"
                        return {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                            _n = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                    };
                };
                _n = _i;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L48"
            {
                var _err = (_w._encode(_b) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L49"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L51"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L54"
        if (_n == ((_p.length))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L55"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L58"
        {
            var _err = (_w._write((_p.__slice__(_n) : go.Slice<go.GoUInt8>)) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L59"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/quotedprintable/writer.go#L62"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (_p.length), _1 : (null : go.Error) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
