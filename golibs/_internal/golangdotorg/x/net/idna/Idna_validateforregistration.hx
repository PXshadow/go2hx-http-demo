package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function validateForRegistration():_internal.golangdotorg.x.net.idna.Idna_option.Option {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L153"
        return function(_o:go.Ref<_internal.golangdotorg.x.net.idna.Idna_t_options.T_options>):Void {
            (@:checkr _o ?? throw "null pointer dereference")._mapping = _internal.golangdotorg.x.net.idna.Idna__validateregistration._validateRegistration;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L155"
            _internal.golangdotorg.x.net.idna.Idna_strictdomainname.strictDomainName(true)(_o);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L156"
            _internal.golangdotorg.x.net.idna.Idna_validatelabels.validateLabels(true)(_o);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L157"
            _internal.golangdotorg.x.net.idna.Idna_verifydnslength.verifyDNSLength(true)(_o);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/idna10.0.0.go#L158"
            _internal.golangdotorg.x.net.idna.Idna_bidirule.bidiRule()(_o);
        };
    }
