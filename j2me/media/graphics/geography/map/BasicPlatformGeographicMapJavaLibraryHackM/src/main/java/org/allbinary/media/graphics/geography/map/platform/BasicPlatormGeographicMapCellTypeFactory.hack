// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\platform;

class BasicPlatormGeographicMapCellTypeFactory extends \org\allbinary\media\graphics\geography\map\GeographicMapCellTypeFactory {
    public dynamic $enumerationUtil = null;
    public dynamic $BLOCK_CELL_TYPE = null;
    public dynamic $JUMP_THRU_CELL_TYPE = null;
    public dynamic $LADDER_CELL_TYPE = null;
    public int $maxTileId = 0;
    public static bool $jci_BasicPlatormGeographicMapCellTypeFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasicPlatormGeographicMapCellTypeFactory) {
            return;
        }
        self::$jci_BasicPlatormGeographicMapCellTypeFactory = true;
    }

    public function initFields_BasicPlatormGeographicMapCellTypeFactory(): this {
        $this->enumerationUtil = \org\allbinary\util\EnumerationUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicPlatormGeographicMapCellTypeFactory_2(dynamic $tileTypeToTileIdsMap, int $maxTileId): this {
        $this->jinit_GeographicMapCellTypeFactory_0();
        $this->initFields_BasicPlatormGeographicMapCellTypeFactory();
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->logUtil->putF_3($commonStrings->START, $this, $commonStrings->INIT);
        $this->maxTileId = $maxTileId;
        (new \org\allbinary\media\graphics\geography\map\GeographicMapCellType())->jinit_GeographicMapCellType_2(0, 0);
        $BLOCK_CELL_TYPE = \org\allbinary\media\graphics\geography\map\platform\BasicPlatormGeographicMapCellType::createType_1(1);
        $JUMP_THRU_CELL_TYPE = $BLOCK_CELL_TYPE;
        $LADDER_CELL_TYPE = $BLOCK_CELL_TYPE;
        $PLATFORM = 'Platform';
        $JUMP_TRHU = 'JumpThru';
        $LADDER = 'Ladder';
        $enumeration = $tileTypeToTileIdsMap->keys_0();
        $idsWithTypeList = \JR::nul();
        $key = \JR::nul();
        $basicPlatormGeographicMapCellType = \JR::nul();
        while ($this->enumerationUtil->hasMoreElements_1($enumeration)) {
            $key = $this->enumerationUtil->nextElement_1($enumeration);
            $this->logUtil->putF_3($key, $this, $commonStrings->INIT);
            $idsWithTypeList = $tileTypeToTileIdsMap->get_1($key);
            $basicPlatormGeographicMapCellType = (new \org\allbinary\media\graphics\geography\map\platform\BasicPlatormGeographicMapCellType())->jinit_BasicPlatormGeographicMapCellType_1($idsWithTypeList);
            if (\JS::equals_1($key, $PLATFORM)) {
                $BLOCK_CELL_TYPE = $basicPlatormGeographicMapCellType;
            }
            if (\JS::equals_1($key, $JUMP_TRHU)) {
                $JUMP_THRU_CELL_TYPE = $basicPlatormGeographicMapCellType;
            }
            if (\JS::equals_1($key, $LADDER)) {
                $LADDER_CELL_TYPE = $basicPlatormGeographicMapCellType;
            }
        }
        $this->BLOCK_CELL_TYPE = $BLOCK_CELL_TYPE;
        $this->JUMP_THRU_CELL_TYPE = $JUMP_THRU_CELL_TYPE;
        $this->LADDER_CELL_TYPE = $LADDER_CELL_TYPE;
        (new \org\allbinary\media\graphics\geography\map\GeographicMapCellType())->jinit_GeographicMapCellType_2(\JR::i32($this->maxTileId - 1), 0);
        (new \org\allbinary\media\graphics\geography\map\GeographicMapCellType())->jinit_GeographicMapCellType_2(\JR::i32($this->maxTileId - 2), 0);
        return $this;
    }
    public function getStartType_0(): int {
        return \JR::i32($this->maxTileId - 1);
    }
    public function getEndType_0(): int {
        return \JR::i32($this->maxTileId - 2);
    }
    public function getEmptyType_0(): int {
        return 0;
    }
    public function isPath_1(dynamic $cellType): bool {
        if (($cellType->getType_0() == 0)) {
            return true;
        }
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicPlatormGeographicMapCellTypeFactory(): void {
    \org\allbinary\media\graphics\geography\map\platform\BasicPlatormGeographicMapCellTypeFactory::jclinit();
}

