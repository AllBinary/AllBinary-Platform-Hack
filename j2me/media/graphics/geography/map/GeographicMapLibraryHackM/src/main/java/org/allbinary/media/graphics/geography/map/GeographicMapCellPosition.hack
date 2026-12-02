// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class GeographicMapCellPosition extends \org\allbinary\graphics\CellPosition {
    public dynamic $point = null;
    public dynamic $midPoint = null;
    public static bool $jci_GeographicMapCellPosition = false;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapCellPosition) {
            return;
        }
        self::$jci_GeographicMapCellPosition = true;
    }

    public function initFields_GeographicMapCellPosition(): this {
        return $this;
    }
    public function jinit_GeographicMapCellPosition_6(int $column, int $row, int $columns, int $rows, int $width, int $height): this {
        $this->jinit_CellPosition_4($column, $row, $columns, $rows);
        $this->initFields_GeographicMapCellPosition();
        $x = \JR::i32($this->getColumn_0() * $width);
        $y = \JR::i32($this->getRow_0() * $height);
        $pointFactory = \org\allbinary\graphics\PointFactory::getInstance_0();
        $this->point = $pointFactory->createXY_2($x, $y);
        $this->midPoint = $pointFactory->createXY_2(\JR::i32($x + (\JR::shr($width, 1))), \JR::i32($y + (\JR::shr($height, 1))));
        return $this;
    }
    public function getPoint_0(): dynamic {
        return $this->point;
    }
    public function getMidPoint_0(): dynamic {
        return $this->midPoint;
    }
    public function setMidPoint_1(dynamic $midPoint): void {
        $this->midPoint = $midPoint;
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapCellPosition(): void {
    \org\allbinary\media\graphics\geography\map\GeographicMapCellPosition::jclinit();
}

