// Generated Code Do Not Modify
namespace admin\taghelpers;

class PaymentProcessHelper extends \admin\taghelpers\TagHelper {
    public dynamic $paymentProcessorComponent = null;
    public static bool $jci_PaymentProcessHelper = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentProcessHelper) {
            return;
        }
        self::$jci_PaymentProcessHelper = true;
    }

    public function initFields_PaymentProcessHelper(): this {
        return $this;
    }
    public function jinit_PaymentProcessHelper_2(dynamic $propertiesHashMap, dynamic $pageContext): this {
        $this->jinit_TagHelper_0();
        $this->initFields_PaymentProcessHelper();
        $transformInfoInterface = \org\allbinary\logic\visual\transform\info\TransformInfoHttpFactory::getInstance_2($propertiesHashMap, $pageContext);
        $this->paymentProcessorComponent = (new \views\admin\payment\PaymentProcessorComponent())->jinit_PaymentProcessorComponent_1($transformInfoInterface);
        return $this;
    }
    public function process_0(): dynamic {
        return $this->paymentProcessorComponent->view_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentProcessHelper(): void {
    \admin\taghelpers\PaymentProcessHelper::jclinit();
}

