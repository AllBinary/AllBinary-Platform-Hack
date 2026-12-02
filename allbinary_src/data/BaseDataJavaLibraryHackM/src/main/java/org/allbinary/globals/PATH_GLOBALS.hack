// Generated Code Do Not Modify
namespace org\allbinary\globals;

class PATH_GLOBALS extends \java\lang\Object_ {
    public dynamic $DATA_PATH = null;
    public dynamic $INIT_PATH = null;
    public dynamic $VIEWS_PATH = null;
    public dynamic $LOG_PATH = null;
    public dynamic $BACKUP_PATH = null;
    public static bool $jci_PATH_GLOBALS = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PATH_GLOBALS) {
            return;
        }
        self::$jci_PATH_GLOBALS = true;
        self::$instance = (new \org\allbinary\globals\PATH_GLOBALS())->jinit_PATH_GLOBALS_0();
    }

    public function initFields_PATH_GLOBALS(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_PATH_GLOBALS_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PATH_GLOBALS();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $abPathData = \org\allbinary\logic\io\path\AbPathData::getInstance_0();
        $stringBuffer->append_1('data');
        $stringBuffer->append_1($abPathData->SEPARATOR);
        $this->DATA_PATH = $stringBuffer->toString_0();
        $stringBuffer->delete_2(0, $stringBuffer->length_0());
        $stringBuffer->append_1($this->DATA_PATH);
        $stringBuffer->append_1(\org\allbinary\string\CommonStrings::getInstance_0()->INIT);
        $stringBuffer->append_1($abPathData->SEPARATOR);
        $this->INIT_PATH = $stringBuffer->toString_0();
        $stringBuffer->delete_2(0, $stringBuffer->length_0());
        $stringBuffer->append_1($this->DATA_PATH);
        $stringBuffer->append_1('log');
        $stringBuffer->append_1($abPathData->SEPARATOR);
        $this->LOG_PATH = $stringBuffer->toString_0();
        $stringBuffer->delete_2(0, $stringBuffer->length_0());
        $stringBuffer->append_1($this->DATA_PATH);
        $stringBuffer->append_1('backup');
        $stringBuffer->append_1($abPathData->SEPARATOR);
        $this->BACKUP_PATH = $stringBuffer->toString_0();
        $stringBuffer->delete_2(0, $stringBuffer->length_0());
        $stringBuffer->append_1($this->INIT_PATH);
        $stringBuffer->append_1('views');
        $stringBuffer->append_1($abPathData->SEPARATOR);
        $this->VIEWS_PATH = $stringBuffer->toString_0();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_PATH_GLOBALS(): void {
    \org\allbinary\globals\PATH_GLOBALS::jclinit();
}

