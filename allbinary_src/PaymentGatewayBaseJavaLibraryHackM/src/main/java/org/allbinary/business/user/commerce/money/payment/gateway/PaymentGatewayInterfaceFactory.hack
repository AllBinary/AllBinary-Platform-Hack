// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\gateway;

class PaymentGatewayInterfaceFactory extends \java\lang\Object_ implements \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayInterfaceFactoryInterface {
    public dynamic $logUtil = null;
    public static bool $jci_PaymentGatewayInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentGatewayInterfaceFactory) {
            return;
        }
        self::$jci_PaymentGatewayInterfaceFactory = true;
    }

    public function initFields_PaymentGatewayInterfaceFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentGatewayInterfaceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentGatewayInterfaceFactory();
        return $this;
    }
    public function getInstance_1_HttpServletRequest(dynamic $httpServletRequest): dynamic {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PAYMENT)) {
                $this->logUtil->putF_3('Getting', $this, $commonStrings->GET_INSTANCE);
            }
            return $this->getInstance_1((new \org\allbinary\logic\communication\http\request\RequestParams())->jinit_RequestParams_1($httpServletRequest)->toHashMap_0());
        } catch (\Throwable $jxN70721) {
            $jcN70721 = \JR::caught($jxN70721);
            if (($jcN70721 is \java\lang\Exception)) {
                $e = $jcN70721;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PAYMENTERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'getInstance(HttpServletRequest)', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70721;
            }
        }
    }
    public function getInstance_1_BasicPaymentType(dynamic $paymentType): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$NAME), $paymentType->getName_0());
        return $this->getInstance_1($hashMap);
    }
    public function getInstance_1_HashMap(dynamic $hashMap): dynamic {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        try {
            $gatewayName = $hashMap->get_1(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$NAME));
            $paymentType = \org\allbinary\business\user\commerce\money\payment\types\BasicPaymentTypeUtil::getInstance_0()->get_1($gatewayName);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PAYMENT)) {
                $this->logUtil->putF_3(((('Getting PaymentGatewayInterface for PaymentType: ' . \JR::s($paymentType->getName_0())) . ' with: ') . \JR::str($hashMap)), $this, $commonStrings->GET_INSTANCE);
            }
            $paymentGatewayInterfaceFactoryInterface = $paymentType->getPaymentGatewayInterfaceFactoryInterface_0();
            return $paymentGatewayInterfaceFactoryInterface->getInstance_1($hashMap);
        } catch (\Throwable $jxN71368) {
            $jcN71368 = \JR::caught($jxN71368);
            if (($jcN71368 is \java\lang\Exception)) {
                $e = $jcN71368;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PAYMENTERROR)) {
                $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->GET_INSTANCE, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71368;
            }
        }
    }
    public function getInstance_1(dynamic $a1): dynamic {
        if ((\JR::isA($a1, 'HttpServletRequest') || $a1 === null)) {
            return $this->getInstance_1_HttpServletRequest($a1);
        }
        if ((\JR::isA($a1, 'BasicPaymentType') || $a1 === null)) {
            return $this->getInstance_1_BasicPaymentType($a1);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return $this->getInstance_1_HashMap($a1);
        }
        return $this->getInstance_1_HttpServletRequest($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentGatewayInterfaceFactory(): void {
    \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayInterfaceFactory::jclinit();
}

