// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\types;

class TenderTypeFactory extends \java\lang\Object_ {
    public dynamic $CREDITCARD = null;
    public dynamic $CHECK = null;
    public dynamic $ACH = null;
    public static bool $jci_TenderTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TenderTypeFactory) {
            return;
        }
        self::$jci_TenderTypeFactory = true;
        self::$instance = (new \org\allbinary\business\user\commerce\money\payment\types\TenderTypeFactory())->jinit_TenderTypeFactory_0();
    }

    public function initFields_TenderTypeFactory(): this {
        $this->CREDITCARD = (new \org\allbinary\business\user\commerce\money\payment\types\TenderType())->jinit_TenderType_1('Credit Card');
        $this->CHECK = (new \org\allbinary\business\user\commerce\money\payment\types\TenderType())->jinit_TenderType_1('Check');
        $this->ACH = (new \org\allbinary\business\user\commerce\money\payment\types\TenderType())->jinit_TenderType_1('Ach');
        return $this;
    }

    public function jinit_TenderTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TenderTypeFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_TenderTypeFactory(): void {
    \org\allbinary\business\user\commerce\money\payment\types\TenderTypeFactory::jclinit();
}

