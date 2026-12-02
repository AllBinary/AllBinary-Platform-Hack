// Generated Code Do Not Modify
namespace admin\taghelpers;

class ShippingHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_ShippingHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ShippingHelperFactory) {
            return;
        }
        self::$jci_ShippingHelperFactory = true;
    }

    public function initFields_ShippingHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ShippingHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_ShippingHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\ShippingHelper())->jinit_ShippingHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69210) {
            $jcN69210 = \JR::caught($jxN69210);
            if (($jcN69210 is \java\lang\Exception)) {
                $e = $jcN69210;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69210;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingHelperFactory(): void {
    \admin\taghelpers\ShippingHelperFactory::jclinit();
}

