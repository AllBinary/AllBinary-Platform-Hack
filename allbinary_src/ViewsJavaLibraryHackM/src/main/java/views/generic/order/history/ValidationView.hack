// Generated Code Do Not Modify
namespace views\generic\order\history;

class ValidationView extends \views\generic\order\history\OrderHistoryView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public static bool $jci_ValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_ValidationView) {
            return;
        }
        self::$jci_ValidationView = true;
    }

    public function initFields_ValidationView(): this {
        return $this;
    }
    public function jinit_ValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_OrderHistoryView_1($transformInfoInterface);
        $this->initFields_ValidationView();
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
        return \org\allbinary\globals\MESSAGES::$CONTACTADMIN;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ValidationView(): void {
    \views\generic\order\history\ValidationView::jclinit();
}

