// Generated Code Do Not Modify
namespace org\allbinary\game\behavior\topview\placement;

class AllAnimationsEverywhereTileMapPlacementVisitor extends \org\allbinary\game\behavior\topview\placement\TileMapPlacementVisitor {
    public static bool $jci_AllAnimationsEverywhereTileMapPlacementVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_AllAnimationsEverywhereTileMapPlacementVisitor) {
            return;
        }
        self::$jci_AllAnimationsEverywhereTileMapPlacementVisitor = true;
    }

    public function initFields_AllAnimationsEverywhereTileMapPlacementVisitor(): this {
        return $this;
    }

    public function jinit_AllAnimationsEverywhereTileMapPlacementVisitor_0(): this {
        $this->jinit_TileMapPlacementVisitor_0();
        $this->initFields_AllAnimationsEverywhereTileMapPlacementVisitor();
        return $this;
    }
    public function visit_2(dynamic $lastMap, dynamic $mapData): void {
        $size = \JR::alen($mapData);
        $size2 = \JR::i32(\JR::alen($mapData->a[0]) - 7);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $index2 = 0;
            for (; ($index2 < $size2); $index2 = \JR::i32($index2 + 7)) {
                $mapData->a[$index]->a[$index2] = 1;
                $mapData->a[$index]->a[\JR::i32($index2 + 1)] = 17;
                $mapData->a[$index]->a[\JR::i32($index2 + 2)] = 33;
                $mapData->a[$index]->a[\JR::i32($index2 + 3)] = 49;
                $mapData->a[$index]->a[\JR::i32($index2 + 4)] = 65;
                $mapData->a[$index]->a[\JR::i32($index2 + 5)] = 81;
                $mapData->a[$index]->a[\JR::i32($index2 + 6)] = 97;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AllAnimationsEverywhereTileMapPlacementVisitor(): void {
    \org\allbinary\game\behavior\topview\placement\AllAnimationsEverywhereTileMapPlacementVisitor::jclinit();
}

