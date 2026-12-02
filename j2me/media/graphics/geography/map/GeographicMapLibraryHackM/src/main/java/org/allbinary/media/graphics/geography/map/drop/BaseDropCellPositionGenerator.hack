// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\drop;

class BaseDropCellPositionGenerator extends \java\lang\Object_ implements \org\allbinary\media\graphics\geography\map\drop\DropCellPositionGeneratorInterface {
    public static bool $jci_BaseDropCellPositionGenerator = false;

    public static function jclinit(): void {
        if (self::$jci_BaseDropCellPositionGenerator) {
            return;
        }
        self::$jci_BaseDropCellPositionGenerator = true;
    }

    public function initFields_BaseDropCellPositionGenerator(): this {
        return $this;
    }

    public function jinit_BaseDropCellPositionGenerator_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseDropCellPositionGenerator();
        return $this;
    }
    public function getName_0(): dynamic {
        return \JR::getClass($this)->getName_0();
    }
    public function update_2(dynamic $allBinaryGameLayerManager, dynamic $geographicMapInterface): void {
    }
    public function isDropAllowedAt_1(dynamic $geographicMapCellPosition): bool {
        return true;
    }
    public function processTick_1(dynamic $allBinaryLayerManager): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseDropCellPositionGenerator(): void {
    \org\allbinary\media\graphics\geography\map\drop\BaseDropCellPositionGenerator::jclinit();
}

