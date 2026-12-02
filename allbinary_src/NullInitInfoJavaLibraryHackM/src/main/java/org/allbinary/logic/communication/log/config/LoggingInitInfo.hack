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
        } catch (\Throwable $jxN66836) {
            $jcN66836 = \JR::caught($jxN66836);
            if (($jcN66836 is \java\lang\Exception)) {
                $e = $jcN66836;
            throw \JR::t($e);
            } else {
                throw $jxN66836;
            }
        }
    }
    public static function read_0(): void {
        try {
        } catch (\Throwable $jxN66972) {
            $jcN66972 = \JR::caught($jxN66972);
            if (($jcN66972 is \java\lang\Exception)) {
                $e = $jcN66972;
            throw \JR::t($e);
            } else {
                throw $jxN66972;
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
        } catch (\Throwable $jxN67334) {
            $jcN67334 = \JR::caught($jxN67334);
            if (($jcN67334 is \java\lang\Exception)) {
                $e = $jcN67334;
            return false;
            } else {
                throw $jxN67334;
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
        } catch (\Throwable $jxN68104) {
            $jcN68104 = \JR::caught($jxN68104);
            if (($jcN68104 is \java\lang\Exception)) {
                $e = $jcN68104;
            return 'Error';
            } else {
                throw $jxN68104;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LoggingInitInfo(): void {
    \org\allbinary\logic\communication\log\config\LoggingInitInfo::jclinit();
}

