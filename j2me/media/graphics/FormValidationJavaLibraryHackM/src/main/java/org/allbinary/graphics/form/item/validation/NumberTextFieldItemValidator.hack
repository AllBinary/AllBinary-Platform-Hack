// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item\validation;

class NumberTextFieldItemValidator extends \org\allbinary\logic\control\validate\ValidatorBase {
    public dynamic $textFieldItem = null;
    public int $min = 0;
    public int $max = 0;
    public int $maxChars = 0;
    public static bool $jci_NumberTextFieldItemValidator = false;

    public static function jclinit(): void {
        if (self::$jci_NumberTextFieldItemValidator) {
            return;
        }
        self::$jci_NumberTextFieldItemValidator = true;
    }

    public function initFields_NumberTextFieldItemValidator(): this {
        return $this;
    }
    public function jinit_NumberTextFieldItemValidator_4(dynamic $textFieldItem, int $maxChars, int $min, int $max): this {
        $this->jinit_ValidatorBase_0();
        $this->initFields_NumberTextFieldItemValidator();
        $this->textFieldItem = $textFieldItem;
        $this->min = $min;
        $this->max = $max;
        $this->maxChars = $maxChars;
        return $this;
    }
    public function isNumberValid_1(dynamic $value): dynamic {
        return \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE;
    }
    public function toNumberVector_1(dynamic $value): dynamic {
        return (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
    }
    public function isValid_0(): dynamic {
        $result = \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE;
        $string = $this->textFieldItem->getString_0();
        $textLength = \JS::length_0($string);
        if ((($textLength > 0) && ($textLength < $this->maxChars))) {
            try {
                \java\lang\Integer::parseInt_1($this->textFieldItem->getString_0());
            } catch (\Throwable $jxN74019) {
                $jcN74019 = \JR::caught($jxN74019);
                if (($jcN74019 is \java\lang\NumberFormatException)) {
                    $e = $jcN74019;
                $result = \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE;
                } else {
                    throw $jxN74019;
                }
            }
        } else {
            if (($textLength < 1)) {
                $result = \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE;
            } else if (($textLength > $this->maxChars)) {
                $result = \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE;
            }
        }
        return $result;
    }
    public function toList_0(): dynamic {
        $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $string = $this->textFieldItem->getString_0();
        $textLength = \JS::length_0($string);
        $label = $this->textFieldItem->getLabel_0();
        $name = \JS::substring_2($label, 0, \JR::i32(\JS::length_0($label) - 2));
        $smallIntegerSingletonFactory = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0();
        $stringMaker = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        if ((($textLength > 0) && ($textLength < $this->maxChars))) {
            try {
                $number = $smallIntegerSingletonFactory->createInstance_1(\java\lang\Integer::parseInt_1($this->textFieldItem->getString_0()));
                if ((\JN::intValue_0($number) > $this->min)) {
                    $stringMaker->delete_2(0, $stringMaker->length_0());
                    $list->add_1($stringMaker->append_1($name)->append_1(' is to small')->toString_0());
                } else if ((\JN::intValue_0($number) > $this->max)) {
                    $stringMaker->delete_2(0, $stringMaker->length_0());
                    $list->add_1($stringMaker->append_1($name)->append_1(' is to large')->toString_0());
                }
            } catch (\Throwable $jxN74934) {
                $jcN74934 = \JR::caught($jxN74934);
                if (($jcN74934 is \java\lang\NumberFormatException)) {
                    $e = $jcN74934;
                $stringMaker->delete_2(0, $stringMaker->length_0());
                $list->add_1($stringMaker->append_1($name)->append_1(' is not a number')->toString_0());
                } else {
                    throw $jxN74934;
                }
            }
        } else {
            if (($textLength < 1)) {
                $stringMaker->delete_2(0, $stringMaker->length_0());
                $list->add_1($stringMaker->append_1($name)->append_1(' is to short')->toString_0());
            } else if (($textLength > $this->maxChars)) {
                $stringMaker->delete_2(0, $stringMaker->length_0());
                $list->add_1($stringMaker->append_1($name)->append_1(' is to long')->toString_0());
            }
        }
        return $list;
    }
}

<<__DynamicallyCallable>>
function jclinit_NumberTextFieldItemValidator(): void {
    \org\allbinary\graphics\form\item\validation\NumberTextFieldItemValidator::jclinit();
}

