// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item\validation;

class TextItemNumberVisitor extends \org\allbinary\logic\util\visitor\Visitor {
    public dynamic $logUtil = null;
    public static bool $jci_TextItemNumberVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_TextItemNumberVisitor) {
            return;
        }
        self::$jci_TextItemNumberVisitor = true;
    }

    public function initFields_TextItemNumberVisitor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_TextItemNumberVisitor_0(): this {
        $this->jinit_Visitor_0();
        $this->initFields_TextItemNumberVisitor();
        return $this;
    }
    public function visit_1(dynamic $anyType): dynamic {
        $value = $anyType;
        if ((\JS::length_0($value) < 2)) {
            $stringValidationUtil = \org\allbinary\logic\string\StringValidationUtil::getInstance_0();
            if ($stringValidationUtil->isNumber_1($value)) {
                return \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE;
            } else {
                try {
                    \org\allbinary\game\input\TextNotificationUtil::getInstance_0()->fireError_1('Numbers Only');
                } catch (\Throwable $jxN68639) {
                    $jcN68639 = \JR::caught($jxN68639);
                    if (($jcN68639 is \java\lang\Exception)) {
                        $e = $jcN68639;
                    $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
                    $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->VISIT, $e);
                    } else {
                        throw $jxN68639;
                    }
                }
                return \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE;
            }
        } else {
            return \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->FALSE;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TextItemNumberVisitor(): void {
    \org\allbinary\graphics\form\item\validation\TextItemNumberVisitor::jclinit();
}

