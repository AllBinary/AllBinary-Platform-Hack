// Generated Code Do Not Modify
namespace views\admin\payment\gateway;

class GatewayValidationView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public static bool $jci_GatewayValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_GatewayValidationView) {
            return;
        }
        self::$jci_GatewayValidationView = true;
    }

    public function initFields_GatewayValidationView(): this {
        return $this;
    }
    public function jinit_GatewayValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_GatewayValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        return true;
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function validationInfo_0(): dynamic {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('validationInfo'));
    }
    public function toXmlDoc_0(): dynamic {
        return null;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        return null;
    }
    public function view_0(): dynamic {
        return (new \views\admin\payment\gateway\GatewayView())->jinit_GatewayView_1($this->getTransformInfoInterface_0())->view_0();
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GatewayValidationView(): void {
    \views\admin\payment\gateway\GatewayValidationView::jclinit();
}

