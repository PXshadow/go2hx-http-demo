package net.idna;
/**
    * UnicodeVersion is the Unicode version from which the tables in this package are derived.
    
    
**/
var unicodeVersion : go.GoString = ("15.0.0" : go.GoString);
/**
    * Punycode is a Profile that does raw punycode processing with a minimum
    * of validation.
    
    
**/
var punycode(get, set) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>;
private function get_punycode():go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> return _internal.golangdotorg.x.net.idna.Idna_punycode.punycode;
private function set_punycode(v:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>):go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> {
    _internal.golangdotorg.x.net.idna.Idna_punycode.punycode = v;
    return v;
}
/**
    * Lookup is the recommended profile for looking up domain names, according
    * to Section 5 of RFC 5891. The exact configuration of this profile may
    * change over time.
    
    
**/
var lookup(get, set) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>;
private function get_lookup():go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> return _internal.golangdotorg.x.net.idna.Idna_lookup.lookup;
private function set_lookup(v:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>):go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> {
    _internal.golangdotorg.x.net.idna.Idna_lookup.lookup = v;
    return v;
}
/**
    * Display is the recommended profile for displaying domain names.
    * The configuration of this profile may change over time.
    
    
**/
var display(get, set) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>;
private function get_display():go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> return _internal.golangdotorg.x.net.idna.Idna_display.display;
private function set_display(v:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>):go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> {
    _internal.golangdotorg.x.net.idna.Idna_display.display = v;
    return v;
}
/**
    * Registration is the recommended profile for checking whether a given
    * IDN is valid for registration, according to Section 4 of RFC 5891.
    
    
**/
var registration(get, set) : go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>;
private function get_registration():go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> return _internal.golangdotorg.x.net.idna.Idna_registration.registration;
private function set_registration(v:go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile>):go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> {
    _internal.golangdotorg.x.net.idna.Idna_registration.registration = v;
    return v;
}
/**
    * A Profile defines the configuration of an IDNA mapper.
    
    
    * @see https://pkg.go.dev/angdotorg/x/net/idna/#Profile
**/
@:eager typedef Profile = _internal.golangdotorg.x.net.idna.Idna_profile.Profile;
/**
    * An Option configures a Profile at creation time.
    * @see https://pkg.go.dev/angdotorg/x/net/idna/#Option
**/
@:eager typedef Option = _internal.golangdotorg.x.net.idna.Idna_option.Option;
@:eager typedef Profile_asInterface = _internal.golangdotorg.x.net.idna.Idna_profile_asinterface.Profile_asInterface;
@:eager typedef ProfilePointer = _internal.golangdotorg.x.net.idna.Idna_profilepointer.ProfilePointer;
@:eager typedef Option_asInterface = _internal.golangdotorg.x.net.idna.Idna_option_asinterface.Option_asInterface;
@:eager typedef OptionPointer = _internal.golangdotorg.x.net.idna.Idna_optionpointer.OptionPointer;
@:eager typedef ProfilePointer_asInterface = _internal.golangdotorg.x.net.idna.Idna_profilepointer_asinterface.ProfilePointer_asInterface;
@:eager typedef ProfilePointerPointer = _internal.golangdotorg.x.net.idna.Idna_profilepointerpointer.ProfilePointerPointer;
@:eager typedef OptionPointer_asInterface = _internal.golangdotorg.x.net.idna.Idna_optionpointer_asinterface.OptionPointer_asInterface;
@:eager typedef OptionPointerPointer = _internal.golangdotorg.x.net.idna.Idna_optionpointerpointer.OptionPointerPointer;
/**
    * Package idna implements IDNA2008 using the compatibility processing
    * defined by UTS (Unicode Technical Standard) #46, which defines a standard to
    * deal with the transition from IDNA2003.
    * 
    * IDNA2008 (Internationalized Domain Names for Applications), is defined in RFC
    * 5890, RFC 5891, RFC 5892, RFC 5893 and RFC 5894.
    * UTS #46 is defined in https://www.unicode.org/reports/tr46.
    * See https://unicode.org/cldr/utility/idna.jsp for a visualization of the
    * differences between these two standards.
**/
class Idna {
    /**
        * ToASCII is a wrapper for Punycode.ToASCII.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#ToASCII
    **/
    static public inline function toASCII(_s:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return _internal.golangdotorg.x.net.idna.Idna_toascii.toASCII(_s);
    /**
        * ToUnicode is a wrapper for Punycode.ToUnicode.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#ToUnicode
    **/
    static public inline function toUnicode(_s:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } return _internal.golangdotorg.x.net.idna.Idna_tounicode.toUnicode(_s);
    /**
        * Transitional sets a Profile to use the Transitional mapping as defined in UTS
        * #46. This will cause, for example, "ß" to be mapped to "ss". Using the
        * transitional mapping provides a compromise between IDNA2003 and IDNA2008
        * compatibility. It is used by some browsers when resolving domain names. This
        * option is only meaningful if combined with MapForLookup.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#Transitional
    **/
    static public inline function transitional(_transitional:Bool):_internal.golangdotorg.x.net.idna.Idna_option.Option return _internal.golangdotorg.x.net.idna.Idna_transitional.transitional(_transitional);
    /**
        * VerifyDNSLength sets whether a Profile should fail if any of the IDN parts
        * are longer than allowed by the RFC.
        * 
        * This option corresponds to the VerifyDnsLength flag in UTS #46.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#VerifyDNSLength
    **/
    static public inline function verifyDNSLength(_verify:Bool):_internal.golangdotorg.x.net.idna.Idna_option.Option return _internal.golangdotorg.x.net.idna.Idna_verifydnslength.verifyDNSLength(_verify);
    /**
        * RemoveLeadingDots removes leading label separators. Leading runes that map to
        * dots, such as U+3002 IDEOGRAPHIC FULL STOP, are removed as well.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#RemoveLeadingDots
    **/
    static public inline function removeLeadingDots(_remove:Bool):_internal.golangdotorg.x.net.idna.Idna_option.Option return _internal.golangdotorg.x.net.idna.Idna_removeleadingdots.removeLeadingDots(_remove);
    /**
        * ValidateLabels sets whether to check the mandatory label validation criteria
        * as defined in Section 5.4 of RFC 5891. This includes testing for correct use
        * of hyphens ('-'), normalization, validity of runes, and the context rules.
        * In particular, ValidateLabels also sets the CheckHyphens and CheckJoiners flags
        * in UTS #46.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#ValidateLabels
    **/
    static public inline function validateLabels(_enable:Bool):_internal.golangdotorg.x.net.idna.Idna_option.Option return _internal.golangdotorg.x.net.idna.Idna_validatelabels.validateLabels(_enable);
    /**
        * CheckHyphens sets whether to check for correct use of hyphens ('-') in
        * labels. Most web browsers do not have this option set, since labels such as
        * "r3---sn-apo3qvuoxuxbt-j5pe" are in common use.
        * 
        * This option corresponds to the CheckHyphens flag in UTS #46.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#CheckHyphens
    **/
    static public inline function checkHyphens(_enable:Bool):_internal.golangdotorg.x.net.idna.Idna_option.Option return _internal.golangdotorg.x.net.idna.Idna_checkhyphens.checkHyphens(_enable);
    /**
        * CheckJoiners sets whether to check the ContextJ rules as defined in Appendix
        * A of RFC 5892, concerning the use of joiner runes.
        * 
        * This option corresponds to the CheckJoiners flag in UTS #46.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#CheckJoiners
    **/
    static public inline function checkJoiners(_enable:Bool):_internal.golangdotorg.x.net.idna.Idna_option.Option return _internal.golangdotorg.x.net.idna.Idna_checkjoiners.checkJoiners(_enable);
    /**
        * StrictDomainName limits the set of permissible ASCII characters to those
        * allowed in domain names as defined in RFC 1034 (A-Z, a-z, 0-9 and the
        * hyphen). This is set by default for MapForLookup and ValidateForRegistration,
        * but is only useful if ValidateLabels is set.
        * 
        * This option is useful, for instance, for browsers that allow characters
        * outside this range, for example a '_' (U+005F LOW LINE). See
        * http://www.rfc-editor.org/std/std3.txt for more details.
        * 
        * This option corresponds to the UseSTD3ASCIIRules flag in UTS #46.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#StrictDomainName
    **/
    static public inline function strictDomainName(_use:Bool):_internal.golangdotorg.x.net.idna.Idna_option.Option return _internal.golangdotorg.x.net.idna.Idna_strictdomainname.strictDomainName(_use);
    /**
        * BidiRule enables the Bidi rule as defined in RFC 5893. Any application
        * that relies on proper validation of labels should include this rule.
        * 
        * This option corresponds to the CheckBidi flag in UTS #46.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#BidiRule
    **/
    static public inline function bidiRule():_internal.golangdotorg.x.net.idna.Idna_option.Option return _internal.golangdotorg.x.net.idna.Idna_bidirule.bidiRule();
    /**
        * ValidateForRegistration sets validation options to verify that a given IDN is
        * properly formatted for registration as defined by Section 4 of RFC 5891.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#ValidateForRegistration
    **/
    static public inline function validateForRegistration():_internal.golangdotorg.x.net.idna.Idna_option.Option return _internal.golangdotorg.x.net.idna.Idna_validateforregistration.validateForRegistration();
    /**
        * MapForLookup sets validation and mapping options such that a given IDN is
        * transformed for domain name lookup according to the requirements set out in
        * Section 5 of RFC 5891. The mappings follow the recommendations of RFC 5894,
        * RFC 5895 and UTS 46. It does not add the Bidi Rule. Use the BidiRule option
        * to add this check.
        * 
        * The mappings include normalization and mapping case, width and other
        * compatibility mappings.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#MapForLookup
    **/
    static public inline function mapForLookup():_internal.golangdotorg.x.net.idna.Idna_option.Option return _internal.golangdotorg.x.net.idna.Idna_mapforlookup.mapForLookup();
    /**
        * New creates a new Profile.
        * 
        * With no options, the returned Profile is the most permissive and equals the
        * Punycode Profile. Options can be passed to further restrict the Profile. The
        * MapForLookup and ValidateForRegistration options set a collection of options,
        * for lookup and registration purposes respectively, which can be tailored by
        * adding more fine-grained options, where later options override earlier
        * options.
        * @see https://pkg.go.dev/angdotorg/x/net/idna/#New_
    **/
    static public inline function new_(_o:haxe.Rest<Option>):go.Ref<_internal.golangdotorg.x.net.idna.Idna_profile.Profile> return _internal.golangdotorg.x.net.idna.Idna_new_.new_(...[for (i in _o) i]);
}
