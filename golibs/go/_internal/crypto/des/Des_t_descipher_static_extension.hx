package go._internal.crypto.des;
import go._internal.encoding.binary.Binary;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
@:keep @:allow(go._internal.crypto.des.Des.T_desCipher_asInterface) class T_desCipher_static_extension {
    @:keep
    @:tdfield
    static public function decrypt( _c:go.Ref<go._internal.crypto.des.Des_t_descipher.T_desCipher>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.des.Des_t_descipher.T_desCipher> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L55"
        if (((_src.length) < (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L56"
            throw new go.AnyInterface(("crypto/des: input not full block" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L58"
        if (((_dst.length) < (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L59"
            throw new go.AnyInterface(("crypto/des: output not full block" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L61"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap((_dst.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L62"
            throw new go.AnyInterface(("crypto/des: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L64"
        go._internal.crypto.des.Des__decryptblock._decryptBlock(((@:checkr _c ?? throw "null pointer dereference")._subkeys.__slice__(0) : go.Slice<go.GoUInt64>), _dst, _src);
    }
    @:keep
    @:tdfield
    static public function encrypt( _c:go.Ref<go._internal.crypto.des.Des_t_descipher.T_desCipher>, _dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.des.Des_t_descipher.T_desCipher> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L42"
        if (((_src.length) < (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L43"
            throw new go.AnyInterface(("crypto/des: input not full block" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L45"
        if (((_dst.length) < (8 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L46"
            throw new go.AnyInterface(("crypto/des: output not full block" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L48"
        if (go._internal.crypto.internal.alias.Alias_inexactoverlap.inexactOverlap((_dst.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>), (_src.__slice__(0, (8 : go.GoInt)) : go.Slice<go.GoUInt8>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L49"
            throw new go.AnyInterface(("crypto/des: invalid buffer overlap" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L51"
        go._internal.crypto.des.Des__encryptblock._encryptBlock(((@:checkr _c ?? throw "null pointer dereference")._subkeys.__slice__(0) : go.Slice<go.GoUInt64>), _dst, _src);
    }
    @:keep
    @:tdfield
    static public function blockSize( _c:go.Ref<go._internal.crypto.des.Des_t_descipher.T_desCipher>):go.GoInt {
        @:recv var _c:go.Ref<go._internal.crypto.des.Des_t_descipher.T_desCipher> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/cipher.go#L39"
        return (8 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _generateSubkeys( _c:go.Ref<go._internal.crypto.des.Des_t_descipher.T_desCipher>, _keyBytes:go.Slice<go.GoUInt8>):Void {
        @:recv var _c:go.Ref<go._internal.crypto.des.Des_t_descipher.T_desCipher> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L228"
        go._internal.crypto.des.Des__feistelboxonce._feistelBoxOnce.do_(go._internal.crypto.des.Des__initfeistelbox._initFeistelBox);
        var _key = (go._internal.encoding.binary.Binary_bigendian.bigEndian.uint64(_keyBytes) : go.GoUInt64);
        var _permutedKey = (go._internal.crypto.des.Des__permuteblock._permuteBlock(_key, (go._internal.crypto.des.Des__permutedchoice1._permutedChoice1.__slice__(0) : go.Slice<go.GoUInt8>)) : go.GoUInt64);
        var _leftRotations = go._internal.crypto.des.Des__ksrotate._ksRotate(((_permutedKey >> (28i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32));
        var _rightRotations = go._internal.crypto.des.Des__ksrotate._ksRotate((((_permutedKey << (4i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt32) >> (4i64 : go.GoUInt64) : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/des/block.go#L239"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (16 : go.GoInt) : Bool)) {
                var _pc2Input = (((_leftRotations[(_i : go.GoInt)] : go.GoUInt64) << (28i64 : go.GoUInt64) : go.GoUInt64) | (_rightRotations[(_i : go.GoInt)] : go.GoUInt64) : go.GoUInt64);
(@:checkr _c ?? throw "null pointer dereference")._subkeys[(_i : go.GoInt)] = go._internal.crypto.des.Des__unpack._unpack(go._internal.crypto.des.Des__permuteblock._permuteBlock(_pc2Input, (go._internal.crypto.des.Des__permutedchoice2._permutedChoice2.__slice__(0) : go.Slice<go.GoUInt8>)));
                _i++;
            };
        };
    }
}
