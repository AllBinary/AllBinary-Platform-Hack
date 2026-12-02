// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentTransactionHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_PaymentTransactionHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.PaymentTransactionHelper';
    public static dynamic $FACTORYNAME = 'PaymentTransactionFactory';

    public static function jclinit(): void {
        if (self::$jci_PaymentTransactionHelperFactory) {
            return;
        }
        self::$jci_PaymentTransactionHelperFactory = true;
    }

    public function initFields_PaymentTransactionHelperFactory(): this {
        return $this;
    }
    public function jinit_PaymentTransactionHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentTransactionHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentTransactionHelperFactory(): void {
    \admin\taghelpers\PaymentTransactionHelperFactory::jclinit();
}

