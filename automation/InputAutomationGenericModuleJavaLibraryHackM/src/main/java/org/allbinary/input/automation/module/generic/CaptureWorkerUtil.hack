// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic;

class CaptureWorkerUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_CaptureWorkerUtil = false;

    public static function jclinit(): void {
        if (self::$jci_CaptureWorkerUtil) {
            return;
        }
        self::$jci_CaptureWorkerUtil = true;
    }

    public function initFields_CaptureWorkerUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CaptureWorkerUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CaptureWorkerUtil();
        return $this;
    }
    public static function processProfileActionConditions_2(dynamic $vector, dynamic $frame): void {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $logUtil->putF_3($commonStrings->START, 'CaptureWorkerUtil', 'processProfileActionConditions');
        $size = $vector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $profileActionConditionInterface = $vector->get_1($index);
            if ($profileActionConditionInterface->shouldProcess_1($frame)) {
                $profileActionConditionInterface->process_1($frame);
            } else {
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CaptureWorkerUtil(): void {
    \org\allbinary\input\automation\module\generic\CaptureWorkerUtil::jclinit();
}

