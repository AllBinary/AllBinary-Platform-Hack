// Generated Code Do Not Modify
namespace views\compound;

class CompoundComponentView extends \views\business\context\modules\storefront\HttpStoreComponentView {
    public dynamic $logUtil = null;
    public static bool $jci_CompoundComponentView = false;

    public static function jclinit(): void {
        if (self::$jci_CompoundComponentView) {
            return;
        }
        self::$jci_CompoundComponentView = true;
    }

    public function initFields_CompoundComponentView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CompoundComponentView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_CompoundComponentView();
        return $this;
    }
    public function view_0(): dynamic {
        try {
            $success = \org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($this->getDoc_0());
            $result = (new \views\compound\CompoundTransform())->jinit_CompoundTransform_1($this->getTransformInfoInterface_0())->translate_1($success);
            return $result;
        } catch (\Throwable $jxN70039) {
            $jcN70039 = \JR::caught($jxN70039);
            if (($jcN70039 is \java\lang\Exception)) {
                $e = $jcN70039;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70039;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CompoundComponentView(): void {
    \views\compound\CompoundComponentView::jclinit();
}

