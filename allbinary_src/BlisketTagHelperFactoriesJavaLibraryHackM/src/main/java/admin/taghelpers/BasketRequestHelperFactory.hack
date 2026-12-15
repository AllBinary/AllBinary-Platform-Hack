// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasketRequestHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_BasketRequestHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasketRequestHelperFactory) {
            return;
        }
        self::$jci_BasketRequestHelperFactory = true;
    }

    public function initFields_BasketRequestHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasketRequestHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_BasketRequestHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\BasketRequestHelper())->jinit_BasketRequestHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69477) {
            $jcN69477 = \JR::caught($jxN69477);
            if (($jcN69477 is \java\lang\Exception)) {
                $e = $jcN69477;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69477;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasketRequestHelperFactory(): void {
    \admin\taghelpers\BasketRequestHelperFactory::jclinit();
}

