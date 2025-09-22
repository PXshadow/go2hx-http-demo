package _internal.golangdotorg.x.text.transform;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.unicode.utf8.Utf8;
function chain(_t:haxe.Rest<_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer>):_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer {
        var _t = new go.Slice<_internal.golangdotorg.x.text.transform.Transform_transformer.Transformer>(_t.length, 0, ..._t);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L379"
        if ((_t.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L380"
            return go.Go.asInterface((new _internal.golangdotorg.x.text.transform.Transform_t_nop.T_nop() : _internal.golangdotorg.x.text.transform.Transform_t_nop.T_nop), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdottransformdottransform_t_nopdott_nop.__type___internaldotgolangdotorgdotxdottextdottransformdotTransform_t_nopdotT_nop);
        };
        var _c = (go.Go.setRef(({ _link : (new go.Slice<_internal.golangdotorg.x.text.transform.Transform_t_link.T_link>(((_t.length) + (1 : go.GoInt) : go.GoInt).toBasic(), 0, ...[for (i in 0 ... (((_t.length) + (1 : go.GoInt) : go.GoInt).toBasic() > 0 ? ((_t.length) + (1 : go.GoInt) : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) ({} : _internal.golangdotorg.x.text.transform.Transform_t_link.T_link)]) : go.Slice<_internal.golangdotorg.x.text.transform.Transform_t_link.T_link>) } : _internal.golangdotorg.x.text.transform.Transform_t_chain.T_chain), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdottransformdottransform_t_chaindott_chain.__type___internaldotgolangdotorgdotxdottextdottransformdotTransform_t_chaindotT_chain })) : go.Ref<_internal.golangdotorg.x.text.transform.Transform_t_chain.T_chain>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L383"
        if (_t != null) for (_i => _tt in _t) {
            (@:checkr _c ?? throw "null pointer dereference")._link[(_i : go.GoInt)]._t = _tt;
        };
        var _b = (new go.Slice<go.GoArray<go.GoUInt8>>(((_t.length) - (1 : go.GoInt) : go.GoInt).toBasic(), 0, ...[for (i in 0 ... (((_t.length) - (1 : go.GoInt) : go.GoInt).toBasic() > 0 ? ((_t.length) - (1 : go.GoInt) : go.GoInt).toBasic() : 0 : go.GoInt).toBasic()) new go.GoArray<go.GoUInt8>(4096, 4096).__setNumber32__()]) : go.Slice<go.GoArray<go.GoUInt8>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L388"
        if (_b != null) for (_i => _ in _b) {
            (@:checkr _c ?? throw "null pointer dereference")._link[(_i + (1 : go.GoInt) : go.GoInt)]._b = (_b[(_i : go.GoInt)].__slice__(0) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/text/transform/transform.go#L391"
        return go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdottextdottransformdottransform_t_chaindott_chain.__type___internaldotgolangdotorgdotxdottextdottransformdotTransform_t_chaindotT_chain }));
    }
