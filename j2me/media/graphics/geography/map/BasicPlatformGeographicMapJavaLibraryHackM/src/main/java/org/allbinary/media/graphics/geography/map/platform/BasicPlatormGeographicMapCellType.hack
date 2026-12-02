// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\platform;

class BasicPlatormGeographicMapCellType extends \java\lang\Object_ {
    public dynamic $types = null;
    public static bool $jci_BasicPlatormGeographicMapCellType = false;

    public static function jclinit(): void {
        if (self::$jci_BasicPlatormGeographicMapCellType) {
            return;
        }
        self::$jci_BasicPlatormGeographicMapCellType = true;
    }

    public function initFields_BasicPlatormGeographicMapCellType(): this {
        return $this;
    }
    public static function createType_1(int $type): dynamic {
        $types = (new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1(1);
        \JA::add_1($types, \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1($type));
        $basicPlatormGeographicMapCellType = (new \org\allbinary\media\graphics\geography\map\platform\BasicPlatormGeographicMapCellType())->jinit_BasicPlatormGeographicMapCellType_1($types);
        return $basicPlatormGeographicMapCellType;
    }
    public function jinit_BasicPlatormGeographicMapCellType_1(dynamic $types): this {
        $this->jinit_Object_0();
        $this->initFields_BasicPlatormGeographicMapCellType();
        $size = \JA::size_0($types);
        $typeArray = \JR::newArray($size, 0);
        $typeAsInteger = \JR::nul();
        $type = 0;
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $typeAsInteger = (\JA::get_1($types, $index));
            $type = \JN::intValue_0($typeAsInteger);
            (new \org\allbinary\media\graphics\geography\map\GeographicMapCellType())->jinit_GeographicMapCellType_2($type, 0);
            $typeArray->a[$index] = $type;
        }
        $this->types = $typeArray;
        return $this;
    }
    public function isType_1(dynamic $type): bool {
        return $this->hasType_1($type->getType_0());
    }
    public function hasType_1(int $type): bool {
        $size = \JR::alen($this->types);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            if (($this->types->a[$index] == $type)) {
                return true;
            }
        }
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicPlatormGeographicMapCellType(): void {
    \org\allbinary\media\graphics\geography\map\platform\BasicPlatormGeographicMapCellType::jclinit();
}

