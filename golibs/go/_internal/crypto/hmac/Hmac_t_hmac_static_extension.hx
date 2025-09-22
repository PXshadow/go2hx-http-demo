package go._internal.crypto.hmac;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
@:keep @:allow(go._internal.crypto.hmac.Hmac.T_hmac_asInterface) class T_hmac_static_extension {
    @:keep
    @:tdfield
    static public function reset( _h:go.Ref<go._internal.crypto.hmac.Hmac_t_hmac.T_hmac>):Void {
        @:recv var _h:go.Ref<go._internal.crypto.hmac.Hmac_t_hmac.T_hmac> = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L80"
        if ((@:checkr _h ?? throw "null pointer dereference")._marshaled) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L81"
            {
                var _err = ((go.Go.typeAssert(({
                    final __t__ = (@:checkr _h ?? throw "null pointer dereference")._inner;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotcryptodothmacdothmac_t_marshalabledott_marshalable.__type__godot_internaldotcryptodothmacdotHmac_t_marshalabledotT_marshalable) : go._internal.crypto.hmac.Hmac_t_marshalable.T_marshalable).unmarshalBinary((@:checkr _h ?? throw "null pointer dereference")._ipad) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L82"
                    throw ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    });
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L84"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L87"
        (@:checkr _h ?? throw "null pointer dereference")._inner.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L88"
        (@:checkr _h ?? throw "null pointer dereference")._inner.write((@:checkr _h ?? throw "null pointer dereference")._ipad);
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = (@:checkr _h ?? throw "null pointer dereference")._inner;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotcryptodothmacdothmac_t_marshalabledott_marshalable.__type__godot_internaldotcryptodothmacdotHmac_t_marshalabledotT_marshalable) : go._internal.crypto.hmac.Hmac_t_marshalable.T_marshalable), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.crypto.hmac.Hmac_t_marshalable.T_marshalable), _1 : false };
        }, _marshalableInner = __tmp__._0, _innerOK = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L97"
        if (!_innerOK) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L98"
            return;
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = (@:checkr _h ?? throw "null pointer dereference")._outer;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotcryptodothmacdothmac_t_marshalabledott_marshalable.__type__godot_internaldotcryptodothmacdotHmac_t_marshalabledotT_marshalable) : go._internal.crypto.hmac.Hmac_t_marshalable.T_marshalable), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.crypto.hmac.Hmac_t_marshalable.T_marshalable), _1 : false };
        }, _marshalableOuter = __tmp__._0, _outerOK = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L101"
        if (!_outerOK) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L102"
            return;
        };
        var __tmp__ = _marshalableInner.marshalBinary(), _imarshal:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L106"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L107"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L110"
        (@:checkr _h ?? throw "null pointer dereference")._outer.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L111"
        (@:checkr _h ?? throw "null pointer dereference")._outer.write((@:checkr _h ?? throw "null pointer dereference")._opad);
        var __tmp__ = _marshalableOuter.marshalBinary(), _omarshal:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L113"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L114"
            return;
        };
        (@:checkr _h ?? throw "null pointer dereference")._ipad = _imarshal;
        (@:checkr _h ?? throw "null pointer dereference")._opad = _omarshal;
        (@:checkr _h ?? throw "null pointer dereference")._marshaled = true;
    }
    @:keep
    @:tdfield
    static public function blockSize( _h:go.Ref<go._internal.crypto.hmac.Hmac_t_hmac.T_hmac>):go.GoInt {
        @:recv var _h:go.Ref<go._internal.crypto.hmac.Hmac_t_hmac.T_hmac> = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L77"
        return (@:checkr _h ?? throw "null pointer dereference")._inner.blockSize();
    }
    @:keep
    @:tdfield
    static public function size( _h:go.Ref<go._internal.crypto.hmac.Hmac_t_hmac.T_hmac>):go.GoInt {
        @:recv var _h:go.Ref<go._internal.crypto.hmac.Hmac_t_hmac.T_hmac> = _h;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L76"
        return (@:checkr _h ?? throw "null pointer dereference")._outer.size();
    }
    @:keep
    @:tdfield
    static public function write( _h:go.Ref<go._internal.crypto.hmac.Hmac_t_hmac.T_hmac>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _h:go.Ref<go._internal.crypto.hmac.Hmac_t_hmac.T_hmac> = _h;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L73"
        return (@:checkr _h ?? throw "null pointer dereference")._inner.write(_p);
    }
    @:keep
    @:tdfield
    static public function sum( _h:go.Ref<go._internal.crypto.hmac.Hmac_t_hmac.T_hmac>, _in:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> {
        @:recv var _h:go.Ref<go._internal.crypto.hmac.Hmac_t_hmac.T_hmac> = _h;
        var _origLen = (_in.length : go.GoInt);
        _in = (@:checkr _h ?? throw "null pointer dereference")._inner.sum(_in);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L60"
        if ((@:checkr _h ?? throw "null pointer dereference")._marshaled) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L61"
            {
                var _err = ((go.Go.typeAssert(({
                    final __t__ = (@:checkr _h ?? throw "null pointer dereference")._outer;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotcryptodothmacdothmac_t_marshalabledott_marshalable.__type__godot_internaldotcryptodothmacdotHmac_t_marshalabledotT_marshalable) : go._internal.crypto.hmac.Hmac_t_marshalable.T_marshalable).unmarshalBinary((@:checkr _h ?? throw "null pointer dereference")._opad) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L62"
                    throw ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    });
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L65"
            (@:checkr _h ?? throw "null pointer dereference")._outer.reset();
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L66"
            (@:checkr _h ?? throw "null pointer dereference")._outer.write((@:checkr _h ?? throw "null pointer dereference")._opad);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L68"
        (@:checkr _h ?? throw "null pointer dereference")._outer.write((_in.__slice__(_origLen) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L69"
        return (@:checkr _h ?? throw "null pointer dereference")._outer.sum((_in.__slice__(0, _origLen) : go.Slice<go.GoUInt8>));
    }
}
