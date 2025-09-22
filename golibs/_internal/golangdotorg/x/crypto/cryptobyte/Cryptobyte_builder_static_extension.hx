package _internal.golangdotorg.x.crypto.cryptobyte;
import go._internal.math.big.Big;
import go._internal.fmt.Fmt;
import go._internal.encoding.asn1.Asn1;
import go._internal.errors.Errors;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
@:keep @:allow(_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte.Builder_asInterface) class Builder_static_extension {
    @:keep
    @:tdfield
    static public function addValue( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_marshalingvalue.MarshalingValue):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        var _err = (_v.marshal(_b) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L342"
        if (_err != null) {
            (@:checkr _b ?? throw "null pointer dereference")._err = _err;
        };
    }
    @:keep
    @:tdfield
    static public function unwrite( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _n:go.GoInt):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L310"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L311"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L313"
        if (({
            final value = (@:checkr _b ?? throw "null pointer dereference")._child;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L314"
            throw new go.AnyInterface(("cryptobyte: attempted unwrite while child is pending" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _length = ((((@:checkr _b ?? throw "null pointer dereference")._result.length) - (@:checkr _b ?? throw "null pointer dereference")._pendingLenLen : go.GoInt) - (@:checkr _b ?? throw "null pointer dereference")._offset : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L317"
        if ((_length < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L318"
            throw new go.AnyInterface(("cryptobyte: internal error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L320"
        if ((_n < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L321"
            throw new go.AnyInterface(("cryptobyte: attempted to unwrite negative number of bytes" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L323"
        if ((_n > _length : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L324"
            throw new go.AnyInterface(("cryptobyte: attempted to unwrite more than was written" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        (@:checkr _b ?? throw "null pointer dereference")._result = ((@:checkr _b ?? throw "null pointer dereference")._result.__slice__(0, (((@:checkr _b ?? throw "null pointer dereference")._result.length) - _n : go.GoInt)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _add( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _bytes:haxe.Rest<go.GoUInt8>):Void {
        var _bytes = new go.Slice<go.GoUInt8>(_bytes.length, 0, ..._bytes);
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L290"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L291"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L293"
        if (({
            final value = (@:checkr _b ?? throw "null pointer dereference")._child;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L294"
            throw new go.AnyInterface(("cryptobyte: attempted write while child is pending" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L296"
        if (((((@:checkr _b ?? throw "null pointer dereference")._result.length) + (_bytes.length) : go.GoInt) < (_bytes.length) : Bool)) {
            (@:checkr _b ?? throw "null pointer dereference")._err = go._internal.errors.Errors_new_.new_(("cryptobyte: length overflow" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L299"
        if (((@:checkr _b ?? throw "null pointer dereference")._fixedSize && ((((@:checkr _b ?? throw "null pointer dereference")._result.length) + (_bytes.length) : go.GoInt) > (@:checkr _b ?? throw "null pointer dereference")._result.capacity : Bool) : Bool)) {
            (@:checkr _b ?? throw "null pointer dereference")._err = go._internal.errors.Errors_new_.new_(("cryptobyte: Builder is exceeding its fixed-size buffer" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L301"
            return;
        };
        (@:checkr _b ?? throw "null pointer dereference")._result = ((@:checkr _b ?? throw "null pointer dereference")._result.__append__(...(_bytes : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _flushChild( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L212"
        if (({
            final value = (@:checkr _b ?? throw "null pointer dereference")._child;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L213"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L215"
        (@:checkr _b ?? throw "null pointer dereference")._child._flushChild();
        var _child = (@:checkr _b ?? throw "null pointer dereference")._child;
        (@:checkr _b ?? throw "null pointer dereference")._child = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L219"
        if ((@:checkr _child ?? throw "null pointer dereference")._err != null) {
            (@:checkr _b ?? throw "null pointer dereference")._err = (@:checkr _child ?? throw "null pointer dereference")._err;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L221"
            return;
        };
        var _length = ((((@:checkr _child ?? throw "null pointer dereference")._result.length) - (@:checkr _child ?? throw "null pointer dereference")._pendingLenLen : go.GoInt) - (@:checkr _child ?? throw "null pointer dereference")._offset : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L226"
        if ((_length < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L227"
            throw new go.AnyInterface(("cryptobyte: internal error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L230"
        if ((@:checkr _child ?? throw "null pointer dereference")._pendingIsASN1) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L234"
            if ((@:checkr _child ?? throw "null pointer dereference")._pendingLenLen != ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L235"
                throw new go.AnyInterface(("cryptobyte: internal error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            var _lenLen:go.GoUInt8 = (0 : go.GoUInt8), _lenByte:go.GoUInt8 = (0 : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L238"
            if (((_length : go.GoInt64) > (4294967294i64 : go.GoInt64) : Bool)) {
                (@:checkr _b ?? throw "null pointer dereference")._err = go._internal.errors.Errors_new_.new_(("pending ASN.1 child too long" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L240"
                return;
            } else if ((_length > (16777215 : go.GoInt) : Bool)) {
                _lenLen = (5 : go.GoUInt8);
                _lenByte = (132 : go.GoUInt8);
            } else if ((_length > (65535 : go.GoInt) : Bool)) {
                _lenLen = (4 : go.GoUInt8);
                _lenByte = (131 : go.GoUInt8);
            } else if ((_length > (255 : go.GoInt) : Bool)) {
                _lenLen = (3 : go.GoUInt8);
                _lenByte = (130 : go.GoUInt8);
            } else if ((_length > (127 : go.GoInt) : Bool)) {
                _lenLen = (2 : go.GoUInt8);
                _lenByte = (129 : go.GoUInt8);
            } else {
                _lenLen = (1 : go.GoUInt8);
                _lenByte = (_length : go.GoUInt8);
                _length = (0 : go.GoInt);
            };
            (@:checkr _child ?? throw "null pointer dereference")._result[((@:checkr _child ?? throw "null pointer dereference")._offset : go.GoInt)] = _lenByte;
            var _extraBytes = ((_lenLen - (1 : go.GoUInt8) : go.GoUInt8) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L263"
            if (_extraBytes != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L264"
                _child._add(...((new go.Slice<go.GoUInt8>((_extraBytes : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>));
                var _childStart = ((@:checkr _child ?? throw "null pointer dereference")._offset + (@:checkr _child ?? throw "null pointer dereference")._pendingLenLen : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L266"
                ((@:checkr _child ?? throw "null pointer dereference")._result.__slice__((_childStart + _extraBytes : go.GoInt)) : go.Slice<go.GoUInt8>).__copyTo__(((@:checkr _child ?? throw "null pointer dereference")._result.__slice__(_childStart) : go.Slice<go.GoUInt8>));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L268"
            (@:checkr _child ?? throw "null pointer dereference")._offset++;
            (@:checkr _child ?? throw "null pointer dereference")._pendingLenLen = _extraBytes;
        };
        var _l = (_length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L273"
        {
            var _i = ((@:checkr _child ?? throw "null pointer dereference")._pendingLenLen - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                (@:checkr _child ?? throw "null pointer dereference")._result[((@:checkr _child ?? throw "null pointer dereference")._offset + _i : go.GoInt)] = (_l : go.GoUInt8);
_l = (_l >> ((8i64 : go.GoUInt64)) : go.GoInt);
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L277"
        if (_l != ((0 : go.GoInt))) {
            (@:checkr _b ?? throw "null pointer dereference")._err = go._internal.fmt.Fmt_errorf.errorf(("cryptobyte: pending child length %d exceeds %d-byte length prefix" : go.GoString), new go.AnyInterface(_length, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface((@:checkr _child ?? throw "null pointer dereference")._pendingLenLen, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L279"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L282"
        if (((@:checkr _b ?? throw "null pointer dereference")._fixedSize && (go.Go.pointer((@:checkr _b ?? throw "null pointer dereference")._result[(0 : go.GoInt)]) != go.Go.pointer((@:checkr _child ?? throw "null pointer dereference")._result[(0 : go.GoInt)])) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L283"
            throw new go.AnyInterface(("cryptobyte: BuilderContinuation reallocated a fixed-size buffer" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        (@:checkr _b ?? throw "null pointer dereference")._result = (@:checkr _child ?? throw "null pointer dereference")._result;
    }
    @:keep
    @:tdfield
    static public function _addLengthPrefixed( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _lenLen:go.GoInt, _isASN1:Bool, _f:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_buildercontinuation.BuilderContinuation):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L184"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L185"
            return;
        };
        var _offset = ((@:checkr _b ?? throw "null pointer dereference")._result.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L189"
        _b._add(...((new go.Slice<go.GoUInt8>((_lenLen : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L191"
        if ((@:checkr _b ?? throw "null pointer dereference")._inContinuation == null) {
            (@:checkr _b ?? throw "null pointer dereference")._inContinuation = go.Go.pointer(false);
        };
        (@:checkr _b ?? throw "null pointer dereference")._child = (go.Go.setRef(({ _result : (@:checkr _b ?? throw "null pointer dereference")._result, _fixedSize : (@:checkr _b ?? throw "null pointer dereference")._fixedSize, _offset : _offset, _pendingLenLen : _lenLen, _pendingIsASN1 : _isASN1, _inContinuation : (@:checkr _b ?? throw "null pointer dereference")._inContinuation } : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_builderdotbuilder.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_builderdotBuilder })) : go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L204"
        _b._callContinuation(_f, (@:checkr _b ?? throw "null pointer dereference")._child);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L205"
        _b._flushChild();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L206"
        if (({
            final value = (@:checkr _b ?? throw "null pointer dereference")._child;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L207"
            throw new go.AnyInterface(("cryptobyte: internal error" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
    }
    @:keep
    @:tdfield
    static public function _callContinuation( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _f:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_buildercontinuation.BuilderContinuation, _arg:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L160"
            if (!(@:checkr _b ?? throw "null pointer dereference")._inContinuation.value) {
                (@:checkr _b ?? throw "null pointer dereference")._inContinuation.value = true;
                {
                    __deferstack__.unshift({ ran : false, f : () -> ({
                        var a = function():Void {
                            (@:checkr _b ?? throw "null pointer dereference")._inContinuation.value = false;
                            var _r = ({
                                final r = go.Go.recover_exception;
                                go.Go.recover_exception = null;
                                r;
                            } : go.AnyInterface);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L167"
                            if (({
                                final value = _r;
                                (value == null || (value : Dynamic).__nil__);
                            })) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L168"
                                return;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L171"
                            {
                                var __tmp__ = @:castTranslate try {
                                    { _0 : (go.Go.typeAssert(_r, _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotcryptobyte_builderrordotbuilderror.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotCryptobyte_builderrordotBuildError) : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builderror.BuildError), _1 : true };
                                } catch(__exception__) {
                                    { _0 : ({} : _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builderror.BuildError), _1 : false };
                                }, _buildError = __tmp__._0, _ok = __tmp__._1;
                                if (_ok) {
                                    (@:checkr _b ?? throw "null pointer dereference")._err = _buildError.err;
                                } else {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L174"
                                    throw ({
                                        final __t__ = _r;
                                        if (__t__ == null) {
                                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.interfaceType(true, []))).__setNil__();
                                        } else {
                                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                                        };
                                    });
                                };
                            };
                        };
                        a();
                    }) });
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L179"
            _f(_arg);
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
    }
    @:keep
    @:tdfield
    static public function addUint32LengthPrefixed( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _f:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_buildercontinuation.BuilderContinuation):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L156"
        _b._addLengthPrefixed((4 : go.GoInt), false, _f);
    }
    @:keep
    @:tdfield
    static public function addUint24LengthPrefixed( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _f:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_buildercontinuation.BuilderContinuation):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L151"
        _b._addLengthPrefixed((3 : go.GoInt), false, _f);
    }
    @:keep
    @:tdfield
    static public function addUint16LengthPrefixed( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _f:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_buildercontinuation.BuilderContinuation):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L146"
        _b._addLengthPrefixed((2 : go.GoInt), false, _f);
    }
    @:keep
    @:tdfield
    static public function addUint8LengthPrefixed( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _f:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_buildercontinuation.BuilderContinuation):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L141"
        _b._addLengthPrefixed((1 : go.GoInt), false, _f);
    }
    @:keep
    @:tdfield
    static public function addBytes( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:go.Slice<go.GoUInt8>):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L105"
        _b._add(...(_v : Array<go.GoUInt8>));
    }
    @:keep
    @:tdfield
    static public function addUint64( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:go.GoUInt64):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L100"
        _b._add(((_v >> (56i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), ((_v >> (48i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), ((_v >> (40i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), ((_v >> (32i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), ((_v >> (24i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), ((_v >> (16i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), ((_v >> (8i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt8), (_v : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function addUint32( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:go.GoUInt32):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L95"
        _b._add(((_v >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_v >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_v >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), (_v : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function addUint24( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:go.GoUInt32):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L90"
        _b._add(((_v >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_v >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), (_v : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function addUint16( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:go.GoUInt16):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L84"
        _b._add(((_v >> (8i64 : go.GoUInt64) : go.GoUInt16) : go.GoUInt8), (_v : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function addUint8( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:go.GoUInt8):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L79"
        _b._add((_v : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function bytesOrPanic( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):go.Slice<go.GoUInt8> {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L71"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L72"
            throw ({
                final __t__ = (@:checkr _b ?? throw "null pointer dereference")._err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L74"
        return ((@:checkr _b ?? throw "null pointer dereference")._result.__slice__((@:checkr _b ?? throw "null pointer dereference")._offset) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function bytes( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L62"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L63"
            return { _0 : (null : go.Slice<go.GoUInt8>), _1 : (@:checkr _b ?? throw "null pointer dereference")._err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/builder.go#L65"
        return { _0 : ((@:checkr _b ?? throw "null pointer dereference")._result.__slice__((@:checkr _b ?? throw "null pointer dereference")._offset) : go.Slice<go.GoUInt8>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function setError( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _err:go.Error):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        (@:checkr _b ?? throw "null pointer dereference")._err = _err;
    }
    @:keep
    @:tdfield
    static public function addASN1( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag, _f:_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_buildercontinuation.BuilderContinuation):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L231"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L232"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L236"
        if ((_tag & (31 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag) : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag) == ((31 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag))) {
            (@:checkr _b ?? throw "null pointer dereference")._err = go._internal.fmt.Fmt_errorf.errorf(("cryptobyte: high-tag number identifier octects not supported: 0x%x" : go.GoString), new go.AnyInterface(go.Go.asInterface(_tag, _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotasn1dotasn1_tagdottag.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotasn1dotAsn1_tagdotTag), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotasn1dotasn1_tagdottag.__type___internaldotgolangdotorgdotxdotcryptodotcryptobytedotasn1dotAsn1_tagdotTag)));
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L238"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L240"
        _b.addUint8((_tag : go.GoUInt8));
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L241"
        _b._addLengthPrefixed((1 : go.GoInt), true, _f);
    }
    @:keep
    @:tdfield
    static public function marshalASN1( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:go.AnyInterface):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L215"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L216"
            return;
        };
        var __tmp__ = go._internal.encoding.asn1.Asn1_marshal.marshal(_v), _bytes:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L219"
        if (_err != null) {
            (@:checkr _b ?? throw "null pointer dereference")._err = _err;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L221"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L223"
        _b.addBytes(_bytes);
    }
    @:keep
    @:tdfield
    static public function addASN1NULL( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L206"
        _b._add(((5 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag) : go.GoUInt8), (0 : go.GoUInt8));
    }
    @:keep
    @:tdfield
    static public function addASN1Boolean( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:Bool):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L196"
        _b.addASN1((1 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L197"
            if (_v) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L198"
                _b.addUint8((255 : go.GoUInt8));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L200"
                _b.addUint8((0 : go.GoUInt8));
            };
        });
    }
    @:keep
    @:tdfield
    static public function addASN1ObjectIdentifier( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L182"
        _b.addASN1((6 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L183"
            if (!_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte__isvalidoid._isValidOID(_oid)) {
                (@:checkr _b ?? throw "null pointer dereference")._err = go._internal.fmt.Fmt_errorf.errorf(("cryptobyte: invalid OID: %v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_oid, _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_objectidentifierdotobjectidentifier.__type__godot_internaldotencodingdotasn1dotAsn1_objectidentifierdotObjectIdentifier)));
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L185"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L188"
            _b._addBase128Int((((_oid[(0 : go.GoInt)] : go.GoInt64) * (40i64 : go.GoInt64) : go.GoInt64) + (_oid[(1 : go.GoInt)] : go.GoInt64) : go.GoInt64));
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L189"
            if ((_oid.__slice__((2 : go.GoInt)) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier) != null) for (__0 => _v in (_oid.__slice__((2 : go.GoInt)) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L190"
                _b._addBase128Int((_v : go.GoInt64));
            };
        });
    }
    @:keep
    @:tdfield
    static public function _addBase128Int( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _n:go.GoInt64):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        var _length:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L144"
        if (_n == ((0i64 : go.GoInt64))) {
            _length = (1 : go.GoInt);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L147"
            {
                var _i = (_n : go.GoInt64);
                while ((_i > (0i64 : go.GoInt64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L148"
                    _length++;
                    _i = (_i >> ((7i64 : go.GoUInt64)) : go.GoInt64);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L152"
        {
            var _i = (_length - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                var _o = ((_n >> ((_i * (7 : go.GoInt) : go.GoInt) : go.GoUInt) : go.GoInt64) : go.GoUInt8);
_o = (_o & ((127 : go.GoUInt8)) : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L155"
                if (_i != ((0 : go.GoInt))) {
                    _o = (_o | ((128 : go.GoUInt8)) : go.GoUInt8);
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L159"
                _b._add(_o);
                _i--;
            };
        };
    }
    @:keep
    @:tdfield
    static public function addASN1BitString( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _data:go.Slice<go.GoUInt8>):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L136"
        _b.addASN1((3 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L137"
            _b.addUint8((0 : go.GoUInt8));
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L138"
            _b.addBytes(_data);
        });
    }
    @:keep
    @:tdfield
    static public function addASN1UTCTime( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _t:go._internal.time.Time_time.Time):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L122"
        _b.addASN1((23 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_c:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L125"
            if (((_t.year() < (1950 : go.GoInt) : Bool) || (_t.year() >= (2050 : go.GoInt) : Bool) : Bool)) {
                (@:checkr _b ?? throw "null pointer dereference")._err = go._internal.fmt.Fmt_errorf.errorf(("cryptobyte: cannot represent %v as a UTCTime" : go.GoString), new go.AnyInterface(go.Go.asInterface(_t, _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime)));
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L127"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L129"
            _c.addBytes((_t.format(("060102150405Z0700" : go.GoString)) : go.Slice<go.GoUInt8>));
        });
    }
    @:keep
    @:tdfield
    static public function addASN1GeneralizedTime( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _t:go._internal.time.Time_time.Time):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L111"
        if (((_t.year() < (0 : go.GoInt) : Bool) || (_t.year() > (9999 : go.GoInt) : Bool) : Bool)) {
            (@:checkr _b ?? throw "null pointer dereference")._err = go._internal.fmt.Fmt_errorf.errorf(("cryptobyte: cannot represent %v as a GeneralizedTime" : go.GoString), new go.AnyInterface(go.Go.asInterface(_t, _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime)));
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L113"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L115"
        _b.addASN1((24 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_c:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L116"
            _c.addBytes((_t.format(("20060102150405Z0700" : go.GoString)) : go.Slice<go.GoUInt8>));
        });
    }
    @:keep
    @:tdfield
    static public function addASN1OctetString( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _bytes:go.Slice<go.GoUInt8>):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L102"
        _b.addASN1((4 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_c:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L103"
            _c.addBytes(_bytes);
        });
    }
    @:keep
    @:tdfield
    static public function addASN1BigInt( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _n:go.Ref<go._internal.math.big.Big_int_.Int_>):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L68"
        if ((@:checkr _b ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L69"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L72"
        _b.addASN1((2 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_c:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L73"
            if ((_n.sign() < (0 : go.GoInt) : Bool)) {
                var _nMinus1 = (go.Go.setRef(({} : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).neg(_n);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L79"
                _nMinus1.sub(_nMinus1, _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte__bigone._bigOne);
                var _bytes = _nMinus1.bytes();
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L81"
                if (_bytes != null) for (_i => _ in _bytes) {
                    _bytes[(_i : go.GoInt)] = (_bytes[(_i : go.GoInt)] ^ ((255 : go.GoUInt8)) : go.GoUInt8);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L84"
                if (((_bytes.length == (0 : go.GoInt)) || ((_bytes[(0 : go.GoInt)] & (128 : go.GoUInt8) : go.GoUInt8) == (0 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L85"
                    _c._add((255 : go.GoUInt8));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L87"
                _c._add(...(_bytes : Array<go.GoUInt8>));
            } else if (_n.sign() == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L89"
                _c._add((0 : go.GoUInt8));
            } else {
                var _bytes = _n.bytes();
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L92"
                if ((_bytes[(0 : go.GoInt)] & (128 : go.GoUInt8) : go.GoUInt8) != ((0 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L93"
                    _c._add((0 : go.GoUInt8));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L95"
                _c._add(...(_bytes : Array<go.GoUInt8>));
            };
        });
    }
    @:keep
    @:tdfield
    static public function addASN1Uint64( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:go.GoUInt64):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L53"
        _b.addASN1((2 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), function(_c:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            var _length = (1 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L55"
            {
                var _i = (_v : go.GoUInt64);
                while ((_i >= (128i64 : go.GoUInt64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L56"
                    _length++;
                    _i = (_i >> ((8i64 : go.GoUInt64)) : go.GoUInt64);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L59"
            while ((_length > (0 : go.GoInt) : Bool)) {
                var _i = ((_v >> ((((_length - (1 : go.GoInt) : go.GoInt)) * (8 : go.GoInt) : go.GoInt) : go.GoUInt) : go.GoUInt64) & (255i64 : go.GoUInt64) : go.GoUInt64);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L61"
                _c.addUint8((_i : go.GoUInt8));
                _length--;
            };
        });
    }
    @:keep
    @:tdfield
    static public function _addASN1Signed( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag, _v:go.GoInt64):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L38"
        _b.addASN1(_tag, function(_c:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>):Void {
            var _length = (1 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L40"
            {
                var _i = (_v : go.GoInt64);
                while (((_i >= (128i64 : go.GoInt64) : Bool) || (_i < (-128i64 : go.GoInt64) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L41"
                    _length++;
                    _i = (_i >> ((8i64 : go.GoUInt64)) : go.GoInt64);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L44"
            while ((_length > (0 : go.GoInt) : Bool)) {
                var _i = ((_v >> ((((_length - (1 : go.GoInt) : go.GoInt)) * (8 : go.GoInt) : go.GoInt) : go.GoUInt) : go.GoInt64) & (255i64 : go.GoInt64) : go.GoInt64);
//"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L46"
                _c.addUint8((_i : go.GoUInt8));
                _length--;
            };
        });
    }
    @:keep
    @:tdfield
    static public function addASN1Enum( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:go.GoInt64):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L34"
        _b._addASN1Signed((10 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), _v);
    }
    @:keep
    @:tdfield
    static public function addASN1Int64WithTag( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:go.GoInt64, _tag:_internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L29"
        _b._addASN1Signed(_tag, _v);
    }
    @:keep
    @:tdfield
    static public function addASN1Int64( _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder>, _v:go.GoInt64):Void {
        @:recv var _b:go.Ref<_internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte_builder.Builder> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/crypto/cryptobyte/asn1.go#L23"
        _b._addASN1Signed((2 : _internal.golangdotorg.x.crypto.cryptobyte.asn1.Asn1_tag.Tag), _v);
    }
}
