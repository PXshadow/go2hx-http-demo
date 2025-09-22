package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
function _scanSign(_r:go._internal.io.Io_bytescanner.ByteScanner):{ var _0 : Bool; var _1 : go.Error; } {
        var _neg = false, _err = (null : go.Error);
        var _ch:go.GoUInt8 = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L199"
        {
            {
                var __tmp__ = _r.readByte();
                _ch = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L200"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : _err };
                    _neg = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L202"
        {
            final __value__ = _ch;
            if (__value__ == ((45 : go.GoUInt8))) {
                _neg = true;
            } else if (__value__ == ((43 : go.GoUInt8))) {} else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L208"
                _r.unreadByte();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/intconv.go#L210"
        return { _0 : _neg, _1 : _err };
    }
