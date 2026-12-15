// Generated Code Do Not Modify
namespace admin\taghelpers;

class AuthenticationHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_AuthenticationHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AuthenticationHelperFactory) {
            return;
        }
        self::$jci_AuthenticationHelperFactory = true;
    }

    public function initFields_AuthenticationHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AuthenticationHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_AuthenticationHelperFactory();
        return $this;
    }
    public function getInstance_2_HashMap_PageContext(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\AuthenticationHelper())->jinit_AuthenticationHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69162) {
            $jcN69162 = \JR::caught($jxN69162);
            if (($jcN69162 is \java\lang\Exception)) {
                $e = $jcN69162;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69162;
            }
        }
    }
    public function getInstance_2_HashMap_HttpServletRequest(dynamic $hashMap, dynamic $httpServletRequest): dynamic {
        try {
            return (new \admin\taghelpers\AuthenticationHelper())->jinit_AuthenticationHelper_2($hashMap, $httpServletRequest);
        } catch (\Throwable $jxN69462) {
            $jcN69462 = \JR::caught($jxN69462);
            if (($jcN69462 is \java\lang\Exception)) {
                $e = $jcN69462;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69462;
            }
        }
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
function jclinit_AuthenticationHelperFactory(): void {
    \admin\taghelpers\AuthenticationHelperFactory::jclinit();
}

