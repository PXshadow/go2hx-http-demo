package go._internal.mime.multipart;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.strings.Strings;
import go._internal.bufio.Bufio;
import go._internal.mime.quotedprintable.Quotedprintable;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.rand.Rand;
import go._internal.fmt.Fmt;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.mime.Mime;
import go._internal.net.textproto.Textproto;
import go._internal.sort.Sort;
@:keep @:allow(go._internal.mime.multipart.Multipart.Reader_asInterface) class Reader_static_extension {
    @:keep
    @:tdfield
    static public function _isBoundaryDelimiterLine( _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>, _line:go.Slice<go.GoUInt8>):Bool {
        @:recv var _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader> = _r;
        var _ret = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L463"
        if (!go._internal.bytes.Bytes_hasprefix.hasPrefix(_line, (@:checkr _r ?? throw "null pointer dereference")._dashBoundary)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L464"
            return _ret = false;
        };
        var _rest = (_line.__slice__(((@:checkr _r ?? throw "null pointer dereference")._dashBoundary.length)) : go.Slice<go.GoUInt8>);
        _rest = go._internal.mime.multipart.Multipart__skiplwspchar._skipLWSPChar(_rest);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L472"
        if ((((@:checkr _r ?? throw "null pointer dereference")._partsRead == ((0 : go.GoInt)) && (_rest.length) == ((1 : go.GoInt)) : Bool) && (_rest[(0 : go.GoInt)] == (10 : go.GoUInt8)) : Bool)) {
            (@:checkr _r ?? throw "null pointer dereference")._nl = ((@:checkr _r ?? throw "null pointer dereference")._nl.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
            (@:checkr _r ?? throw "null pointer dereference")._nlDashBoundary = ((@:checkr _r ?? throw "null pointer dereference")._nlDashBoundary.__slice__((1 : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L476"
        return _ret = go._internal.bytes.Bytes_equal.equal(_rest, (@:checkr _r ?? throw "null pointer dereference")._nl);
    }
    @:keep
    @:tdfield
    static public function _isFinalBoundary( _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>, _line:go.Slice<go.GoUInt8>):Bool {
        @:recv var _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L448"
        if (!go._internal.bytes.Bytes_hasprefix.hasPrefix(_line, (@:checkr _r ?? throw "null pointer dereference")._dashBoundaryDash)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L449"
            return false;
        };
        var _rest = (_line.__slice__(((@:checkr _r ?? throw "null pointer dereference")._dashBoundaryDash.length)) : go.Slice<go.GoUInt8>);
        _rest = go._internal.mime.multipart.Multipart__skiplwspchar._skipLWSPChar(_rest);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L453"
        return ((_rest.length == (0 : go.GoInt)) || go._internal.bytes.Bytes_equal.equal(_rest, (@:checkr _r ?? throw "null pointer dereference")._nl) : Bool);
    }
    @:keep
    @:tdfield
    static public function _nextPart( _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>, _rawPart:Bool, _maxMIMEHeaderSize:go.GoInt64, _maxMIMEHeaders:go.GoInt64):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_part.Part>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L385"
        if (({
            final value = (@:checkr _r ?? throw "null pointer dereference")._currentPart;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L386"
            (@:checkr _r ?? throw "null pointer dereference")._currentPart.close();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L388"
        if (((@:checkr _r ?? throw "null pointer dereference")._dashBoundary : go.GoString) == (("--" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L389"
            return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("multipart: boundary is empty" : go.GoString)) };
        };
        var _expectNewPart = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L392"
        while (true) {
            var __tmp__ = (@:checkr _r ?? throw "null pointer dereference")._bufReader.readSlice((10 : go.GoUInt8)), _line:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L395"
            if (((({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }) == ({
                final __t__ = go._internal.io.Io_eof.eOF;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            })) && _r._isFinalBoundary(_line) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L401"
                return { _0 : null, _1 : go._internal.io.Io_eof.eOF };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L403"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L404"
                return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("multipart: NextPart: %w" : go.GoString), ({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                })) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L407"
            if (_r._isBoundaryDelimiterLine(_line)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L408"
                (@:checkr _r ?? throw "null pointer dereference")._partsRead++;
                var __tmp__ = go._internal.mime.multipart.Multipart__newpart._newPart(_r, _rawPart, _maxMIMEHeaderSize, _maxMIMEHeaders), _bp:go.Ref<go._internal.mime.multipart.Multipart_part.Part> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L410"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L411"
                    return { _0 : null, _1 : _err };
                };
                (@:checkr _r ?? throw "null pointer dereference")._currentPart = _bp;
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L414"
                return { _0 : _bp, _1 : (null : go.Error) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L417"
            if (_r._isFinalBoundary(_line)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L419"
                return { _0 : null, _1 : go._internal.io.Io_eof.eOF };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L422"
            if (_expectNewPart) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L423"
                return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("multipart: expecting a new Part; got line %q" : go.GoString), new go.AnyInterface((_line : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L426"
            if ((@:checkr _r ?? throw "null pointer dereference")._partsRead == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L428"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L435"
            if (go._internal.bytes.Bytes_equal.equal(_line, (@:checkr _r ?? throw "null pointer dereference")._nl)) {
                _expectNewPart = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L437"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L440"
            return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("multipart: unexpected line in Next(): %q" : go.GoString), new go.AnyInterface(_line, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })))) };
        };
    }
    @:keep
    @:tdfield
    static public function nextRawPart( _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_part.Part>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L381"
        return _r._nextPart(true, (10485760i64 : go.GoInt64), go._internal.mime.multipart.Multipart__maxmimeheaders._maxMIMEHeaders());
    }
    @:keep
    @:tdfield
    static public function nextPart( _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_part.Part>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/multipart.go#L372"
        return _r._nextPart(false, (10485760i64 : go.GoInt64), go._internal.mime.multipart.Multipart__maxmimeheaders._maxMIMEHeaders());
    }
    @:keep
    @:tdfield
    static public function _readForm( _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>, _maxMemory:go.GoInt64):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader> = _r;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _0 = (null : go.Ref<go._internal.mime.multipart.Multipart_form.Form>), _err = (null : go.Error);
        try {
            var _form = (go.Go.setRef((new go._internal.mime.multipart.Multipart_form.Form((({
                final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go.GoMap<go.GoString, go.Slice<go.GoString>>), (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>>) : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>>)) : go._internal.mime.multipart.Multipart_form.Form), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_formdotform.__type__godot_internaldotmimedotmultipartdotMultipart_formdotForm })) : go.Ref<go._internal.mime.multipart.Multipart_form.Form>);
            var _file:go.Ref<go._internal.os.Os_file.File> = (null : go.Ref<go._internal.os.Os_file.File>), _fileOff:go.GoInt64 = (0 : go.GoInt64);
            var _numDiskFiles = (0 : go.GoInt);
            var _combineFiles = (true : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L49"
            if (go._internal.mime.multipart.Multipart__multipartfiles._multipartFiles.value() == (("distinct" : go.GoString))) {
                _combineFiles = false;
            };
            var _maxParts = (1000 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L54"
            {
                var _s = (go._internal.mime.multipart.Multipart__multipartmaxparts._multipartMaxParts.value()?.__copy__() : go.GoString);
                if (_s != ((go.Go.str() : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L55"
                    {
                        var __tmp__ = go._internal.strconv.Strconv_atoi.atoi(_s?.__copy__()), _v:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                        if (((_err == null) && (_v >= (0 : go.GoInt) : Bool) : Bool)) {
                            _maxParts = _v;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L57"
                            go._internal.mime.multipart.Multipart__multipartmaxparts._multipartMaxParts.incNonDefault();
                        };
                    };
                };
            };
            var _maxHeaders = (go._internal.mime.multipart.Multipart__maxmimeheaders._maxMIMEHeaders() : go.GoInt64);
            {
                __deferstack__.unshift({ ran : false, f : () -> ({
                    var a = function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L63"
                        if (({
                            final value = _file;
                            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                        })) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L64"
                            {
                                var _cerr = (_file.close() : go.Error);
                                if (_err == null) {
                                    _err = _cerr;
                                };
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L68"
                        if ((_combineFiles && (_numDiskFiles > (1 : go.GoInt) : Bool) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L69"
                            if ((@:checkr _form ?? throw "null pointer dereference").file != null) for (__0 => _fhs in (@:checkr _form ?? throw "null pointer dereference").file) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L70"
                                if (_fhs != null) for (__1 => _fh in _fhs) {
                                    (@:checkr _fh ?? throw "null pointer dereference")._tmpshared = true;
                                };
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L75"
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L76"
                            _form.removeAll();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L77"
                            if (({
                                final value = _file;
                                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                            })) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L78"
                                go._internal.os.Os_remove.remove(_file.name()?.__copy__());
                            };
                        };
                    };
                    a();
                }) });
            };
            var _maxFileMemoryBytes = (_maxMemory : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L97"
            if (_maxFileMemoryBytes == ((9223372036854775807i64 : go.GoInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L98"
                _maxFileMemoryBytes--;
            };
            var _maxMemoryBytes = (_maxMemory + (10485760i64 : go.GoInt64) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L101"
            if ((_maxMemoryBytes <= (0i64 : go.GoInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L102"
                if ((_maxMemory < (0i64 : go.GoInt64) : Bool)) {
                    _maxMemoryBytes = (0i64 : go.GoInt64);
                } else {
                    _maxMemoryBytes = (9223372036854775807i64 : go.GoInt64);
                };
            };
            var _copyBuf:go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L109"
            while (true) {
                var __tmp__ = _r._nextPart(false, _maxMemoryBytes, _maxHeaders), _p:go.Ref<go._internal.mime.multipart.Multipart_part.Part> = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L111"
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
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L112"
                    break;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L114"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L115"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                            _0 = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _0 = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L117"
                if ((_maxParts <= (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L118"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.mime.multipart.Multipart_errmessagetoolarge.errMessageTooLarge };
                            _0 = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _0 = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L120"
                _maxParts--;
                var _name = (_p.formName()?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L123"
                if (_name == ((go.Go.str() : go.GoString))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L124"
                    continue;
                };
                var _filename = (_p.fileName()?.__copy__() : go.GoString);
                {};
                _maxMemoryBytes = (_maxMemoryBytes - ((_name.length : go.GoInt64)) : go.GoInt64);
                _maxMemoryBytes = (_maxMemoryBytes - ((200i64 : go.GoInt64)) : go.GoInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L134"
                if ((_maxMemoryBytes < (0i64 : go.GoInt64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L137"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.mime.multipart.Multipart_errmessagetoolarge.errMessageTooLarge };
                            _0 = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _0 = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                var _b:go._internal.bytes.Bytes_buffer.Buffer = ({} : go._internal.bytes.Bytes_buffer.Buffer);
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L142"
                if (_filename == ((go.Go.str() : go.GoString))) {
                    var __tmp__ = go._internal.io.Io_copyn.copyN(go.Go.asInterface((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), go.Go.asInterface(_p, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_partdotpart.__type__godot_internaldotmimedotmultipartdotMultipart_partdotPart })), (_maxMemoryBytes + (1i64 : go.GoInt64) : go.GoInt64)), _n:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L145"
                    if (((_err != null) && (({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) != ({
                        final __t__ = go._internal.io.Io_eof.eOF;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    })) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L146"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                                _0 = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                            _0 = __ret__._0;
                            _err = __ret__._1;
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                    _maxMemoryBytes = (_maxMemoryBytes - (_n) : go.GoInt64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L149"
                    if ((_maxMemoryBytes < (0i64 : go.GoInt64) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L150"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.mime.multipart.Multipart_errmessagetoolarge.errMessageTooLarge };
                                _0 = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                            _0 = __ret__._0;
                            _err = __ret__._1;
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                    (@:checkr _form ?? throw "null pointer dereference").value[_name] = (((@:checkr _form ?? throw "null pointer dereference").value[_name] ?? (null : go.Slice<go.GoString>)).__append__((_b.string() : go.GoString)?.__copy__()) : go.Slice<go.GoString>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L153"
                    continue;
                };
                {};
                _maxMemoryBytes = (_maxMemoryBytes - (go._internal.mime.multipart.Multipart__mimeheadersize._mimeHeaderSize((@:checkr _p ?? throw "null pointer dereference").header)) : go.GoInt64);
                _maxMemoryBytes = (_maxMemoryBytes - ((200i64 : go.GoInt64)) : go.GoInt64);
                _maxMemoryBytes = (_maxMemoryBytes - ((100i64 : go.GoInt64)) : go.GoInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L161"
                if ((_maxMemoryBytes < (0i64 : go.GoInt64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L162"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.mime.multipart.Multipart_errmessagetoolarge.errMessageTooLarge };
                            _0 = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _0 = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L164"
                if ((@:checkr _p ?? throw "null pointer dereference").header != null) for (__0 => _v in (@:checkr _p ?? throw "null pointer dereference").header) {
                    _maxHeaders = (_maxHeaders - ((_v.length : go.GoInt64)) : go.GoInt64);
                };
                var _fh = (go.Go.setRef(({ filename : _filename?.__copy__(), header : (@:checkr _p ?? throw "null pointer dereference").header } : go._internal.mime.multipart.Multipart_fileheader.FileHeader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_fileheaderdotfileheader.__type__godot_internaldotmimedotmultipartdotMultipart_fileheaderdotFileHeader })) : go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>);
                var __tmp__ = go._internal.io.Io_copyn.copyN(go.Go.asInterface((go.Go.setRef(_b, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })), go.Go.asInterface(_p, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_partdotpart.__type__godot_internaldotmimedotmultipartdotMultipart_partdotPart })), (_maxFileMemoryBytes + (1i64 : go.GoInt64) : go.GoInt64)), _n:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L172"
                if (((_err != null) && (({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) != ({
                    final __t__ = go._internal.io.Io_eof.eOF;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                })) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L173"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                            _0 = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _0 = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L175"
                if ((_n > _maxFileMemoryBytes : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L176"
                    if (({
                        final value = _file;
                        (value == null || (value : Dynamic).__nil__);
                    })) {
                        {
                            var __tmp__ = go._internal.os.Os_createtemp.createTemp((@:checkr _r ?? throw "null pointer dereference")._tempDir?.__copy__(), ("multipart-" : go.GoString));
                            _file = @:tmpset0 __tmp__._0;
                            _err = @:tmpset0 __tmp__._1;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L178"
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L179"
                            {
                                final __ret__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                                    _0 = __tmp__._0;
                                    _err = __tmp__._1;
                                    __tmp__;
                                };
                                _0 = __ret__._0;
                                _err = __ret__._1;
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return __ret__;
                            };
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L182"
                    _numDiskFiles++;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L183"
                    {
                        var __tmp__ = _file.write(_b.bytes()), __1:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L184"
                            {
                                final __ret__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = {
                                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                                    _0 = __tmp__._0;
                                    _err = __tmp__._1;
                                    __tmp__;
                                };
                                _0 = __ret__._0;
                                _err = __ret__._1;
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return __ret__;
                            };
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L186"
                    if (_copyBuf == null) {
                        _copyBuf = (new go.Slice<go.GoUInt8>((32768 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                    };
                    {};
                    var __tmp__ = go._internal.io.Io_copybuffer.copyBuffer(go.Go.asInterface((new go._internal.mime.multipart.Multipart_t__readform___localname___writeronly_5240.T__readForm___localname___writerOnly_5240(go.Go.asInterface(_file, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotosdotos_filedotfile.__type__godot_internaldotosdotOs_filedotFile }))) : go._internal.mime.multipart.Multipart_t__readform___localname___writeronly_5240.T__readForm___localname___writerOnly_5240), _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_t__readform___localname___writeronly_5240dott__readform___localname___writeronly_5240.__type__godot_internaldotmimedotmultipartdotMultipart_t__readform___localname___writeronly_5240dotT__readForm___localname___writerOnly_5240), go.Go.asInterface(_p, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_partdotpart.__type__godot_internaldotmimedotmultipartdotMultipart_partdotPart })), _copyBuf), _remainingSize:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L192"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L193"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = {
                                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                                _0 = __tmp__._0;
                                _err = __tmp__._1;
                                __tmp__;
                            };
                            _0 = __ret__._0;
                            _err = __ret__._1;
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                    (@:checkr _fh ?? throw "null pointer dereference")._tmpfile = _file.name()?.__copy__();
                    (@:checkr _fh ?? throw "null pointer dereference").size = ((_b.len() : go.GoInt64) + _remainingSize : go.GoInt64);
                    (@:checkr _fh ?? throw "null pointer dereference")._tmpoff = _fileOff;
                    _fileOff = (_fileOff + ((@:checkr _fh ?? throw "null pointer dereference").size) : go.GoInt64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L199"
                    if (!_combineFiles) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L200"
                        {
                            var _err = (_file.close() : go.Error);
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L201"
                                {
                                    final __ret__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = {
                                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                                        _0 = __tmp__._0;
                                        _err = __tmp__._1;
                                        __tmp__;
                                    };
                                    _0 = __ret__._0;
                                    _err = __ret__._1;
                                    for (defer in __deferstack__) {
                                        if (defer.ran) continue;
                                        defer.ran = true;
                                        defer.f();
                                    };
                                    return __ret__;
                                };
                            };
                        };
                        _file = null;
                    };
                } else {
                    (@:checkr _fh ?? throw "null pointer dereference")._content = _b.bytes();
                    (@:checkr _fh ?? throw "null pointer dereference").size = ((@:checkr _fh ?? throw "null pointer dereference")._content.length : go.GoInt64);
                    _maxFileMemoryBytes = (_maxFileMemoryBytes - (_n) : go.GoInt64);
                    _maxMemoryBytes = (_maxMemoryBytes - (_n) : go.GoInt64);
                };
                (@:checkr _form ?? throw "null pointer dereference").file[_name] = (((@:checkr _form ?? throw "null pointer dereference").file[_name] ?? (null : go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>)).__append__(_fh) : go.Slice<go.Ref<go._internal.mime.multipart.Multipart_fileheader.FileHeader>>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L214"
            {
                final __ret__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } = { _0 : _form, _1 : (null : go.Error) };
                    _0 = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
                _0 = __ret__._0;
                _err = __ret__._1;
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : _0, _1 : _err };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : _0, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function readForm( _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>, _maxMemory:go.GoInt64):{ var _0 : go.Ref<go._internal.mime.multipart.Multipart_form.Form>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/mime/multipart/formdata.go#L33"
        return _r._readForm(_maxMemory);
    }
}
