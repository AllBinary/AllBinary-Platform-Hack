// Generated Code Do Not Modify
namespace views\admin\payment\gateways;

class SelectNewValidationView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public static bool $jci_SelectNewValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_SelectNewValidationView) {
            return;
        }
        self::$jci_SelectNewValidationView = true;
    }

    public function initFields_SelectNewValidationView(): this {
        return $this;
    }
    public function jinit_SelectNewValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_SelectNewValidationView();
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
        return (new \views\admin\payment\gateways\SelectNewView())->jinit_SelectNewView_1($this->getTransformInfoInterface_0())->view_0();
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_SelectNewValidationView(): void {
    \views\admin\payment\gateways\SelectNewValidationView::jclinit();
}

