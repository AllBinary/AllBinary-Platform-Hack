// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\shipping\modules;

class FedExShippingModule extends \java\lang\Object_ implements \org\allbinary\business\user\commerce\shipping\modules\ShippingInterface {
    public dynamic $name = null;
    public dynamic $description = null;
    public static bool $jci_FedExShippingModule = false;

    public static function jclinit(): void {
        if (self::$jci_FedExShippingModule) {
            return;
        }
        self::$jci_FedExShippingModule = true;
    }

    public function initFields_FedExShippingModule(): this {
        $this->name = 'FedEx';
        $this->description = 'Fast Mail';
        return $this;
    }
    public function jinit_FedExShippingModule_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FedExShippingModule();
        return $this;
    }
    public function getCost_1(dynamic $order): dynamic {
        return (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_0();
    }
    public function getDescription_0(): dynamic {
        return $this->description;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_FedExShippingModule(): void {
    \org\allbinary\business\user\commerce\shipping\modules\FedExShippingModule::jclinit();
}

