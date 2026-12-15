// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\widgets\title;

class TitleValidation extends \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleView implements \org\allbinary\logic\control\validate\ValidationInterface {
    public dynamic $logUtil = null;
    public static bool $jci_TitleValidation = false;

    public static function jclinit(): void {
        if (self::$jci_TitleValidation) {
            return;
        }
        self::$jci_TitleValidation = true;
    }

    public function initFields_TitleValidation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TitleValidation_0(): this {
        $this->jinit_TitleView_0();
        $this->initFields_TitleValidation();
        return $this;
    }
    public function jinit_TitleValidation_1_Node(dynamic $node): this {
        $this->jinit_TitleView_1($node);
        $this->initFields_TitleValidation();
        return $this;
    }
    public function jinit_TitleValidation_1_HashMap(dynamic $hashMap): this {
        $this->jinit_TitleView_1($hashMap);
        $this->initFields_TitleValidation();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3('TitleValidation', $this, $this->commonStrings->IS_VALID);
            }
            $valid = true;
            if ((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isValidRequired_3($this->getTitle_0(), 1, \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleData::getInstance_0()->MAXLEN))) {
                $valid = false;
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('TitleValidation: ' . \JR::str($valid)), $this, $this->commonStrings->IS_VALID);
            }
            return $valid;
        } catch (\Throwable $jxN70790) {
            $jcN70790 = \JR::caught($jxN70790);
            if (($jcN70790 is \java\lang\Exception)) {
                $e = $jcN70790;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70790;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1('Title is not valid.');
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71416) {
            $jcN71416 = \JR::caught($jxN71416);
            if (($jcN71416 is \java\lang\Exception)) {
                $e = $jcN71416;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN71416;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function jinit_TitleValidation_1(dynamic $a1): this {
        if ((\JR::isA($a1, 'Node') || $a1 === null)) {
            return $this->jinit_TitleValidation_1_Node($a1);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null)) {
            return $this->jinit_TitleValidation_1_HashMap($a1);
        }
        return $this->jinit_TitleValidation_1_Node($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_TitleValidation(): void {
    \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleValidation::jclinit();
}

