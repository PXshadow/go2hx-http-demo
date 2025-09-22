package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
@:keep @:allow(_internal.golangdotorg.x.text.transform.Transform.Reader_asInterface) class Reader_static_extension {
    @:keep
    @:tdfield
    static public function read( _r:go.Ref<_internal.golangdotorg.x.text.transform.Transform_reader.Reader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _r:go.Ref<_internal.golangdotorg.x.text.transform.Transform_reader.Reader> = _r;
        var __tv0 = (0 : go.GoInt), __tv1 = ((null : go.Error) : go.Error);
var _err = __tv1, _n = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L147"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L149"
            if ((@:checkr _r ?? throw "null pointer dereference")._dst0 != ((@:checkr _r ?? throw "null pointer dereference")._dst1)) {
                _n = _p.__copyTo__(((@:checkr _r ?? throw "null pointer dereference")._dst.__slice__((@:checkr _r ?? throw "null pointer dereference")._dst0, (@:checkr _r ?? throw "null pointer dereference")._dst1) : go.Slice<go.GoUInt8>));
                (@:checkr _r ?? throw "null pointer dereference")._dst0 = ((@:checkr _r ?? throw "null pointer dereference")._dst0 + (_n) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L152"
                if ((((@:checkr _r ?? throw "null pointer dereference")._dst0 == (@:checkr _r ?? throw "null pointer dereference")._dst1) && (@:checkr _r ?? throw "null pointer dereference")._transformComplete : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L153"
                    return { _0 : _n, _1 : (@:checkr _r ?? throw "null pointer dereference")._err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L155"
                return { _0 : _n, _1 : (null : go.Error) };
            } else if ((@:checkr _r ?? throw "null pointer dereference")._transformComplete) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L157"
                return { _0 : (0 : go.GoInt), _1 : (@:checkr _r ?? throw "null pointer dereference")._err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L164"
            if ((((@:checkr _r ?? throw "null pointer dereference")._src0 != (@:checkr _r ?? throw "null pointer dereference")._src1) || ((@:checkr _r ?? throw "null pointer dereference")._err != null) : Bool)) {
                (@:checkr _r ?? throw "null pointer dereference")._dst0 = (0 : go.GoInt);
                {
                    var __tmp__ = (@:checkr _r ?? throw "null pointer dereference")._t.transform((@:checkr _r ?? throw "null pointer dereference")._dst, ((@:checkr _r ?? throw "null pointer dereference")._src.__slice__((@:checkr _r ?? throw "null pointer dereference")._src0, (@:checkr _r ?? throw "null pointer dereference")._src1) : go.Slice<go.GoUInt8>), ({
                        final __t__ = (@:checkr _r ?? throw "null pointer dereference")._err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == (({
                        final __t__ = go._internal.io.Io_eof.eOF;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    })));
                    (@:checkr _r ?? throw "null pointer dereference")._dst1 = @:tmpset0 __tmp__._0;
                    _n = @:tmpset0 __tmp__._1;
                    _err = @:tmpset0 __tmp__._2;
                };
                (@:checkr _r ?? throw "null pointer dereference")._src0 = ((@:checkr _r ?? throw "null pointer dereference")._src0 + (_n) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L169"
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L171"
                    if ((@:checkr _r ?? throw "null pointer dereference")._src0 != ((@:checkr _r ?? throw "null pointer dereference")._src1)) {
                        (@:checkr _r ?? throw "null pointer dereference")._err = _internal.golangdotorg.x.text.transform.Transform__errinconsistentbytecount._errInconsistentByteCount;
                    };
                    (@:checkr _r ?? throw "null pointer dereference")._transformComplete = (@:checkr _r ?? throw "null pointer dereference")._err != null;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L177"
                    continue;
                } else if (((({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == ({
                    final __t__ = _internal.golangdotorg.x.text.transform.Transform_errshortdst.errShortDst;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                })) && ((((@:checkr _r ?? throw "null pointer dereference")._dst1 != (0 : go.GoInt)) || (_n != (0 : go.GoInt)) : Bool)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L180"
                    continue;
                } else if (((({
                    final __t__ = _err;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }) == (({
                    final __t__ = _internal.golangdotorg.x.text.transform.Transform_errshortsrc.errShortSrc;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                })) && ((@:checkr _r ?? throw "null pointer dereference")._src1 - (@:checkr _r ?? throw "null pointer dereference")._src0 : go.GoInt) != (((@:checkr _r ?? throw "null pointer dereference")._src.length)) : Bool) && ((@:checkr _r ?? throw "null pointer dereference")._err == null) : Bool)) {} else {
                    (@:checkr _r ?? throw "null pointer dereference")._transformComplete = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L187"
                    if ((((@:checkr _r ?? throw "null pointer dereference")._err == null) || (({
                        final __t__ = (@:checkr _r ?? throw "null pointer dereference")._err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }) == ({
                        final __t__ = go._internal.io.Io_eof.eOF;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    })) : Bool)) {
                        (@:checkr _r ?? throw "null pointer dereference")._err = _err;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L190"
                    continue;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L196"
            if ((@:checkr _r ?? throw "null pointer dereference")._src0 != ((0 : go.GoInt))) {
                {
                    final __tmp__0 = (0 : go.GoInt);
                    final __tmp__1 = (@:checkr _r ?? throw "null pointer dereference")._src.__copyTo__(((@:checkr _r ?? throw "null pointer dereference")._src.__slice__((@:checkr _r ?? throw "null pointer dereference")._src0, (@:checkr _r ?? throw "null pointer dereference")._src1) : go.Slice<go.GoUInt8>));
                    (@:checkr _r ?? throw "null pointer dereference")._src0 = @:binopAssign __tmp__0;
                    (@:checkr _r ?? throw "null pointer dereference")._src1 = @:binopAssign __tmp__1;
                };
            };
            {
                var __tmp__ = (@:checkr _r ?? throw "null pointer dereference")._r.read(((@:checkr _r ?? throw "null pointer dereference")._src.__slice__((@:checkr _r ?? throw "null pointer dereference")._src1) : go.Slice<go.GoUInt8>));
                _n = @:tmpset0 __tmp__._0;
                (@:checkr _r ?? throw "null pointer dereference")._err = @:tmpset0 __tmp__._1;
            };
            (@:checkr _r ?? throw "null pointer dereference")._src1 = ((@:checkr _r ?? throw "null pointer dereference")._src1 + (_n) : go.GoInt);
        };
    }
}
