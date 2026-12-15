// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment;

class PaymentFactory extends \java\lang\Object_ {
    public static bool $jci_PaymentFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentFactory) {
            return;
        }
        self::$jci_PaymentFactory = true;
    }

    public function initFields_PaymentFactory(): this {
        return $this;
    }
    public function jinit_PaymentFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentFactory();
        return $this;
    }
    public static function getInstance_1(dynamic $request): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        try {
            return (new \org\allbinary\business\user\commerce\money\payment\Payment())->jinit_Payment_1($request);
        } catch (\Throwable $jxN69007) {
            $jcN69007 = \JR::caught($jxN69007);
            if (($jcN69007 is \java\lang\Exception)) {
                $e = $jcN69007;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->FACTORYERROR)) {
                $logUtil->put_4($commonStrings->EXCEPTION, 'PaymentFactory', $commonStrings->GET_INSTANCE, $e);
            }
            return null;
            } else {
                throw $jxN69007;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentFactory(): void {
    \org\allbinary\business\user\commerce\money\payment\PaymentFactory::jclinit();
}

