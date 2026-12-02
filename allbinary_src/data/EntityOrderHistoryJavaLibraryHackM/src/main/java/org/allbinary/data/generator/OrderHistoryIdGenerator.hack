// Generated Code Do Not Modify
namespace org\allbinary\data\generator;

class OrderHistoryIdGenerator extends \org\allbinary\data\generator\UniqueIdGenerator {
    public dynamic $IDFILE = null;
    public static bool $jci_OrderHistoryIdGenerator = false;

    public static function jclinit(): void {
        if (self::$jci_OrderHistoryIdGenerator) {
            return;
        }
        self::$jci_OrderHistoryIdGenerator = true;
    }

    public function initFields_OrderHistoryIdGenerator(): this {
        $this->IDFILE = 'orderhistoryId';
        return $this;
    }
    public function jinit_OrderHistoryIdGenerator_0(): this {
        $this->jinit_UniqueIdGenerator_0();
        $this->initFields_OrderHistoryIdGenerator();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getMainPath_0());
        $stringBuffer->append_1(\org\allbinary\globals\PATH_GLOBALS::getInstance_0()->INIT_PATH);
        $stringBuffer->append_1($this->IDFILE);
        $stringBuffer->append_1(\org\allbinary\data\generator\UniqueIdGenerator::$EXT);
        parent::setFile_2($stringBuffer->toString_0(), $this->IDFILE);
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistoryIdGenerator(): void {
    \org\allbinary\data\generator\OrderHistoryIdGenerator::jclinit();
}

