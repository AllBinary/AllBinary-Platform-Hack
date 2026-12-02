// Generated Code Do Not Modify
namespace admin\taghelpers;

class BillingAddressHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_BillingAddressHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BillingAddressHelperFactory) {
            return;
        }
        self::$jci_BillingAddressHelperFactory = true;
    }

    public function initFields_BillingAddressHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BillingAddressHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_BillingAddressHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\BillingAddressHelper())->jinit_BillingAddressHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN85844) {
            $jcN85844 = \JR::caught($jxN85844);
            if (($jcN85844 is \java\lang\Exception)) {
                $e = $jcN85844;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN85844;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BillingAddressHelperFactory(): void {
    \admin\taghelpers\BillingAddressHelperFactory::jclinit();
}

