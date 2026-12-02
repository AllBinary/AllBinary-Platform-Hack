// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_PaymentHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentHelperFactory) {
            return;
        }
        self::$jci_PaymentHelperFactory = true;
    }

    public function initFields_PaymentHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_PaymentHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\PaymentHelper())->jinit_PaymentHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN85543) {
            $jcN85543 = \JR::caught($jxN85543);
            if (($jcN85543 is \java\lang\Exception)) {
                $e = $jcN85543;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN85543;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentHelperFactory(): void {
    \admin\taghelpers\PaymentHelperFactory::jclinit();
}

