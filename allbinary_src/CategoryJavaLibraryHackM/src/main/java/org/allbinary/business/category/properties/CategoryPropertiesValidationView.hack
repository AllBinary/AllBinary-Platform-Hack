// Generated Code Do Not Modify
namespace org\allbinary\business\category\properties;

class CategoryPropertiesValidationView extends \org\allbinary\business\category\properties\CategoryPropertiesView implements \org\allbinary\logic\control\validate\ValidationInterface {
    public dynamic $logUtil = null;
    public static bool $jci_CategoryPropertiesValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_CategoryPropertiesValidationView) {
            return;
        }
        self::$jci_CategoryPropertiesValidationView = true;
    }

    public function initFields_CategoryPropertiesValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CategoryPropertiesValidationView_1(dynamic $categoryPropertiesInterface): this {
        $this->jinit_CategoryPropertiesView_1($categoryPropertiesInterface);
        $this->initFields_CategoryPropertiesValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        return $this->categoryPropertiesInterface->isValid_0();
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->categoryPropertiesInterface->validationInfo_0());
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN69091) {
            $jcN69091 = \JR::caught($jxN69091);
            if (($jcN69091 is \java\lang\Exception)) {
                $e = $jcN69091;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation info error', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Data';
            } else {
                throw $jxN69091;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryPropertiesValidationView(): void {
    \org\allbinary\business\category\properties\CategoryPropertiesValidationView::jclinit();
}

