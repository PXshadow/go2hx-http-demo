package _internal.golangdotorg.x.crypto.chacha20poly1305;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.internal.alias.Alias;
import _internal.golangdotorg.x.crypto.chacha20.Chacha20;
import _internal.golangdotorg.x.crypto.internal.poly1305.Poly1305;
function _sliceForAppend(_in:go.Slice<go.GoUInt8>, _n:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Slice<go.GoUInt8>; } {
        var _head = (null : go.Slice<go.GoUInt8>), _tail = (null : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L90"
        {
            var _total = ((_in.length) + _n : go.GoInt);
            if ((_in.capacity >= _total : Bool)) {
                _head = (_in.__slice__(0, _total) : go.Slice<go.GoUInt8>);
            } else {
                _head = (new go.Slice<go.GoUInt8>((_total : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L94"
                _head.__copyTo__(_in);
            };
        };
        _tail = (_head.__slice__((_in.length)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/chacha20poly1305/chacha20poly1305.go#L97"
        return { _0 : _head, _1 : _tail };
    }
