// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log\config;

class LoggingInitInfo extends \java\lang\Object_ {
    public static bool $jci_LoggingInitInfo = false;
    public static dynamic $logConfigInfoList = null;
    public static bool $hasRead = false;

    public static function jclinit(): void {
        if (self::$jci_LoggingInitInfo) {
            return;
        }
        self::$jci_LoggingInitInfo = true;
    }

    public function initFields_LoggingInitInfo(): this {
        return $this;
    }
    public function jinit_LoggingInitInfo_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LoggingInitInfo();
        return $this;
    }
    public static function write_0(): void {
        try {
            self::$hasRead = false;
        } catch (\Throwable $jxN66951) {
            $jcN66951 = \JR::caught($jxN66951);
            if (($jcN66951 is \java\lang\Exception)) {
                $e = $jcN66951;
            throw \JR::t($e);
            } else {
                throw $jxN66951;
            }
        }
    }
    public static function read_0(): void {
        try {
        } catch (\Throwable $jxN67087) {
            $jcN67087 = \JR::caught($jxN67087);
            if (($jcN67087 is \java\lang\Exception)) {
                $e = $jcN67087;
            throw \JR::t($e);
            } else {
                throw $jxN67087;
            }
        }
    }
    public static function setHasRead_1(bool $value): void {
        self::$hasRead = $value;
    }
    public static function updateIfNeeded_0(): void {
        if ((!self::$hasRead)) {
            \org\allbinary\logic\communication\log\config\LoggingInitInfo::read_0();
            self::$hasRead = true;
            if ((self::$logConfigInfoList === null)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Read Failed'));
            }
        }
    }
    public function isValid_0(): bool {
        try {
            return true;
        } catch (\Throwable $jxN67449) {
            $jcN67449 = \JR::caught($jxN67449);
            if (($jcN67449 is \java\lang\Exception)) {
                $e = $jcN67449;
            return false;
            } else {
                throw $jxN67449;
            }
        }
    }
    public static function set_1(dynamic $logConfigInfoList): void {
        self::$logConfigInfoList = $logConfigInfoList;
    }
    public static function get_0(): dynamic {
        \org\allbinary\logic\communication\log\config\LoggingInitInfo::updateIfNeeded_0();
        return self::$logConfigInfoList;
    }
    public static function getTypeList_0(): dynamic {
        \org\allbinary\logic\communication\log\config\LoggingInitInfo::updateIfNeeded_0();
        $allLogTypeVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $size = self::$logConfigInfoList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $logConfigInfo = self::$logConfigInfoList->objectArray->a[$index];
            $logTypeVector = $logConfigInfo->getTypeVector_0();
            if ($logConfigInfo->isEnabled_0()) {
                $allLogTypeVector->addAllList_1($logTypeVector);
            }
        }
        return $allLogTypeVector;
    }
    public function getNumberOfLogConfigs_0(): int {
        return self::$logConfigInfoList->size_0();
    }
    public function toString_0(): dynamic {
        try {
            return null;
        } catch (\Throwable $jxN68219) {
            $jcN68219 = \JR::caught($jxN68219);
            if (($jcN68219 is \java\lang\Exception)) {
                $e = $jcN68219;
            return 'Error';
            } else {
                throw $jxN68219;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LoggingInitInfo(): void {
    \org\allbinary\logic\communication\log\config\LoggingInitInfo::jclinit();
}

