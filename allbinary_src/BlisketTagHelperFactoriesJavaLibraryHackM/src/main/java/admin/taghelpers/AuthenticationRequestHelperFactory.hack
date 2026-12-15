// Generated Code Do Not Modify
namespace admin\taghelpers;

class AuthenticationRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_AuthenticationRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AuthenticationRequestHelperFactory) {
            return;
        }
        self::$jci_AuthenticationRequestHelperFactory = true;
    }

    public function initFields_AuthenticationRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AuthenticationRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_AuthenticationRequestHelperFactory();
        return $this;
    }
    public function getInstance_2_HashMap_PageContext(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\AuthenticationRequestHelper())->jinit_AuthenticationRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68902) {
            $jcN68902 = \JR::caught($jxN68902);
            if (($jcN68902 is \java\lang\Exception)) {
                $e = $jcN68902;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68902;
            }
        }
    }
    public function getInstance_2_HashMap_HttpServletRequest(dynamic $hashMap, dynamic $httpServletRequest): dynamic {
        try {
            return (new \admin\taghelpers\AuthenticationRequestHelper())->jinit_AuthenticationRequestHelper_2($hashMap, $httpServletRequest);
        } catch (\Throwable $jxN69202) {
            $jcN69202 = \JR::caught($jxN69202);
            if (($jcN69202 is \java\lang\Exception)) {
                $e = $jcN69202;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69202;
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
function jclinit_AuthenticationRequestHelperFactory(): void {
    \admin\taghelpers\AuthenticationRequestHelperFactory::jclinit();
}

