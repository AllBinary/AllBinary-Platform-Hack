// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentProcessHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_PaymentProcessHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentProcessHelperFactory) {
            return;
        }
        self::$jci_PaymentProcessHelperFactory = true;
    }

    public function initFields_PaymentProcessHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentProcessHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_PaymentProcessHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\PaymentProcessHelper())->jinit_PaymentProcessHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68696) {
            $jcN68696 = \JR::caught($jxN68696);
            if (($jcN68696 is \java\lang\Exception)) {
                $e = $jcN68696;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68696;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentProcessHelperFactory(): void {
    \admin\taghelpers\PaymentProcessHelperFactory::jclinit();
}

