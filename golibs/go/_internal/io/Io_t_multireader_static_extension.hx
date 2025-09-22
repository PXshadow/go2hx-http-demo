package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.T_multiReader_asInterface) class T_multiReader_static_extension {
    @:keep
    @:tdfield
    static public function _writeToWithBuffer( _mr:go.Ref<go._internal.io.Io_t_multireader.T_multiReader>, _w:go._internal.io.Io_writer.Writer, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _mr:go.Ref<go._internal.io.Io_t_multireader.T_multiReader> = _mr;
        var _sum = (0 : go.GoInt64), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L49"
        if ((@:checkr _mr ?? throw "null pointer dereference")._readers != null) for (_i => _r in (@:checkr _mr ?? throw "null pointer dereference")._readers) {
            var _n:go.GoInt64 = (0 : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L51"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _r;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_t_multireaderdott_multireader.__type__godot_internaldotiodotIo_t_multireaderdotT_multiReader })) : go.Ref<go._internal.io.Io_t_multireader.T_multiReader>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.io.Io_t_multireader.T_multiReader>), _1 : false };
                }, _subMr = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    {
                        var __tmp__ = _subMr._writeToWithBuffer(_w, _buf);
                        _n = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                } else {
                    {
                        var __tmp__ = go._internal.io.Io__copybuffer._copyBuffer(_w, _r, _buf);
                        _n = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                };
            };
            _sum = (_sum + (_n) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L57"
            if (_err != null) {
                (@:checkr _mr ?? throw "null pointer dereference")._readers = ((@:checkr _mr ?? throw "null pointer dereference")._readers.__slice__(_i) : go.Slice<go._internal.io.Io_reader.Reader>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L59"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _sum, _1 : _err };
                    _sum = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
            (@:checkr _mr ?? throw "null pointer dereference")._readers[(_i : go.GoInt)] = (null : go._internal.io.Io_reader.Reader);
        };
        (@:checkr _mr ?? throw "null pointer dereference")._readers = (null : go.Slice<go._internal.io.Io_reader.Reader>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L64"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _sum, _1 : (null : go.Error) };
            _sum = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function writeTo( _mr:go.Ref<go._internal.io.Io_t_multireader.T_multiReader>, _w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _mr:go.Ref<go._internal.io.Io_t_multireader.T_multiReader> = _mr;
        var _sum = (0 : go.GoInt64), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L45"
        return ({
            @:explicitConversion final __tmp__ = _mr._writeToWithBuffer(_w, (new go.Slice<go.GoUInt8>((32768 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>));
            { _0 : __tmp__._0, _1 : __tmp__._1 };
        });
    }
    @:keep
    @:tdfield
    static public function read( _mr:go.Ref<go._internal.io.Io_t_multireader.T_multiReader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _mr:go.Ref<go._internal.io.Io_t_multireader.T_multiReader> = _mr;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L18"
        while ((((@:checkr _mr ?? throw "null pointer dereference")._readers.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L20"
            if (((@:checkr _mr ?? throw "null pointer dereference")._readers.length) == ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L21"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(({
                            final __t__ = (@:checkr _mr ?? throw "null pointer dereference")._readers[(0 : go.GoInt)];
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_t_multireaderdott_multireader.__type__godot_internaldotiodotIo_t_multireaderdotT_multiReader })) : go.Ref<go._internal.io.Io_t_multireader.T_multiReader>), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go.Ref<go._internal.io.Io_t_multireader.T_multiReader>), _1 : false };
                    }, _r = __tmp__._0, _ok = __tmp__._1;
                    if (_ok) {
                        (@:checkr _mr ?? throw "null pointer dereference")._readers = (@:checkr _r ?? throw "null pointer dereference")._readers;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L23"
                        continue;
                    };
                };
            };
            {
                var __tmp__ = (@:checkr _mr ?? throw "null pointer dereference")._readers[(0 : go.GoInt)].read(_p);
                _n = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L27"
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
                (@:checkr _mr ?? throw "null pointer dereference")._readers[(0 : go.GoInt)] = go.Go.asInterface((new go._internal.io.Io_t_eofreader.T_eofReader() : go._internal.io.Io_t_eofreader.T_eofReader), _internal.gotype.Gotype___type__godot_internaldotiodotio_t_eofreaderdott_eofreader.__type__godot_internaldotiodotIo_t_eofreaderdotT_eofReader);
                (@:checkr _mr ?? throw "null pointer dereference")._readers = ((@:checkr _mr ?? throw "null pointer dereference")._readers.__slice__((1 : go.GoInt)) : go.Slice<go._internal.io.Io_reader.Reader>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L33"
            if (((_n > (0 : go.GoInt) : Bool) || (({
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L34"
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
                })) && (((@:checkr _mr ?? throw "null pointer dereference")._readers.length) > (0 : go.GoInt) : Bool) : Bool)) {
                    _err = (null : go.Error);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L38"
                return { _0 : _n, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/multi.go#L41"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
