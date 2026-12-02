// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\drop;

class AnyRandomDropCellPositionGenerator extends \org\allbinary\media\graphics\geography\map\drop\BaseDropCellPositionGenerator {
    public dynamic $list = null;
    public dynamic $geographicMapInterface = null;
    public static bool $jci_AnyRandomDropCellPositionGenerator = false;

    public static function jclinit(): void {
        if (self::$jci_AnyRandomDropCellPositionGenerator) {
            return;
        }
        self::$jci_AnyRandomDropCellPositionGenerator = true;
    }

    public function initFields_AnyRandomDropCellPositionGenerator(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->geographicMapInterface = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
        return $this;
    }

    public function jinit_AnyRandomDropCellPositionGenerator_0(): this {
        $this->jinit_BaseDropCellPositionGenerator_0();
        $this->initFields_AnyRandomDropCellPositionGenerator();
        return $this;
    }
    public function update_2(dynamic $allBinaryGameLayerManager, dynamic $geographicMapInterface): void {
        $this->geographicMapInterface = $geographicMapInterface;
        $basicGeographicMapCellPositionFactory = $geographicMapInterface->getGeographicMapCellPositionFactory_0();
        $randomFactory = \org\allbinary\game\rand\MyRandomFactory::getInstance_0();
        $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer_0();
        $total = \JR::i32($tiledLayer->getColumns_0() * $tiledLayer->getRows_0());
        $randomColumn = 0;
        $randomRow = 0;
        $geographicMapCellPosition = \JR::nul();
        $index = $total;
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $randomColumn = $randomFactory->getAbsoluteNextInt_1($tiledLayer->getColumns_0());
            $randomRow = $randomFactory->getAbsoluteNextInt_1($tiledLayer->getRows_0());
            $geographicMapCellPosition = $basicGeographicMapCellPositionFactory->getAt_2($randomColumn, $randomRow);
            if ($this->isDropAllowedAt_1($geographicMapCellPosition)) {
                $this->list->add_1($geographicMapCellPosition);
            }
        }
    }
    public function processTick_1(dynamic $allBinaryLayerManager): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_AnyRandomDropCellPositionGenerator(): void {
    \org\allbinary\media\graphics\geography\map\drop\AnyRandomDropCellPositionGenerator::jclinit();
}

