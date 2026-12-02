// Generated Code Do Not Modify
namespace org\allbinary\game\part\weapon;

class BasicWeaponPartCircularPool extends \java\lang\Object_ {
    public dynamic $basicWeaponPart = null;
    public static bool $jci_BasicWeaponPartCircularPool = false;
    public static dynamic $NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = null;

    public static function jclinit(): void {
        if (self::$jci_BasicWeaponPartCircularPool) {
            return;
        }
        self::$jci_BasicWeaponPartCircularPool = true;
        self::$NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = (new \org\allbinary\game\part\weapon\BasicWeaponPartCircularPool())->jinit_BasicWeaponPartCircularPool_0();
    }

    public function initFields_BasicWeaponPartCircularPool(): this {
        $this->basicWeaponPart = \org\allbinary\game\part\weapon\BasicWeaponPart::$NULL_BASIC_WEAPON_PART;
        return $this;
    }

    public function jinit_BasicWeaponPartCircularPool_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicWeaponPartCircularPool();
        return $this;
    }
    public function init_1(dynamic $basicWeaponPartFactoryInterface): void {
        $this->basicWeaponPart = $basicWeaponPartFactoryInterface->getInstance_0();
    }
    public function getInstance_4(dynamic $sourceLayerInterface, dynamic $weaponProperties, dynamic $scoreableInterface, dynamic $relativeRelationship): dynamic {
        $this->basicWeaponPart->init_4($sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship);
        return $this->basicWeaponPart;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicWeaponPartCircularPool(): void {
    \org\allbinary\game\part\weapon\BasicWeaponPartCircularPool::jclinit();
}

