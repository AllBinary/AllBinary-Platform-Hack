// Generated Code Do Not Modify
namespace admin\taghelpers;

class BillingAddressHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_BillingAddressHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.BillingAddressHelper';
    public static dynamic $FACTORYNAME = 'BillingAddressHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_BillingAddressHelperFactory) {
            return;
        }
        self::$jci_BillingAddressHelperFactory = true;
    }

    public function initFields_BillingAddressHelperFactory(): this {
        return $this;
    }
    public function jinit_BillingAddressHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BillingAddressHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_BillingAddressHelperFactory(): void {
    \admin\taghelpers\BillingAddressHelperFactory::jclinit();
}

