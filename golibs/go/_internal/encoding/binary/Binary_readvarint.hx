package go._internal.encoding.binary;
import go._internal.errors.Errors;
import go._internal.io.Io;
import go._internal.math.Math;
import go._internal.reflect.Reflect;
function readVarint(_r:go._internal.io.Io_bytereader.ByteReader):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        var __tmp__ = go._internal.encoding.binary.Binary_readuvarint.readUvarint(_r), _ux:go.GoUInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        var _x = ((_ux >> (1i64 : go.GoUInt64) : go.GoUInt64) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L162"
        if ((_ux & (1i64 : go.GoUInt64) : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            _x = (-1 ^ _x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/encoding/binary/varint.go#L165"
        return { _0 : _x, _1 : _err };
    }
