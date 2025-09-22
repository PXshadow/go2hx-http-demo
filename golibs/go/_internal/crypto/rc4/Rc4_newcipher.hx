package go._internal.crypto.rc4;
import go._internal.crypto.internal.alias.Alias;
import go._internal.strconv.Strconv;
function newCipher(_key:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.rc4.Rc4_cipher.Cipher>; var _1 : go.Error; } {
        var _k = (_key.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rc4/rc4.go#L33"
        if (((_k < (1 : go.GoInt) : Bool) || (_k > (256 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rc4/rc4.go#L34"
            return { _0 : null, _1 : go.Go.asInterface((_k : go._internal.crypto.rc4.Rc4_keysizeerror.KeySizeError), _internal.gotype.Gotype___type__godot_internaldotcryptodotrc4dotrc4_keysizeerrordotkeysizeerror.__type__godot_internaldotcryptodotrc4dotRc4_keysizeerrordotKeySizeError) };
        };
        var _c:go._internal.crypto.rc4.Rc4_cipher.Cipher = ({} : go._internal.crypto.rc4.Rc4_cipher.Cipher);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rc4/rc4.go#L37"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (256 : go.GoInt) : Bool)) {
                _c._s[(_i : go.GoInt)] = (_i : go.GoUInt32);
                _i++;
            };
        };
        var _j:go.GoUInt8 = (0 : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rc4/rc4.go#L41"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (256 : go.GoInt) : Bool)) {
                _j = (_j + (((_c._s[(_i : go.GoInt)] : go.GoUInt8) + _key[(_i % _k : go.GoInt)] : go.GoUInt8)) : go.GoUInt8);
{
                    final __tmp__0 = _c._s[(_j : go.GoInt)];
                    final __tmp__1 = _c._s[(_i : go.GoInt)];
                    final __tmp__2 = _c._s;
                    final __tmp__3 = (_i : go.GoInt);
                    final __tmp__4 = _c._s;
                    final __tmp__5 = (_j : go.GoInt);
                    __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
                    __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/rc4/rc4.go#L45"
        return { _0 : (go.Go.setRef(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrc4dotrc4_cipherdotcipher.__type__godot_internaldotcryptodotrc4dotRc4_cipherdotCipher })) : go.Ref<go._internal.crypto.rc4.Rc4_cipher.Cipher>), _1 : (null : go.Error) };
    }
