// Generated Code Do Not Modify
namespace admin\taghelpers;

class ShippingAddressHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_ShippingAddressHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.ShippingAddressHelper';
    public static dynamic $FACTORYNAME = 'ShippingAddressHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_ShippingAddressHelperFactory) {
            return;
        }
        self::$jci_ShippingAddressHelperFactory = true;
    }

    public function initFields_ShippingAddressHelperFactory(): this {
        return $this;
    }
    public function jinit_ShippingAddressHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShippingAddressHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingAddressHelperFactory(): void {
    \admin\taghelpers\ShippingAddressHelperFactory::jclinit();
}

