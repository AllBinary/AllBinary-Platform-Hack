// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class RelativeRelationship extends \java\lang\Object_ {
    public dynamic $typesAllowedList = null;
    public int $x = 0;
    public int $y = 0;
    public int $z = 0;
    public static bool $jci_RelativeRelationship = false;
    public static dynamic $NULL_RELATIVE_RELATIONSHIP = null;

    public static function jclinit(): void {
        if (self::$jci_RelativeRelationship) {
            return;
        }
        self::$jci_RelativeRelationship = true;
        self::$NULL_RELATIVE_RELATIONSHIP = (new \org\allbinary\graphics\RelativeRelationship())->jinit_RelativeRelationship_2(\org\allbinary\graphics\PointFactory::getInstance_0()->ZERO_ZERO, \org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0());
    }

    public function initFields_RelativeRelationship(): this {
        return $this;
    }
    public function jinit_RelativeRelationship_2(dynamic $point, dynamic $typesAllowedList): this {
        $this->jinit_Object_0();
        $this->initFields_RelativeRelationship();
        $this->x = $point->getX_0();
        $this->y = $point->getY_0();
        $this->z = $point->getZ_0();
        $this->typesAllowedList = $typesAllowedList;
        return $this;
    }
    public function getX_0(): int {
        return $this->x;
    }
    public function getY_0(): int {
        return $this->y;
    }
    public function getZ_0(): int {
        return $this->z;
    }
    public function getTypesAllowedList_0(): dynamic {
        return $this->typesAllowedList;
    }
    public function setTypesAllowedList_1(dynamic $typesAllowedList): void {
        $this->typesAllowedList = $typesAllowedList;
    }
}

<<__DynamicallyCallable>>
function jclinit_RelativeRelationship(): void {
    \org\allbinary\graphics\RelativeRelationship::jclinit();
}

