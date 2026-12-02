// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasketHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_BasketHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasketHelperFactory) {
            return;
        }
        self::$jci_BasketHelperFactory = true;
    }

    public function initFields_BasketHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasketHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_BasketHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\BasketHelper())->jinit_BasketHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69244) {
            $jcN69244 = \JR::caught($jxN69244);
            if (($jcN69244 is \java\lang\Exception)) {
                $e = $jcN69244;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69244;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasketHelperFactory(): void {
    \admin\taghelpers\BasketHelperFactory::jclinit();
}

