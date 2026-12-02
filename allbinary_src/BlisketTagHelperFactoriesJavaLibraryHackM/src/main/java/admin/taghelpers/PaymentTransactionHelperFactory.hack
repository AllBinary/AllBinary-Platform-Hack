// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentTransactionHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_PaymentTransactionHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentTransactionHelperFactory) {
            return;
        }
        self::$jci_PaymentTransactionHelperFactory = true;
    }

    public function initFields_PaymentTransactionHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentTransactionHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_PaymentTransactionHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\PaymentTransactionHelper())->jinit_PaymentTransactionHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68551) {
            $jcN68551 = \JR::caught($jxN68551);
            if (($jcN68551 is \java\lang\Exception)) {
                $e = $jcN68551;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68551;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentTransactionHelperFactory(): void {
    \admin\taghelpers\PaymentTransactionHelperFactory::jclinit();
}

