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
        } catch (\Throwable $jxN68874) {
            $jcN68874 = \JR::caught($jxN68874);
            if (($jcN68874 is \java\lang\Exception)) {
                $e = $jcN68874;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68874;
            }
        }
    }
    public function getInstance_2_HashMap_HttpServletRequest(dynamic $hashMap, dynamic $httpServletRequest): dynamic {
        try {
            return (new \admin\taghelpers\AuthenticationRequestHelper())->jinit_AuthenticationRequestHelper_2($hashMap, $httpServletRequest);
        } catch (\Throwable $jxN69174) {
            $jcN69174 = \JR::caught($jxN69174);
            if (($jcN69174 is \java\lang\Exception)) {
                $e = $jcN69174;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69174;
            }
        }
    }
    public function getInstance_2(dynamic $a1, dynamic $a2): dynamic {
        if (\JR::isA($a1, 'HashMap') && \JR::isA($a2, 'PageContext')) {
            return $this->getInstance_2_HashMap_PageContext($a1, $a2);
        }
        if (\JR::isA($a1, 'HashMap') && \JR::isA($a2, 'HttpServletRequest')) {
            return $this->getInstance_2_HashMap_HttpServletRequest($a1, $a2);
        }
        return $this->getInstance_2_HashMap_PageContext($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_AuthenticationRequestHelperFactory(): void {
    \admin\taghelpers\AuthenticationRequestHelperFactory::jclinit();
}

