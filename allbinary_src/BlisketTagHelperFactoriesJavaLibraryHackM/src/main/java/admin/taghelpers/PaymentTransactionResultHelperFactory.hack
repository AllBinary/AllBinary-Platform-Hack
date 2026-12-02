// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentTransactionResultHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_PaymentTransactionResultHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentTransactionResultHelperFactory) {
            return;
        }
        self::$jci_PaymentTransactionResultHelperFactory = true;
    }

    public function initFields_PaymentTransactionResultHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentTransactionResultHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_PaymentTransactionResultHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\PaymentTransactionResultHelper())->jinit_PaymentTransactionResultHelper_2($hashMap, $pageContext);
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
function jclinit_PaymentTransactionResultHelperFactory(): void {
    \admin\taghelpers\PaymentTransactionResultHelperFactory::jclinit();
}

