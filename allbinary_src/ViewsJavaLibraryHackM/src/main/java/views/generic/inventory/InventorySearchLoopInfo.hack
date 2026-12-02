// Generated Code Do Not Modify
namespace views\generic\inventory;

class InventorySearchLoopInfo extends \java\lang\Object_ {
    public int $lastPage = 0;
    public int $currentPage = 0;
    public int $numberOfResultsOnCurrentPage = 0;
    public int $numberOfResults = 0;
    public dynamic $CURRENT = null;
    public dynamic $NUM = null;
    public dynamic $LAST = null;
    public static bool $jci_InventorySearchLoopInfo = false;

    public static function jclinit(): void {
        if (self::$jci_InventorySearchLoopInfo) {
            return;
        }
        self::$jci_InventorySearchLoopInfo = true;
    }

    public function initFields_InventorySearchLoopInfo(): this {
        $this->lastPage = -1;
        $this->currentPage = -1;
        $this->numberOfResultsOnCurrentPage = 0;
        $this->numberOfResults = 0;
        $this->CURRENT = 'current: ';
        $this->NUM = ' num: ';
        $this->LAST = ' last: ';
        return $this;
    }

    public function jinit_InventorySearchLoopInfo_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InventorySearchLoopInfo();
        return $this;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->CURRENT);
        $stringBuffer->appendint_1($this->currentPage);
        $stringBuffer->append_1($this->NUM);
        $stringBuffer->appendint_1($this->numberOfResults);
        $stringBuffer->append_1($this->LAST);
        $stringBuffer->appendint_1($this->lastPage);
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_InventorySearchLoopInfo(): void {
    \views\generic\inventory\InventorySearchLoopInfo::jclinit();
}

