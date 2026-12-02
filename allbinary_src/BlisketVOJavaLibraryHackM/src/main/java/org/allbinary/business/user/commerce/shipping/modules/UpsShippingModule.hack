// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\shipping\modules;

class UpsShippingModule extends \java\lang\Object_ implements \org\allbinary\business\user\commerce\shipping\modules\ShippingInterface {
    public dynamic $name = null;
    public dynamic $description = null;
    public static bool $jci_UpsShippingModule = false;

    public static function jclinit(): void {
        if (self::$jci_UpsShippingModule) {
            return;
        }
        self::$jci_UpsShippingModule = true;
    }

    public function initFields_UpsShippingModule(): this {
        $this->name = 'UPS';
        $this->description = 'Brown Mail';
        return $this;
    }
    public function jinit_UpsShippingModule_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UpsShippingModule();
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
function jclinit_UpsShippingModule(): void {
    \org\allbinary\business\user\commerce\shipping\modules\UpsShippingModule::jclinit();
}

