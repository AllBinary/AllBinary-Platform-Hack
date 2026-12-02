// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\log;

class LogData extends \java\lang\Object_ {
    public int $MAX = 0;
    public dynamic $extension = null;
    public dynamic $backupFileExt = null;
    public dynamic $ALLBINARY = null;
    public dynamic $NAME = null;
    public dynamic $DESCRIPTION = null;
    public static bool $jci_LogData = false;

    public static function jclinit(): void {
        if (self::$jci_LogData) {
            return;
        }
        self::$jci_LogData = true;
    }

    public function initFields_LogData(): this {
        $this->MAX = 5000000;
        $this->extension = 'log';
        $this->backupFileExt = (((\JR::s(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->EXTENSION_SEP) . 'bak') . \JR::s(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->EXTENSION_SEP)) . 'txt');
        $this->ALLBINARY = 'allbinary';
        $this->NAME = 'LOG_NAME';
        $this->DESCRIPTION = 'LOG_DESCRIPTION';
        return $this;
    }

    public function jinit_LogData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LogData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_LogData(): void {
    \org\allbinary\logic\communication\log\LogData::jclinit();
}

