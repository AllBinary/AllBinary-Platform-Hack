// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class ThrustAIVisitor extends \org\allbinary\logic\util\visitor\Visitor {
    public dynamic $logUtil = null;
    public dynamic $TRUE = null;
    public static bool $jci_ThrustAIVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_ThrustAIVisitor) {
            return;
        }
        self::$jci_ThrustAIVisitor = true;
    }

    public function initFields_ThrustAIVisitor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->TRUE = \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0()->TRUE;
        return $this;
    }
    public function jinit_ThrustAIVisitor_0(): this {
        $this->jinit_Visitor_0();
        $this->initFields_ThrustAIVisitor();
        return $this;
    }
    public function visit_1(dynamic $anyType): dynamic {
        try {
            $basicAI = $anyType;
            $basicAI->processKeyAI_1(\javax\microedition\lcdui\Canvas::$UP);
        } catch (\Throwable $jxN75424) {
            $jcN75424 = \JR::caught($jxN75424);
            if (($jcN75424 is \java\lang\Exception)) {
                $e = $jcN75424;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->VISIT, $e);
            } else {
                throw $jxN75424;
            }
        }
        return $this->TRUE;
    }
}

<<__DynamicallyCallable>>
function jclinit_ThrustAIVisitor(): void {
    \org\allbinary\game\ag\ai\ThrustAIVisitor::jclinit();
}

