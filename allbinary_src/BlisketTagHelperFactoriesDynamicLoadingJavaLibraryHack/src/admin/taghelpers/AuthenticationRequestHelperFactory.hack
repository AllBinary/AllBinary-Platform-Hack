// Generated Code Do Not Modify
namespace admin\taghelpers;

class AuthenticationRequestHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_AuthenticationRequestHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.AuthenticationRequestHelper';
    public static dynamic $FACTORYNAME = 'AuthenticationRequestHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_AuthenticationRequestHelperFactory) {
            return;
        }
        self::$jci_AuthenticationRequestHelperFactory = true;
    }

    public function initFields_AuthenticationRequestHelperFactory(): this {
        return $this;
    }
    public function jinit_AuthenticationRequestHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AuthenticationRequestHelperFactory();
        return $this;
    }
    public function getInstance_2_HashMap_PageContext(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
    public function getInstance_2_HashMap_HttpServletRequest(dynamic $hashMap, dynamic $httpServletRequest): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $httpServletRequest);
    }
    public function getInstance_2(dynamic $a1, dynamic $a2): dynamic {
        if ((\JR::isA($a1, 'HashMap') || $a1 === null) && (\JR::isA($a2, 'PageContext') || $a2 === null)) {
            return $this->getInstance_2_HashMap_PageContext($a1, $a2);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null) && (\JR::isA($a2, 'HttpServletRequest') || $a2 === null)) {
            return $this->getInstance_2_HashMap_HttpServletRequest($a1, $a2);
        }
        return $this->getInstance_2_HashMap_PageContext($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_AuthenticationRequestHelperFactory(): void {
    \admin\taghelpers\AuthenticationRequestHelperFactory::jclinit();
}

