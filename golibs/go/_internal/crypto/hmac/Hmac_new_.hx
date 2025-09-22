package go._internal.crypto.hmac;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
function new_(_h:() -> go._internal.hash.Hash_hash.Hash, _key:go.Slice<go.GoUInt8>):go._internal.hash.Hash_hash.Hash {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L130"
        if (false) {
            var _hm = (go._internal.crypto.internal.boring.Boring_newhmac.newHMAC(_h, _key) : go._internal.hash.Hash_hash.Hash);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L132"
            if (_hm != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L133"
                return _hm;
            };
        };
        var _hm = (go.Go.setRef(({} : go._internal.crypto.hmac.Hmac_t_hmac.T_hmac), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodothmacdothmac_t_hmacdott_hmac.__type__godot_internaldotcryptodothmacdotHmac_t_hmacdotT_hmac })) : go.Ref<go._internal.crypto.hmac.Hmac_t_hmac.T_hmac>);
        (@:checkr _hm ?? throw "null pointer dereference")._outer = _h();
        (@:checkr _hm ?? throw "null pointer dereference")._inner = _h();
        var _unique = (true : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L141"
        ({
            var a = function():Void {
                var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
                try {
                    {
                        __deferstack__.unshift({ ran : false, f : () -> ({
                            var a = function():Void {
                                ({
                                    final r = go.Go.recover_exception;
                                    go.Go.recover_exception = null;
                                    r;
                                });
                            };
                            a();
                        }) });
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L146"
                    if (({
                        final __t__ = (@:checkr _hm ?? throw "null pointer dereference")._outer;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (({
                        final __t__ = (@:checkr _hm ?? throw "null pointer dereference")._inner;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldothashdothash_hashdothash.__type__godot_internaldothashdotHash_hashdotHash)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }))) {
                        _unique = false;
                    };
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        if (go.Go.recover_exception != null) {
                            final e = go.Go.recover_exception;
                            go.Go.recover_exception = null;
                            @:throw1 throw e;
                        };
                        return;
                    };
                } catch(__exception__) {
                    {
                        var exe:Dynamic = __exception__.native;
                        if ((exe is haxe.ValueException)) exe = exe.value;
                        if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                            if (__exception__.message == "__return__") throw "__return__";
                            exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                        };
                        go.Go.recover_exception = exe;
                        {
                            function f() {
                                try {
                                    {
                                        for (defer in __deferstack__) {
                                            if (defer.ran) continue;
                                            defer.ran = true;
                                            defer.f();
                                        };
                                    };
                                } catch(__exception__2) {
                                    var exe:Dynamic = __exception__2.native;
                                    if ((exe is haxe.ValueException)) exe = exe.value;
                                    if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                        if (__exception__.message == "__return__") throw "__return__";
                                        exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                                    };
                                    go.Go.recover_exception = exe;
                                    f();
                                };
                            };
                            f();
                        };
                        if (go.Go.recover_exception != null) {
                            final e = go.Go.recover_exception;
                            go.Go.recover_exception = null;
                            @:throw3 throw e;
                        };
                        return;
                    };
                };
            };
            a();
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L150"
        if (!_unique) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L151"
            throw new go.AnyInterface(("crypto/hmac: hash generation function does not produce unique values" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _blocksize = ((@:checkr _hm ?? throw "null pointer dereference")._inner.blockSize() : go.GoInt);
        (@:checkr _hm ?? throw "null pointer dereference")._ipad = (new go.Slice<go.GoUInt8>((_blocksize : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        (@:checkr _hm ?? throw "null pointer dereference")._opad = (new go.Slice<go.GoUInt8>((_blocksize : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L156"
        if (((_key.length) > _blocksize : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L158"
            (@:checkr _hm ?? throw "null pointer dereference")._outer.write(_key);
            _key = (@:checkr _hm ?? throw "null pointer dereference")._outer.sum((null : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L161"
        (@:checkr _hm ?? throw "null pointer dereference")._ipad.__copyTo__(_key);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L162"
        (@:checkr _hm ?? throw "null pointer dereference")._opad.__copyTo__(_key);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L163"
        if ((@:checkr _hm ?? throw "null pointer dereference")._ipad != null) for (_i => _ in (@:checkr _hm ?? throw "null pointer dereference")._ipad) {
            (@:checkr _hm ?? throw "null pointer dereference")._ipad[(_i : go.GoInt)] = ((@:checkr _hm ?? throw "null pointer dereference")._ipad[(_i : go.GoInt)] ^ ((54 : go.GoUInt8)) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L166"
        if ((@:checkr _hm ?? throw "null pointer dereference")._opad != null) for (_i => _ in (@:checkr _hm ?? throw "null pointer dereference")._opad) {
            (@:checkr _hm ?? throw "null pointer dereference")._opad[(_i : go.GoInt)] = ((@:checkr _hm ?? throw "null pointer dereference")._opad[(_i : go.GoInt)] ^ ((92 : go.GoUInt8)) : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L169"
        (@:checkr _hm ?? throw "null pointer dereference")._inner.write((@:checkr _hm ?? throw "null pointer dereference")._ipad);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/hmac/hmac.go#L171"
        return go.Go.asInterface(_hm, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodothmacdothmac_t_hmacdott_hmac.__type__godot_internaldotcryptodothmacdotHmac_t_hmacdotT_hmac }));
    }
