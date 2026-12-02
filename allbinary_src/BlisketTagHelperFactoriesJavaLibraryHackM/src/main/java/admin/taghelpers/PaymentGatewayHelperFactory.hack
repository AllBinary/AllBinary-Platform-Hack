// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentGatewayHelperFactory extends \admin\taghelpers\TagHelperFactory {
    public dynamic $logUtil = null;
    public static bool $jci_PaymentGatewayHelperFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentGatewayHelperFactory) {
            return;
        }
        self::$jci_PaymentGatewayHelperFactory = true;
    }

    public function initFields_PaymentGatewayHelperFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentGatewayHelperFactory_0(): this {
        $this->jinit_TagHelperFactory_0();
        $this->initFields_PaymentGatewayHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        try {
            return (new \admin\taghelpers\PaymentGatewayHelper())->jinit_PaymentGatewayHelper_2($hashMap, $pageContext);
        } catch (\Throwable $jxN68894) {
            $jcN68894 = \JR::caught($jxN68894);
            if (($jcN68894 is \java\lang\Exception)) {
                $e = $jcN68894;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERFACTORYERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN68894;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentGatewayHelperFactory(): void {
    \admin\taghelpers\PaymentGatewayHelperFactory::jclinit();
}

