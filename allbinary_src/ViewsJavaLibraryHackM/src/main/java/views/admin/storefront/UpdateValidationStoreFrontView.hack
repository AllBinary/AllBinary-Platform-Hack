// Generated Code Do Not Modify
namespace views\admin\storefront;

class UpdateValidationStoreFrontView extends \views\admin\storefront\StoreFrontComponent implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_UpdateValidationStoreFrontView = false;

    public static function jclinit(): void {
        if (self::$jci_UpdateValidationStoreFrontView) {
            return;
        }
        self::$jci_UpdateValidationStoreFrontView = true;
    }

    public function initFields_UpdateValidationStoreFrontView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_UpdateValidationStoreFrontView_1(dynamic $transformInfoInterface): this {
        $this->jinit_StoreFrontComponent_1($transformInfoInterface);
        $this->initFields_UpdateValidationStoreFrontView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $valid = true;
            if ((\JR::same($this->newStoreFrontInterface->isValid_0(), false))) {
                $valid = false;
            }
            if ((\org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->newStoreFrontInterface->getName_0()) === null)) {
                $valid = false;
            }
            return $valid;
        } catch (\Throwable $jxN71244) {
            $jcN71244 = \JR::caught($jxN71244);
            if (($jcN71244 is \java\lang\Exception)) {
                $e = $jcN71244;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71244;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if ((\JR::same($this->newStoreFrontInterface->isValid_0(), false))) {
                $stringBuffer->append_1($this->newStoreFrontInterface->validationInfo_0());
            }
            if ((\org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->newStoreFrontInterface->getName_0()) === null)) {
                $stringBuffer->append_1('Store does not exist<br>');
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71685) {
            $jcN71685 = \JR::caught($jxN71685);
            if (($jcN71685 is \java\lang\Exception)) {
                $e = $jcN71685;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN71685;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_UpdateValidationStoreFrontView(): void {
    \views\admin\storefront\UpdateValidationStoreFrontView::jclinit();
}

