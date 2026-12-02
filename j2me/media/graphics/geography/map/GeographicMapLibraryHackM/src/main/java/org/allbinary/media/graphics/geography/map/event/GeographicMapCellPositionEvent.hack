// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\event;

class GeographicMapCellPositionEvent extends \org\allbinary\logic\util\event\AllBinaryEventObject {
    public dynamic $geographicMapCellPosition = null;
    public static bool $jci_GeographicMapCellPositionEvent = false;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapCellPositionEvent) {
            return;
        }
        self::$jci_GeographicMapCellPositionEvent = true;
    }

    public function initFields_GeographicMapCellPositionEvent(): this {
        $this->geographicMapCellPosition = \org\allbinary\graphics\CellPositionFactory::getInstance_0()->NONE;
        return $this;
    }
    public function jinit_GeographicMapCellPositionEvent_2(dynamic $anyType, dynamic $geographicMapCellPosition): this {
        $this->jinit_AllBinaryEventObject_1($anyType);
        $this->initFields_GeographicMapCellPositionEvent();
        $this->geographicMapCellPosition = $geographicMapCellPosition;
        return $this;
    }
    public function init_1(dynamic $anyType): void {
        $this->setSource_1($anyType);
    }
    public function setGeographicMapCellPosition_1(dynamic $geographicMapCellPosition): void {
        $this->geographicMapCellPosition = $geographicMapCellPosition;
    }
    public function getGeographicMapCellPosition_0(): dynamic {
        return $this->geographicMapCellPosition;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('CellPositionEvent: ');
        $stringBuffer->append_1("\nGeographicMapCellPosition: ");
        $stringBuffer->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($this->getGeographicMapCellPosition_0()));
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapCellPositionEvent(): void {
    \org\allbinary\media\graphics\geography\map\event\GeographicMapCellPositionEvent::jclinit();
}

