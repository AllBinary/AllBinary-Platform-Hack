// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class CustomMapGeneratorBase extends \java\lang\Object_ {
    public static bool $jci_CustomMapGeneratorBase = false;

    public static function jclinit(): void {
        if (self::$jci_CustomMapGeneratorBase) {
            return;
        }
        self::$jci_CustomMapGeneratorBase = true;
    }

    public function initFields_CustomMapGeneratorBase(): this {
        return $this;
    }

    public function jinit_CustomMapGeneratorBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CustomMapGeneratorBase();
        return $this;
    }
    public function copyMapIntoCustomMap_0(): void {
    }
    public function getCustomMapArray_0(): dynamic {
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY_ARRAY;
    }
    public function getCustomType_3(int $column, int $row, int $currentType): int {
        return -1;
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomMapGeneratorBase(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\CustomMapGeneratorBase::jclinit();
}

