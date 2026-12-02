// Generated Code Do Not Modify
namespace org\allbinary\game\behavior\topview;

class TopViewCharacterBehavior extends \java\lang\Object_ {
    public static bool $jci_TopViewCharacterBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_TopViewCharacterBehavior) {
            return;
        }
        self::$jci_TopViewCharacterBehavior = true;
    }

    public function initFields_TopViewCharacterBehavior(): this {
        return $this;
    }

    public function jinit_TopViewCharacterBehavior_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TopViewCharacterBehavior();
        return $this;
    }
    public function terrainEvent_6(dynamic $layer, dynamic $direction, int $x, int $y, dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellPosition): void {
    }
    public function terrainMove_4(dynamic $layer, dynamic $geographicMapInterfaceArray, int $x, int $y): void {
    }
    public function hasSolidBlock_2(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray): bool {
        $size = \JR::alen($geographicMapInterfaceArray);
        $basicTopViewGeographicMapCellTypeFactory = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $basicTopViewGeographicMapCellTypeFactory = $geographicMapInterfaceArray->a[$index]->getGeographicMapCellTypeFactory_0();
            if ($basicTopViewGeographicMapCellTypeFactory->BLOCK_CELL_TYPE->isType_1($geographicMapCellTypeArray->a[$index])) {
                return true;
            }
        }
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_TopViewCharacterBehavior(): void {
    \org\allbinary\game\behavior\topview\TopViewCharacterBehavior::jclinit();
}

