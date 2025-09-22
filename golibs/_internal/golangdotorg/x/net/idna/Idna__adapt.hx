package _internal.golangdotorg.x.net.idna;
import _internal.golangdotorg.x.text.secure.bidirule.Bidirule;
import go._internal.unicode.utf8.Utf8;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import _internal.golangdotorg.x.text.unicode.bidi.Bidi;
function _adapt(_delta:go.GoInt32, _numPoints:go.GoInt32, _firstTime:Bool):go.GoInt32 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L205"
        if (_firstTime) {
            _delta = (_delta / ((700 : go.GoInt32)) : go.GoInt32);
        } else {
            _delta = (_delta / ((2 : go.GoInt32)) : go.GoInt32);
        };
        _delta = (_delta + ((_delta / _numPoints : go.GoInt32)) : go.GoInt32);
        var _k = ((0 : go.GoInt32) : go.GoInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L212"
        while ((_delta > (455 : go.GoInt32) : Bool)) {
            _delta = (_delta / ((35 : go.GoInt32)) : go.GoInt32);
            _k = (_k + ((36 : go.GoInt32)) : go.GoInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/idna/punycode.go#L216"
        return (_k + (((36 : go.GoInt32) * _delta : go.GoInt32) / ((_delta + (38 : go.GoInt32) : go.GoInt32)) : go.GoInt32) : go.GoInt32);
    }
