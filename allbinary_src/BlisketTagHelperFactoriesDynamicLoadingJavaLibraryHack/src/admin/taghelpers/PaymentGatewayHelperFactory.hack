// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentGatewayHelperFactory extends \java\lang\Object_ implements \admin\taghelpers\TagHelperFactoryInterface {
    public static bool $jci_PaymentGatewayHelperFactory = false;
    public static dynamic $CLASSNAME = 'admin.taghelpers.PaymentGatewayHelper';
    public static dynamic $FACTORYNAME = 'PaymentGatewayFactory';

    public static function jclinit(): void {
        if (self::$jci_PaymentGatewayHelperFactory) {
            return;
        }
        self::$jci_PaymentGatewayHelperFactory = true;
    }

    public function initFields_PaymentGatewayHelperFactory(): this {
        return $this;
    }
    public function jinit_PaymentGatewayHelperFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentGatewayHelperFactory();
        return $this;
    }
    public function getInstance_2(dynamic $hashMap, dynamic $pageContext): dynamic {
        return \admin\taghelpers\HelperFactory::getInstance_4(self::$FACTORYNAME, self::$CLASSNAME, $hashMap, $pageContext);
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentGatewayHelperFactory(): void {
    \admin\taghelpers\PaymentGatewayHelperFactory::jclinit();
}

