// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\types;

class BasicPaymentType extends \java\lang\Object_ {
    public dynamic $name = null;
    public dynamic $value = null;
    public dynamic $paymentGatewayInterfaceFactoryInterface = null;
    public dynamic $paymentGatewayDomNodeFactoryInterface = null;
    public static bool $jci_BasicPaymentType = false;

    public static function jclinit(): void {
        if (self::$jci_BasicPaymentType) {
            return;
        }
        self::$jci_BasicPaymentType = true;
    }

    public function initFields_BasicPaymentType(): this {
        return $this;
    }
    public function jinit_BasicPaymentType_1(dynamic $paymentMethod): this {
        $this->jinit_Object_0();
        $this->initFields_BasicPaymentType();
        $this->init_1($paymentMethod);
        return $this;
    }
    public function jinit_BasicPaymentType_3(dynamic $paymentMethod, dynamic $paymentGatewayInterfaceFactoryInterface, dynamic $paymentGatewayDomNodeFactoryInterface): this {
        $this->jinit_Object_0();
        $this->initFields_BasicPaymentType();
        $this->init_1($paymentMethod);
        $this->paymentGatewayInterfaceFactoryInterface = $paymentGatewayInterfaceFactoryInterface;
        $this->paymentGatewayDomNodeFactoryInterface = $paymentGatewayDomNodeFactoryInterface;
        return $this;
    }
    public function init_1(dynamic $paymentMethod): void {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $UNDERSCORE = '_';
        $hashMap->put_2(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE, $UNDERSCORE);
        $hashMap->put_2(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->EXTENSION_SEP, $UNDERSCORE);
        $hashMap->put_2('-', $UNDERSCORE);
        $replace = (new \org\allbinary\logic\string\regex\replace\Replace())->jinit_Replace_1($hashMap);
        $this->name = $replace->all_1($paymentMethod);
        $this->value = $paymentMethod;
        \org\allbinary\business\user\commerce\money\payment\types\BasicPaymentTypeUtil::getInstance_0()->add_1($this);
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getValue_0(): dynamic {
        return $this->value;
    }
    public function getPaymentGatewayInterfaceFactoryInterface_0(): dynamic {
        if (($this->paymentGatewayInterfaceFactoryInterface === null)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('PaymentGatewayInterfaceFactoryInterface is Null'));
        }
        return $this->paymentGatewayInterfaceFactoryInterface;
    }
    public function getPaymentGatewayDomNodeFactoryInterface_0(): dynamic {
        if (($this->paymentGatewayDomNodeFactoryInterface === null)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('PaymentGatewayDomNodeFactoryInterface is Null'));
        }
        return $this->paymentGatewayDomNodeFactoryInterface;
    }
    public function getKey_0(): dynamic {
        return $this->getName_0();
    }
    public function toVector_0(): dynamic {
        $vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $vector->add_1($this->name);
        $vector->add_1($this->value);
        return $vector;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$NAME), $this->name);
        $hashMap->put_2(\JV::toString_0(\org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayData::$VALUE), $this->value);
        return $hashMap;
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicPaymentType(): void {
    \org\allbinary\business\user\commerce\money\payment\types\BasicPaymentType::jclinit();
}

