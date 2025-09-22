package go._internal.io;
import go._internal.errors.Errors;
@:keep @:allow(go._internal.io.Io.T_discard_asInterface) class T_discard_static_extension {
    @:keep
    @:tdfield
    static public function readFrom( _:go._internal.io.Io_t_discard.T_discard, _r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _:go._internal.io.Io_t_discard.T_discard = _?.__copy__();
        var _n = (0 : go.GoInt64), _err = (null : go.Error);
        var _bufp = (go.Go.typeAssert(go._internal.io.Io__blackholepool._blackHolePool.get(), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>);
        var _readSize = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L657"
        while (true) {
            {
                var __tmp__ = _r.read((_bufp : go.Slice<go.GoUInt8>));
                _readSize = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            _n = (_n + ((_readSize : go.GoInt64)) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L660"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L661"
                go._internal.io.Io__blackholepool._blackHolePool.put(new go.AnyInterface(_bufp, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }))));
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L662"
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
                    //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L663"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L665"
                return { _0 : _n, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function writeString( _:go._internal.io.Io_t_discard.T_discard, _s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _:go._internal.io.Io_t_discard.T_discard = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L644"
        return { _0 : (_s.length), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function write( _:go._internal.io.Io_t_discard.T_discard, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _:go._internal.io.Io_t_discard.T_discard = _?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/io/io.go#L640"
        return { _0 : (_p.length), _1 : (null : go.Error) };
    }
}
