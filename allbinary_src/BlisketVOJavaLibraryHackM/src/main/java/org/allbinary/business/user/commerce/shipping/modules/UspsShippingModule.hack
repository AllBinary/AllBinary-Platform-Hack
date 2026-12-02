// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\shipping\modules;

class UspsShippingModule extends \java\lang\Object_ implements \org\allbinary\business\user\commerce\shipping\modules\ShippingInterface {
    public dynamic $name = null;
    public dynamic $description = null;
    public static bool $jci_UspsShippingModule = false;

    public static function jclinit(): void {
        if (self::$jci_UspsShippingModule) {
            return;
        }
        self::$jci_UspsShippingModule = true;
    }

    public function initFields_UspsShippingModule(): this {
        $this->name = 'USPS';
        $this->description = 'Snail Mail';
        return $this;
    }
    public function jinit_UspsShippingModule_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UspsShippingModule();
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
function jclinit_UspsShippingModule(): void {
    \org\allbinary\business\user\commerce\shipping\modules\UspsShippingModule::jclinit();
}

