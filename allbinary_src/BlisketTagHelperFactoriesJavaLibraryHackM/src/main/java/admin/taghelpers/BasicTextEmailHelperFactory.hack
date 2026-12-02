// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasicTextEmailHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_BasicTextEmailHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasicTextEmailHelperFactory) {
            return;
        }
        self::$jci_BasicTextEmailHelperFactory = true;
    }

    public function initFields_BasicTextEmailHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicTextEmailHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_BasicTextEmailHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\BasicTextEmailHelper())->jinit_BasicTextEmailHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68457) {
            $jcN68457 = \JR::caught($jxN68457);
            if (($jcN68457 is \java\lang\Exception)) {
                $e = $jcN68457;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68457;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicTextEmailHelperFactory(): void {
    \admin\taghelpers\BasicTextEmailHelperFactory::jclinit();
}

