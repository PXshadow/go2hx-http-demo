package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:keep @:allow(go._internal.crypto.des.Des.T_tripleDESCipher_asInterface) class T_tripleDESCipher_static_extension {
    @:keep
    @:tdfield
    static public function decrypt( _c:go.Ref<go._internal.crypto.des.Des_t_tripledescipher.T_tripleDESCipher>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.des.Des_t_tripledescipher.T_tripleDESCipher> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L123"
        if (((_src.length) < (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L124"
            throw new go.AnyInterface(("crypto/des: input not full block" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L126"
        if (((_dst.length) < (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L127"
            throw new go.AnyInterface(("crypto/des: output not full block" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L129"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap((_dst.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L130"
            throw new go.AnyInterface(("crypto/des: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _b = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint64(_src) : go.GoUInt64);
        _b = go._internal.crypto.des.Des__permuteinitialblock._permuteInitialBlock(_b);
        var __tv0 = ((_b >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32), __tv1 = (_b : go.GoUInt32);
var _right = __tv1, _left = __tv0;
        _left = (((_left << (1i64 : go.GoUInt64) : go.GoUInt32)) | ((_left >> (31i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        _right = (((_right << (1i64 : go.GoUInt64) : go.GoUInt32)) | ((_right >> (31i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L140"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (8 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = go._internal.crypto.des.Des__feistel._feistel(_left, _right, (@:checkr _c ?? throw "null pointer dereference")._cipher3._subkeys[((15 : go.GoInt) - ((2 : go.GoInt) * _i : go.GoInt) : go.GoInt)], (@:checkr _c ?? throw "null pointer dereference")._cipher3._subkeys[((15 : go.GoInt) - ((((2 : go.GoInt) * _i : go.GoInt) + (1 : go.GoInt) : go.GoInt)) : go.GoInt)]);
                    _left = @:tmpset0 __tmp__._0;
                    _right = @:tmpset0 __tmp__._1;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L143"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (8 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = go._internal.crypto.des.Des__feistel._feistel(_right, _left, (@:checkr _c ?? throw "null pointer dereference")._cipher2._subkeys[((2 : go.GoInt) * _i : go.GoInt)], (@:checkr _c ?? throw "null pointer dereference")._cipher2._subkeys[(((2 : go.GoInt) * _i : go.GoInt) + (1 : go.GoInt) : go.GoInt)]);
                    _right = @:tmpset0 __tmp__._0;
                    _left = @:tmpset0 __tmp__._1;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L146"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (8 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = go._internal.crypto.des.Des__feistel._feistel(_left, _right, (@:checkr _c ?? throw "null pointer dereference")._cipher1._subkeys[((15 : go.GoInt) - ((2 : go.GoInt) * _i : go.GoInt) : go.GoInt)], (@:checkr _c ?? throw "null pointer dereference")._cipher1._subkeys[((15 : go.GoInt) - ((((2 : go.GoInt) * _i : go.GoInt) + (1 : go.GoInt) : go.GoInt)) : go.GoInt)]);
                    _left = @:tmpset0 __tmp__._0;
                    _right = @:tmpset0 __tmp__._1;
                };
                _i++;
            };
        };
        _left = (((_left << (31i64 : go.GoUInt64) : go.GoUInt32)) | ((_left >> (1i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        _right = (((_right << (31i64 : go.GoUInt64) : go.GoUInt32)) | ((_right >> (1i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        var _preOutput = ((((_right : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64)) | (_left : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L154"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64(_dst, go._internal.crypto.des.Des__permutefinalblock._permuteFinalBlock(_preOutput));
    }
    @:keep
    @:tdfield
    static public function encrypt( _c:go.Ref<go._internal.crypto.des.Des_t_tripledescipher.T_tripleDESCipher>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.des.Des_t_tripledescipher.T_tripleDESCipher> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L88"
        if (((_src.length) < (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L89"
            throw new go.AnyInterface(("crypto/des: input not full block" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L91"
        if (((_dst.length) < (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L92"
            throw new go.AnyInterface(("crypto/des: output not full block" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L94"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap((_dst.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L95"
            throw new go.AnyInterface(("crypto/des: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _b = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint64(_src) : go.GoUInt64);
        _b = go._internal.crypto.des.Des__permuteinitialblock._permuteInitialBlock(_b);
        var __tv0 = ((_b >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32), __tv1 = (_b : go.GoUInt32);
var _right = __tv1, _left = __tv0;
        _left = (((_left << (1i64 : go.GoUInt64) : go.GoUInt32)) | ((_left >> (31i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        _right = (((_right << (1i64 : go.GoUInt64) : go.GoUInt32)) | ((_right >> (31i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L105"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (8 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = go._internal.crypto.des.Des__feistel._feistel(_left, _right, (@:checkr _c ?? throw "null pointer dereference")._cipher1._subkeys[((2 : go.GoInt) * _i : go.GoInt)], (@:checkr _c ?? throw "null pointer dereference")._cipher1._subkeys[(((2 : go.GoInt) * _i : go.GoInt) + (1 : go.GoInt) : go.GoInt)]);
                    _left = @:tmpset0 __tmp__._0;
                    _right = @:tmpset0 __tmp__._1;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L108"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (8 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = go._internal.crypto.des.Des__feistel._feistel(_right, _left, (@:checkr _c ?? throw "null pointer dereference")._cipher2._subkeys[((15 : go.GoInt) - ((2 : go.GoInt) * _i : go.GoInt) : go.GoInt)], (@:checkr _c ?? throw "null pointer dereference")._cipher2._subkeys[((15 : go.GoInt) - ((((2 : go.GoInt) * _i : go.GoInt) + (1 : go.GoInt) : go.GoInt)) : go.GoInt)]);
                    _right = @:tmpset0 __tmp__._0;
                    _left = @:tmpset0 __tmp__._1;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L111"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (8 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = go._internal.crypto.des.Des__feistel._feistel(_left, _right, (@:checkr _c ?? throw "null pointer dereference")._cipher3._subkeys[((2 : go.GoInt) * _i : go.GoInt)], (@:checkr _c ?? throw "null pointer dereference")._cipher3._subkeys[(((2 : go.GoInt) * _i : go.GoInt) + (1 : go.GoInt) : go.GoInt)]);
                    _left = @:tmpset0 __tmp__._0;
                    _right = @:tmpset0 __tmp__._1;
                };
                _i++;
            };
        };
        _left = (((_left << (31i64 : go.GoUInt64) : go.GoUInt32)) | ((_left >> (1i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        _right = (((_right << (31i64 : go.GoUInt64) : go.GoUInt32)) | ((_right >> (1i64 : go.GoUInt64) : go.GoUInt32)) : go.GoUInt32);
        var _preOutput = ((((_right : go.GoUInt64) << (32i64 : go.GoUInt64) : go.GoUInt64)) | (_left : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L119"
        go._internal.encoding.binary.Binary_bigendian.bigEndian.putUint64(_dst, go._internal.crypto.des.Des__permutefinalblock._permuteFinalBlock(_preOutput));
    }
    @:keep
    @:tdfield
    static public function blockSize( _c:go.Ref<go._internal.crypto.des.Des_t_tripledescipher.T_tripleDESCipher>):go.GoInt {
        @:recv var _c:go.Ref<go._internal.crypto.des.Des_t_tripledescipher.T_tripleDESCipher> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L85"
        return (8 : go.GoInt);
    }
}
