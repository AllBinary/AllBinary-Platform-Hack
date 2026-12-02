// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class LogBuffer extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $logEntryVector = null;
    public static bool $jci_LogBuffer = false;

    public static function jclinit(): void {
        if (self::$jci_LogBuffer) {
            return;
        }
        self::$jci_LogBuffer = true;
    }

    public function initFields_LogBuffer(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_LogBuffer_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogBuffer();
        $this->logEntryVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function add_1(dynamic $log): void {
        $this->logEntryVector->add_1($log);
    }
    public function logAll_0(): void {
        $size = $this->logEntryVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $log = $this->logEntryVector->get_1($index);
            $this->logUtil->putL_1($log);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LogBuffer(): void {
    \org\allbinary\logic\communication\log\LogBuffer::jclinit();
}

