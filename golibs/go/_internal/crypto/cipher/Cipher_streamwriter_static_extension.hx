package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
@:keep @:allow(go._internal.crypto.cipher.Cipher.StreamWriter_asInterface) class StreamWriter_static_extension {
    @:keep
    @:tdfield
    static public function close( _w:go._internal.crypto.cipher.Cipher_streamwriter.StreamWriter):go.Error {
        @:recv var _w:go._internal.crypto.cipher.Cipher_streamwriter.StreamWriter = _w?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/io.go#L49"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _w.w;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotio_closerdotcloser.__type__godot_internaldotiodotIo_closerdotCloser) : go._internal.io.Io_closer.Closer), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.Io_closer.Closer), _1 : false };
            }, _c = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/io.go#L50"
                return _c.close();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/io.go#L52"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function write( _w:go._internal.crypto.cipher.Cipher_streamwriter.StreamWriter, _src:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go._internal.crypto.cipher.Cipher_streamwriter.StreamWriter = _w?.__copy__();
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        var _c = (new go.Slice<go.GoUInt8>((_src.length : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/io.go#L38"
        _w.s.xORKeyStream(_c, _src);
        {
            var __tmp__ = _w.w.write(_c);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/io.go#L40"
        if (((_n != (_src.length)) && (_err == null) : Bool)) {
            _err = go._internal.io.Io_errshortwrite.errShortWrite;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/io.go#L43"
        return { _0 : _n, _1 : _err };
    }
}
