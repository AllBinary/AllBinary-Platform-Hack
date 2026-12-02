// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class ForcedLogUtil extends \java\lang\Object_ {
    public static bool $jci_ForcedLogUtil = false;

    public static function jclinit(): void {
        if (self::$jci_ForcedLogUtil) {
            return;
        }
        self::$jci_ForcedLogUtil = true;
    }

    public function initFields_ForcedLogUtil(): this {
        return $this;
    }

    public function jinit_ForcedLogUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ForcedLogUtil();
        return $this;
    }
    public static function log_2(dynamic $message, dynamic $anyType): void {
        try {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($message));
        } catch (\Throwable $jxN66470) {
            $jcN66470 = \JR::caught($jxN66470);
            if (($jcN66470 is \java\lang\Exception)) {
                $e = $jcN66470;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4(\org\allbinary\string\CommonStrings::getInstance_0()->EXCEPTION, $anyType, 'log', $e);
            } else {
                throw $jxN66470;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ForcedLogUtil(): void {
    \org\allbinary\logic\communication\log\ForcedLogUtil::jclinit();
}

