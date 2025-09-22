package go._internal.crypto.cipher;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
function _sliceForAppend(_in:go.Slice<go.GoUInt8>, _n:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Slice<go.GoUInt8>; } {
        var _head = (null : go.Slice<go.GoUInt8>), _tail = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L358"
        {
            var _total = ((_in.length) + _n : go.GoInt);
            if ((_in.capacity >= _total : Bool)) {
                _head = (_in.__slice__(0, _total) : go.Slice<go.GoUInt8>);
            } else {
                _head = (new go.Slice<go.GoUInt8>((_total : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L362"
                _head.__copyTo__(_in);
            };
        };
        _tail = (_head.__slice__((_in.length)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/cipher/gcm.go#L365"
        return { _0 : _head, _1 : _tail };
    }
