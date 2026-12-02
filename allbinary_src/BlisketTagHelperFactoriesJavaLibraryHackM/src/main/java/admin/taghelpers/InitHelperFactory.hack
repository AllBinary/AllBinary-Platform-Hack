// Generated Code Do Not Modify
namespace admin\taghelpers;

class InitHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_InitHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_InitHelperFactory) {
            return;
        }
        self::$jci_InitHelperFactory = true;
    }

    public function initFields_InitHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InitHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_InitHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\InitHelper())->jinit_InitHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68519) {
            $jcN68519 = \JR::caught($jxN68519);
            if (($jcN68519 is \java\lang\Exception)) {
                $e = $jcN68519;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68519;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InitHelperFactory(): void {
    \admin\taghelpers\InitHelperFactory::jclinit();
}

