// Generated Code Do Not Modify
namespace admin\taghelpers;

class ShippingAddressHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_ShippingAddressHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_ShippingAddressHelperFactory) {
            return;
        }
        self::$jci_ShippingAddressHelperFactory = true;
    }

    public function initFields_ShippingAddressHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ShippingAddressHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_ShippingAddressHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\ShippingAddressHelper())->jinit_ShippingAddressHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN69212) {
            $jcN69212 = \JR::caught($jxN69212);
            if (($jcN69212 is \java\lang\Exception)) {
                $e = $jcN69212;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69212;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingAddressHelperFactory(): void {
    \admin\taghelpers\ShippingAddressHelperFactory::jclinit();
}

