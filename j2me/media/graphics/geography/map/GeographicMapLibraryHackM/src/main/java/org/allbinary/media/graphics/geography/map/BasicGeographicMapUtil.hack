// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class BasicGeographicMapUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_BasicGeographicMapUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicGeographicMapUtil) {
            return;
        }
        self::$jci_BasicGeographicMapUtil = true;
        self::$instance = (new \org\allbinary\media\graphics\geography\map\BasicGeographicMapUtil())->jinit_BasicGeographicMapUtil_0();
    }

    public function initFields_BasicGeographicMapUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_BasicGeographicMapUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicGeographicMapUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getBorderingRow_2(int $direction, dynamic $oldGeographicMapCellPosition): int {
        $LOCATION_CHANGE = 1;
        switch ($direction) {
                case 0:
                return $oldGeographicMapCellPosition->getRow_0();
                case 1:
                return $oldGeographicMapCellPosition->getRow_0();
                case 2:
                return \JR::i32($oldGeographicMapCellPosition->getRow_0() + $LOCATION_CHANGE);
                case 3:
                return \JR::i32($oldGeographicMapCellPosition->getRow_0() - $LOCATION_CHANGE);
            default:
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Only Four Directions'));
        }
    }
    public function getBorderingColumn_2(int $direction, dynamic $oldGeographicMapCellPosition): int {
        $LOCATION_CHANGE = 1;
        switch ($direction) {
                case 0:
                return \JR::i32($oldGeographicMapCellPosition->getColumn_0() - $LOCATION_CHANGE);
                case 1:
                return \JR::i32($oldGeographicMapCellPosition->getColumn_0() + $LOCATION_CHANGE);
                case 2:
                return $oldGeographicMapCellPosition->getColumn_0();
                case 3:
                return $oldGeographicMapCellPosition->getColumn_0();
            default:
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Only Four Directions'));
        }
    }
    public function isSameCellPosition_2(dynamic $fromGeographicMapCellPosition, dynamic $toGeographicMapCellPosition): bool {
        $fromColumn = $fromGeographicMapCellPosition->getColumn_0();
        $fromRow = $fromGeographicMapCellPosition->getRow_0();
        $goColumn = $toGeographicMapCellPosition->getColumn_0();
        $goRow = $toGeographicMapCellPosition->getRow_0();
        if ((($fromColumn == $goColumn) && ($fromRow == $goRow))) {
            return true;
        } else {
            return false;
        }
    }
    public function createAllBinaryTiledLayerArray_1(dynamic $geographicMapInterfaceArray): dynamic {
        $tiledLayerArray = \JR::newArray(\JR::alen($geographicMapInterfaceArray), null);
        return $this->getAllBinaryTiledLayerArray_3($geographicMapInterfaceArray, $tiledLayerArray, 0);
    }
    public function getAllBinaryTiledLayerArray_3(dynamic $geographicMapInterfaceArray, dynamic $tiledLayerArray, int $startIndex): dynamic {
        $geographicMapInterface = \JR::nul();
        $size = \JR::alen($geographicMapInterfaceArray);
        $count = 0;
        $index = \JR::i32($size + $startIndex);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= $startIndex); ) {
            $geographicMapInterface = $geographicMapInterfaceArray->a[$index];
            $tiledLayerArray->a[\JR::postIncI(inout $count, +1, 'INT')] = $geographicMapInterface->getAllBinaryTiledLayer_0();
        }
        return $tiledLayerArray;
    }
    public function move_3(dynamic $geographicMapInterfaceArray, int $dx, int $dy): void {
        $geographicMapInterface = \JR::nul();
        $size = \JR::alen($geographicMapInterfaceArray);
        $index = $size;
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $geographicMapInterface = $geographicMapInterfaceArray->a[$index];
            $geographicMapInterface->getAllBinaryTiledLayer_0()->moveDXY_2($dx, $dy);
        }
    }
    public function setPosition_3(dynamic $geographicMapInterfaceArray, int $x, int $y): void {
        $geographicMapInterface = \JR::nul();
        $size = \JR::alen($geographicMapInterfaceArray);
        $index = $size;
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $geographicMapInterface = $geographicMapInterfaceArray->a[$index];
            $geographicMapInterface->getAllBinaryTiledLayer_0()->setPosition_3($x, $y, $geographicMapInterface->getAllBinaryTiledLayer_0()->getZP_0());
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGeographicMapUtil(): void {
    \org\allbinary\media\graphics\geography\map\BasicGeographicMapUtil::jclinit();
}

