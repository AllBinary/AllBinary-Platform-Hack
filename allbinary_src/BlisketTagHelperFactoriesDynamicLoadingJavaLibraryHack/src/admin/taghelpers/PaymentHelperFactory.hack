// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_PaymentHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.PaymentHelper';
    public static dynamic $FACTORYNAME = 'PaymentHelperFactory';

    public static function jclinit(): void {
        if (self::$jci_PaymentHelperFactory) {
            return;
        }
        self::$jci_PaymentHelperFactory = true;
    }

    public function initFields_PaymentHelperFactory(): this {
        return $this;
    }
    public function jinit_PaymentHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentHelperFactory(): void {
    \admin\taghelpers\PaymentHelperFactory::jclinit();
}

