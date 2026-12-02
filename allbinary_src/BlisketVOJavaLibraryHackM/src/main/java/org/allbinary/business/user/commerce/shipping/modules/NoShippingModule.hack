// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\shipping\modules;

class NoShippingModule extends \java\lang\Object_ implements \org\allbinary\business\user\commerce\shipping\modules\ShippingInterface {
    public dynamic $commonStrings = null;
    public dynamic $name = null;
    public dynamic $description = null;
    public static bool $jci_NoShippingModule = false;

    public static function jclinit(): void {
        if (self::$jci_NoShippingModule) {
            return;
        }
        self::$jci_NoShippingModule = true;
    }

    public function initFields_NoShippingModule(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->name = 'No Shipping';
        $this->description = 'This shipping method is for items that are not shipped.';
        return $this;
    }
    public function jinit_NoShippingModule_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NoShippingModule();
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
function jclinit_NoShippingModule(): void {
    \org\allbinary\business\user\commerce\shipping\modules\NoShippingModule::jclinit();
}

