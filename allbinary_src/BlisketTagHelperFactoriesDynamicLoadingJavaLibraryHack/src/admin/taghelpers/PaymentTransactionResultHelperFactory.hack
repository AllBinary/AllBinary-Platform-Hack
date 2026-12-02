// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentTransactionResultHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_PaymentTransactionResultHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.PaymentTransactionResultHelper';
    public static dynamic $FACTORYNAME = 'PaymentTransactionResultFactory';

    public static function jclinit(): void {
        if (self::$jci_PaymentTransactionResultHelperFactory) {
            return;
        }
        self::$jci_PaymentTransactionResultHelperFactory = true;
    }

    public function initFields_PaymentTransactionResultHelperFactory(): this {
        return $this;
    }
    public function jinit_PaymentTransactionResultHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentTransactionResultHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentTransactionResultHelperFactory(): void {
    \admin\taghelpers\PaymentTransactionResultHelperFactory::jclinit();
}

