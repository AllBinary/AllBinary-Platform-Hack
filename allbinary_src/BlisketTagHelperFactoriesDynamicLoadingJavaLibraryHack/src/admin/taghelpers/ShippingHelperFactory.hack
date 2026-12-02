// Generated Code Do Not Modify
namespace admin\taghelpers;

class ShippingHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_ShippingHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.ShippingHelper';
    public static dynamic $FACTORYNAME = 'ShippingHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_ShippingHelperFactory) {
            return;
        }
        self::$jci_ShippingHelperFactory = true;
    }

    public function initFields_ShippingHelperFactory(): this {
        return $this;
    }
    public function jinit_ShippingHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ShippingHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingHelperFactory(): void {
    \admin\taghelpers\ShippingHelperFactory::jclinit();
}

