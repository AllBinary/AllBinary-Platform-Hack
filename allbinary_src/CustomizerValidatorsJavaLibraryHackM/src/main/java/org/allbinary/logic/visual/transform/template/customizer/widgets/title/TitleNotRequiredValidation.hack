// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\template\customizer\widgets\title;

class TitleNotRequiredValidation extends \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleView implements \org\allbinary\logic\control\validate\ValidationInterface {
    public dynamic $logUtil = null;
    public static bool $jci_TitleNotRequiredValidation = false;

    public static function jclinit(): void {
        if (self::$jci_TitleNotRequiredValidation) {
            return;
        }
        self::$jci_TitleNotRequiredValidation = true;
    }

    public function initFields_TitleNotRequiredValidation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TitleNotRequiredValidation_0(): this {
        $this->jinit_TitleView_0();
        $this->initFields_TitleNotRequiredValidation();
        return $this;
    }
    public function jinit_TitleNotRequiredValidation_1_Node(dynamic $node): this {
        $this->jinit_TitleView_1($node);
        $this->initFields_TitleNotRequiredValidation();
        return $this;
    }
    public function jinit_TitleNotRequiredValidation_1_HashMap(dynamic $hashMap): this {
        $this->jinit_TitleView_1($hashMap);
        $this->initFields_TitleNotRequiredValidation();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->IS_VALID);
            }
            $valid = true;
            if ((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isValidNotRequired_3($this->getTitle_0(), 0, \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleData::getInstance_0()->MAXLEN))) {
                $valid = false;
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Title: ');
                $stringBuffer->append_1($this->getTitle_0());
                $stringBuffer->append_1('End: ');
                $stringBuffer->appendboolean_1($valid);
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->commonStrings->IS_VALID);
            }
            return $valid;
        } catch (\Throwable $jxN69627) {
            $jcN69627 = \JR::caught($jxN69627);
            if (($jcN69627 is \java\lang\Exception)) {
                $e = $jcN69627;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN69627;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1('Title is not valid.');
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN70425) {
            $jcN70425 = \JR::caught($jxN70425);
            if (($jcN70425 is \java\lang\Exception)) {
                $e = $jcN70425;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN70425;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function jinit_TitleNotRequiredValidation_1(dynamic $a1): this {
        if (\JR::isA($a1, 'Node')) {
            return $this->jinit_TitleNotRequiredValidation_1_Node($a1);
        }
        if (\JR::isA($a1, 'HashMap')) {
            return $this->jinit_TitleNotRequiredValidation_1_HashMap($a1);
        }
        return $this->jinit_TitleNotRequiredValidation_1_Node($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_TitleNotRequiredValidation(): void {
    \org\allbinary\logic\visual\transform\template\customizer\widgets\title\TitleNotRequiredValidation::jclinit();
}

