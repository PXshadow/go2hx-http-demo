package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function new_(_o:haxe.Rest<_internal.golangdotorg.x.net.idna.Idna_option.Option>):go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> {
        var _o = new go.Slice<_internal.golangdotorg.x.net.idna.Idna_option.Option>(_o.length, 0, ..._o);
        var _p = (go.Go.setRef((new _internal.golangdotorg.x.net.idna.Idna_profile.Profile() : _internal.golangdotorg.x.net.idna.Idna_profile.Profile), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_profiledotprofile.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_profiledotProfile })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L221"
        _internal.golangdotorg.x.net.idna.Idna__apply._apply((go.Go.setRef((@:checkr _p ?? throw "null pointer dereference")._options, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdotidnadotidna_t_optionsdott_options.__type___internaldotgolangdotorgdotxdotnetdotidnadotIdna_t_optionsdotT_options })) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_options.T_options>), _o);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L222"
        return _p;
    }
