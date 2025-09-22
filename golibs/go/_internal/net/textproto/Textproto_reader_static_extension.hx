package go._internal.net.textproto;
import go._internal.strconv.Strconv;
import go._internal.bytes.Bytes;
import go._internal.errors.Errors;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.net.Net;
import go._internal.strings.Strings;
import go._internal.io.Io;
@:keep @:allow(go._internal.net.textproto.Textproto.Reader_asInterface) class Reader_static_extension {
    @:keep
    @:tdfield
    static public function _upcomingHeaderKeys( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>):go.GoInt {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L602"
        (@:checkr _r ?? throw "null pointer dereference").r.peek((1 : go.GoInt));
        var _s = ((@:checkr _r ?? throw "null pointer dereference").r.buffered() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L604"
        if (_s == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L605"
            return _n;
        };
        var __tmp__ = (@:checkr _r ?? throw "null pointer dereference").r.peek(_s), _peek:go.Slice<go.GoUInt8> = __tmp__._0, __0:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L608"
        while ((((_peek.length) > (0 : go.GoInt) : Bool) && (_n < (1000 : go.GoInt) : Bool) : Bool)) {
            var _line:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
            {
                var __tmp__ = go._internal.bytes.Bytes_cut.cut(_peek, go._internal.net.textproto.Textproto__nl._nl);
                _line = @:tmpset0 __tmp__._0;
                _peek = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L611"
            if (((_line.length == (0 : go.GoInt)) || (((_line.length == (1 : go.GoInt)) && (_line[(0 : go.GoInt)] == (13 : go.GoUInt8)) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L613"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L615"
            if (((_line[(0 : go.GoInt)] == (32 : go.GoUInt8)) || (_line[(0 : go.GoInt)] == (9 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L617"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L619"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L621"
        return _n;
    }
    @:keep
    @:tdfield
    static public function readMIMEHeader( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>):{ var _0 : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L482"
        return go._internal.net.textproto.Textproto__readmimeheader._readMIMEHeader(_r, (9223372036854775807i64 : go.GoInt64), (9223372036854775807i64 : go.GoInt64));
    }
    @:keep
    @:tdfield
    static public function readDotLines( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        var _v:go.Slice<go.GoString> = (null : go.Slice<go.GoString>);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L438"
        while (true) {
            var _line:go.GoString = ("" : go.GoString);
            {
                var __tmp__ = _r.readLine();
                _line = @:tmpset0 __tmp__._0?.__copy__();
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L441"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L442"
                if (({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == (({
                    final __t__ = go._internal.io.Io_eof.eOF;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }))) {
                    _err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L445"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L449"
            if ((((_line.length) > (0 : go.GoInt) : Bool) && (_line[(0 : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L450"
                if ((_line.length) == ((1 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L451"
                    break;
                };
                _line = (_line.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
            };
            _v = (_v.__append__(_line?.__copy__()) : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L457"
        return { _0 : _v, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function readDotBytes( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L425"
        return go._internal.io.Io_readall.readAll(_r.dotReader());
    }
    @:keep
    @:tdfield
    static public function _closeDot( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>):Void {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L410"
        if (({
            final value = (@:checkr _r ?? throw "null pointer dereference")._dot;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L411"
            return;
        };
        var _buf = (new go.Slice<go.GoUInt8>((128 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L414"
        while (({
            final value = (@:checkr _r ?? throw "null pointer dereference")._dot;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L417"
            (@:checkr _r ?? throw "null pointer dereference")._dot.read(_buf);
        };
    }
    @:keep
    @:tdfield
    static public function dotReader( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>):go._internal.io.Io_reader.Reader {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L309"
        _r._closeDot();
        (@:checkr _r ?? throw "null pointer dereference")._dot = (go.Go.setRef(({ _r : _r } : go._internal.net.textproto.Textproto_t_dotreader.T_dotReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_t_dotreaderdott_dotreader.__type__godot_internaldotnetdottextprotodotTextproto_t_dotreaderdotT_dotReader })) : go.Ref<go._internal.net.textproto.Textproto_t_dotreader.T_dotReader>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L311"
        return go.Go.asInterface((@:checkr _r ?? throw "null pointer dereference")._dot, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_t_dotreaderdott_dotreader.__type__godot_internaldotnetdottextprotodotTextproto_t_dotreaderdotT_dotReader }));
    }
    @:keep
    @:tdfield
    static public function readResponse( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>, _expectCode:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        var _code = (0 : go.GoInt), _message = ("" : go.GoString), _err = (null : go.Error);
        var __tmp__ = _r._readCodeLine(_expectCode), _code:go.GoInt = __tmp__._0, _continued:Bool = __tmp__._1, _message:go.GoString = __tmp__._2, _err:go.Error = __tmp__._3;
        var _multi = (_continued : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L269"
        while (_continued) {
            var __tmp__ = _r.readLine(), _line:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L271"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L272"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : _err };
                    _code = __tmp__._0;
                    _message = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
            var _code2:go.GoInt = (0 : go.GoInt);
            var _moreMessage:go.GoString = ("" : go.GoString);
            {
                var __tmp__ = go._internal.net.textproto.Textproto__parsecodeline._parseCodeLine(_line?.__copy__(), (0 : go.GoInt));
                _code2 = @:tmpset0 __tmp__._0;
                _continued = @:tmpset0 __tmp__._1;
                _moreMessage = @:tmpset0 __tmp__._2?.__copy__();
                _err = @:tmpset0 __tmp__._3;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L278"
            if (((_err != null) || (_code2 != _code) : Bool)) {
                _message = (_message + ((("\n" : go.GoString) + go._internal.strings.Strings_trimright.trimRight(_line?.__copy__(), ("\r\n" : go.GoString))?.__copy__() : go.GoString))?.__copy__() : go.GoString);
                _continued = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L281"
                continue;
            };
            _message = (_message + ((("\n" : go.GoString) + _moreMessage?.__copy__() : go.GoString))?.__copy__() : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L285"
        if (((_err != null && _multi : Bool) && (_message != (go.Go.str() : go.GoString)) : Bool)) {
            _err = go.Go.asInterface((go.Go.setRef((new go._internal.net.textproto.Textproto_error.Error(_code, _message?.__copy__()) : go._internal.net.textproto.Textproto_error.Error), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_errordoterror.__type__godot_internaldotnetdottextprotodotTextproto_errordotError })) : go.Ref<go._internal.net.textproto.Textproto_error.Error>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_errordoterror.__type__godot_internaldotnetdottextprotodotTextproto_errordotError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L289"
        return { _0 : _code, _1 : _message, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function readCodeLine( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>, _expectCode:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        var _code = (0 : go.GoInt), _message = ("" : go.GoString), _err = (null : go.Error);
        var __tmp__ = _r._readCodeLine(_expectCode), _code:go.GoInt = __tmp__._0, _continued:Bool = __tmp__._1, _message:go.GoString = __tmp__._2, _err:go.Error = __tmp__._3;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L234"
        if (((_err == null) && _continued : Bool)) {
            _err = go.Go.asInterface(((("unexpected multi-line response: " : go.GoString) + _message?.__copy__() : go.GoString) : go._internal.net.textproto.Textproto_protocolerror.ProtocolError), _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_protocolerrordotprotocolerror.__type__godot_internaldotnetdottextprotodotTextproto_protocolerrordotProtocolError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L237"
        return { _0 : _code, _1 : _message, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function _readCodeLine( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>, _expectCode:go.GoInt):{ var _0 : go.GoInt; var _1 : Bool; var _2 : go.GoString; var _3 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        var _code = (0 : go.GoInt), _continued = false, _message = ("" : go.GoString), _err = (null : go.Error);
        var __tmp__ = _r.readLine(), _line:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L189"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L190"
            return { _0 : _code, _1 : _continued, _2 : _message, _3 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L192"
        return go._internal.net.textproto.Textproto__parsecodeline._parseCodeLine(_line?.__copy__(), _expectCode);
    }
    @:keep
    @:tdfield
    static public function _skipSpace( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>):go.GoInt {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        var _n = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L172"
        while (true) {
            var __tmp__ = (@:checkr _r ?? throw "null pointer dereference").r.readByte(), _c:go.GoUInt8 = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L174"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L176"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L178"
            if (((_c != (32 : go.GoUInt8)) && (_c != (9 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L179"
                (@:checkr _r ?? throw "null pointer dereference").r.unreadByte();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L180"
                break;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L182"
            _n++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L184"
        return _n;
    }
    @:keep
    @:tdfield
    static public function _readContinuedLineSlice( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>, _validateFirstLine:go.Slice<go.GoUInt8> -> go.Error):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L124"
        if (_validateFirstLine == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L125"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : go._internal.fmt.Fmt_errorf.errorf(("missing validateFirstLine func" : go.GoString)) };
        };
        var __tmp__ = _r._readLineSlice(), _line:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L130"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L131"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L133"
        if ((_line.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L134"
            return { _0 : _line, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L137"
        {
            var _err = (_validateFirstLine(_line) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L138"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L145"
        if (((@:checkr _r ?? throw "null pointer dereference").r.buffered() > (1 : go.GoInt) : Bool)) {
            var __tmp__ = (@:checkr _r ?? throw "null pointer dereference").r.peek((2 : go.GoInt)), _peek:go.Slice<go.GoUInt8> = __tmp__._0, __0:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L147"
            if (((((_peek.length) > (0 : go.GoInt) : Bool) && ((go._internal.net.textproto.Textproto__isasciiletter._isASCIILetter(_peek[(0 : go.GoInt)]) || (_peek[(0 : go.GoInt)] == (10 : go.GoUInt8)) : Bool)) : Bool) || (((_peek.length) == ((2 : go.GoInt)) && _peek[(0 : go.GoInt)] == ((13 : go.GoUInt8)) : Bool) && _peek[(1 : go.GoInt)] == ((10 : go.GoUInt8)) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L149"
                return { _0 : go._internal.net.textproto.Textproto__trim._trim(_line), _1 : (null : go.Error) };
            };
        };
        (@:checkr _r ?? throw "null pointer dereference")._buf = (((@:checkr _r ?? throw "null pointer dereference")._buf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__(...(go._internal.net.textproto.Textproto__trim._trim(_line) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L158"
        while ((_r._skipSpace() > (0 : go.GoInt) : Bool)) {
            var __tmp__ = _r._readLineSlice(), _line:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L160"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L161"
                break;
            };
            (@:checkr _r ?? throw "null pointer dereference")._buf = ((@:checkr _r ?? throw "null pointer dereference")._buf.__append__((32 : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            (@:checkr _r ?? throw "null pointer dereference")._buf = ((@:checkr _r ?? throw "null pointer dereference")._buf.__append__(...(go._internal.net.textproto.Textproto__trim._trim(_line) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L166"
        return { _0 : (@:checkr _r ?? throw "null pointer dereference")._buf, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function readContinuedLineBytes( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        var __tmp__ = _r._readContinuedLineSlice(go._internal.net.textproto.Textproto__novalidation._noValidation), _line:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L113"
        if (_line != null) {
            _line = go._internal.bytes.Bytes_clone.clone(_line);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L116"
        return { _0 : _line, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function readContinuedLine( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        var __tmp__ = _r._readContinuedLineSlice(go._internal.net.textproto.Textproto__novalidation._noValidation), _line:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L92"
        return { _0 : (_line : go.GoString)?.__copy__(), _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _readLineSlice( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L53"
        _r._closeDot();
        var _line:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L55"
        while (true) {
            var __tmp__ = (@:checkr _r ?? throw "null pointer dereference").r.readLine(), _l:go.Slice<go.GoUInt8> = __tmp__._0, _more:Bool = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L57"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L58"
                return { _0 : (null : go.Slice<go.GoUInt8>), _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L61"
            if (((_line == null) && !_more : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L62"
                return { _0 : _l, _1 : (null : go.Error) };
            };
            _line = (_line.__append__(...(_l : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L65"
            if (!_more) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L66"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L69"
        return { _0 : _line, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function readLineBytes( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        var __tmp__ = _r._readLineSlice(), _line:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L46"
        if (_line != null) {
            _line = go._internal.bytes.Bytes_clone.clone(_line);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L49"
        return { _0 : _line, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function readLine( _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader>):{ var _0 : go.GoString; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.textproto.Textproto_reader.Reader> = _r;
        var __tmp__ = _r._readLineSlice(), _line:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/textproto/reader.go#L40"
        return { _0 : (_line : go.GoString)?.__copy__(), _1 : _err };
    }
}
