// Generated Code Do Not Modify
namespace admin\taghelpers;

class UserHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_UserHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_UserHelperFactory) {
            return;
        }
        self::$jci_UserHelperFactory = true;
    }

    public function initFields_UserHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_UserHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_UserHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\UserHelper())->jinit_UserHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN85221) {
            $jcN85221 = \JR::caught($jxN85221);
            if (($jcN85221 is \java\lang\Exception)) {
                $e = $jcN85221;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN85221;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_UserHelperFactory(): void {
    \admin\taghelpers\UserHelperFactory::jclinit();
}

