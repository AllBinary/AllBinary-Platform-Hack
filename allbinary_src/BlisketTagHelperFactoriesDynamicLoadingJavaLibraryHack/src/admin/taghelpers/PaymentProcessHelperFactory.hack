// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentProcessHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_PaymentProcessHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.PaymentProcessHelper';
    public static dynamic $FACTORYNAME = 'PaymentProcessFactory';

    public static function jclinit(): void {
        if (self::$jci_PaymentProcessHelperFactory) {
            return;
        }
        self::$jci_PaymentProcessHelperFactory = true;
    }

    public function initFields_PaymentProcessHelperFactory(): this {
        return $this;
    }
    public function jinit_PaymentProcessHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentProcessHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentProcessHelperFactory(): void {
    \admin\taghelpers\PaymentProcessHelperFactory::jclinit();
}

