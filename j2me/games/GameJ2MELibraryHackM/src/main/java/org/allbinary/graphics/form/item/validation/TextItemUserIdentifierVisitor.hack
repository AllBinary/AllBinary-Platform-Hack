// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item\validation;

class TextItemUserIdentifierVisitor extends \org\allbinary\logic\util\visitor\Visitor {
    public dynamic $logUtil = null;
    public static bool $jci_TextItemUserIdentifierVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_TextItemUserIdentifierVisitor) {
            return;
        }
        self::$jci_TextItemUserIdentifierVisitor = true;
    }

    public function initFields_TextItemUserIdentifierVisitor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TextItemUserIdentifierVisitor_0(): this {
        $this->jinit_Visitor_0();
        $this->initFields_TextItemUserIdentifierVisitor();
        return $this;
    }
    public function visit_1(dynamic $anyType): dynamic {
        $value = $anyType;
        if ((\JS::length_0($value) < 2)) {
            $charValue = \JS::charAt_1($value, 0);
            $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
            if ($stringValidationUtil->isNumber_1($value)) {
                return \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE;
            } else if ($this->isLetter_1($charValue)) {
                return \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE;
            } else {
                try {
                    \org\allbinary\game\input\TextNotificationUtil::getInstance_0()->fireError_1('Only Letters & Numbers Allowed');
                } catch (\Throwable $jxN68720) {
                    $jcN68720 = \JR::caught($jxN68720);
                    if (($jcN68720 is \java\lang\Exception)) {
                        $e = $jcN68720;
                    $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                    $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->VISIT, $e);
                    } else {
                        throw $jxN68720;
                    }
                }
                return \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE;
            }
        } else {
            return \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE;
        }
    }
    public function isLetter_1(int $charValue): bool {
        $value = $charValue;
        return (((($value > 64) && ($value < 91))) || ((($value > 96) && ($value < 123))));
    }
}

<<__DynamicallyCallable>>
function jclinit_TextItemUserIdentifierVisitor(): void {
    \org\allbinary\graphics\form\item\validation\TextItemUserIdentifierVisitor::jclinit();
}

