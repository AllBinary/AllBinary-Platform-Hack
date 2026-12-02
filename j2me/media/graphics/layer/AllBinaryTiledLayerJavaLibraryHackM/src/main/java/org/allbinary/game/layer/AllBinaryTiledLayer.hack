// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class AllBinaryTiledLayer extends \org\allbinary\layer\Layer implements \org\allbinary\layer\NamedInterface, \org\allbinary\graphics\paint\PaintableInterface {
    public int $cellWidth = 0;
    public int $cellHeight = 0;
    public int $halfWidth = 0;
    public int $halfHeight = 0;
    public int $halfCellWidth = 0;
    public int $halfCellHeight = 0;
    public dynamic $dataId = null;
    public static bool $jci_AllBinaryTiledLayer = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryTiledLayer) {
            return;
        }
        self::$jci_AllBinaryTiledLayer = true;
    }

    public function initFields_AllBinaryTiledLayer(): this {
        return $this;
    }
    public function jinit_AllBinaryTiledLayer_5(dynamic $dataId, int $width, int $height, int $cellWidth, int $cellHeight): this {
        $this->jinit_Layer_2(0, 0);
        $this->initFields_AllBinaryTiledLayer();
        $this->dataId = $dataId;
        $this->setLayerWidth_1($width);
        $this->setLayerHeight_1($height);
        parent::setPosition_3(0, 0, 0);
        $this->cellWidth = $cellWidth;
        $this->cellHeight = $cellHeight;
        $this->halfWidth = (\JR::shr($this->getWidth_0(), 1));
        $this->halfHeight = (\JR::shr($this->getHeight_0(), 1));
        $this->halfCellWidth = (\JR::shr($cellWidth, 1));
        $this->halfCellHeight = (\JR::shr($cellHeight, 1));
        return $this;
    }
    public function setCells_1(dynamic $mapTwoDArray): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('Start: r: ');
        $stringBuffer->appendint_1(\JR::alen($mapTwoDArray));
        $stringBuffer->append_1(' c: ');
        $stringBuffer->appendint_1(\JR::alen($mapTwoDArray->a[0]));
        $stringBuffer->append_1(' rows: ');
        $stringBuffer->appendint_1($this->getRows_0());
        $stringBuffer->append_1(' columns: ');
        $stringBuffer->appendint_1($this->getColumns_0());
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'setCells');
        $rows = $this->getRows_0();
        $columns = $this->getColumns_0();
        $col = 0;
        for (; ($col < $columns); $col = \JR::i32($col + 1)) {
            $row = 0;
            for (; ($row < $rows); $row = \JR::i32($row + 1)) {
                $this->setCell_3($col, $row, $mapTwoDArray->a[$row]->a[$col]);
            }
        }
    }
    public function updateCells_3(dynamic $mapTwoDArray, int $fromTileId, int $toTileId): void {
        $rows = $this->getRows_0();
        $columns = $this->getColumns_0();
        $col = 0;
        for (; ($col < $columns); $col = \JR::i32($col + 1)) {
            $row = 0;
            for (; ($row < $rows); $row = \JR::i32($row + 1)) {
                if (($fromTileId == $mapTwoDArray->a[$row]->a[$col])) {
                    $mapTwoDArray->a[$row]->a[$col] = $toTileId;
                    $this->setCell_3($col, $row, $mapTwoDArray->a[$row]->a[$col]);
                }
            }
        }
    }
    public function getName_0(): dynamic {
        return \JR::getClass($this)->getName_0();
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
    public function getX2_0(): int {
        return \JR::arith('PLUS', $this->x, $this->getWidth_0());
    }
    public function getY2_0(): int {
        return \JR::arith('PLUS', $this->y, $this->getHeight_0());
    }
    public function getZ2_0(): int {
        return \JR::d2i((\JR::arith('PLUS', $this->z, $this->getDepth_0())));
    }
    public function getCellWidth_0(): int {
        return $this->cellWidth;
    }
    public function getCellHeight_0(): int {
        return $this->cellHeight;
    }
    public function getCell_2(int $col, int $row): int {
        return -1;
    }
    public function getColumns_0(): int {
        return -1;
    }
    public function getRows_0(): int {
        return -1;
    }
    public function setCell_3(int $col, int $row, int $tileIndex): void {
    }
    public function getHalfWidth_0(): int {
        return $this->halfWidth;
    }
    public function getHalfHeight_0(): int {
        return $this->halfHeight;
    }
    public function getDataId_0(): dynamic {
        return $this->dataId;
    }
    public function getHalfCellWidth_0(): int {
        return $this->halfCellWidth;
    }
    public function getHalfCellHeight_0(): int {
        return $this->halfCellHeight;
    }
    public function isOnTileLayer_2(int $column, int $row): bool {
        if ((((($this->getColumns_0() > $column) && ($this->getRows_0() > $row)) && ($row >= 0)) && ($column >= 0))) {
            return true;
        } else {
            return false;
        }
    }
    public function getAnimatedTile_1(int $animationTileIndex): int {
        return $animationTileIndex;
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryTiledLayer(): void {
    \org\allbinary\game\layer\AllBinaryTiledLayer::jclinit();
}

