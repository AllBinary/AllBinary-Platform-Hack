// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class LastKeyAIVisitor extends \org\allbinary\logic\util\visitor\Visitor {
    public dynamic $logUtil = null;
    public dynamic $TRUE = null;
    public static bool $jci_LastKeyAIVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_LastKeyAIVisitor) {
            return;
        }
        self::$jci_LastKeyAIVisitor = true;
    }

    public function initFields_LastKeyAIVisitor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->TRUE = \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE;
        return $this;
    }
    public function jinit_LastKeyAIVisitor_0(): this {
        $this->jinit_Visitor_0();
        $this->initFields_LastKeyAIVisitor();
        return $this;
    }
    public function visit_1(dynamic $anyType): dynamic {
        try {
            $basicAI = $anyType;
            $key = $basicAI->getLastKey_0();
            if (($key != -1)) {
                $basicAI->processKeyAI_1($key);
            }
        } catch (\Throwable $jxN68928) {
            $jcN68928 = \JR::caught($jxN68928);
            if (($jcN68928 is \java\lang\Exception)) {
                $e = $jcN68928;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->VISIT, $e);
            } else {
                throw $jxN68928;
            }
        }
        return $this->TRUE;
    }
}

<<__DynamicallyCallable>>
function jclinit_LastKeyAIVisitor(): void {
    \org\allbinary\game\ag\ai\LastKeyAIVisitor::jclinit();
}

