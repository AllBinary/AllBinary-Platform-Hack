// Generated Code Do Not Modify
namespace org\allbinary\game\layer\weapon;

class WeaponLayerCircularPool extends \org\allbinary\layer\AllBinaryLayerCircularPool {
    public static bool $jci_WeaponLayerCircularPool = false;

    public static function jclinit(): void {
        if (self::$jci_WeaponLayerCircularPool) {
            return;
        }
        self::$jci_WeaponLayerCircularPool = true;
    }

    public function initFields_WeaponLayerCircularPool(): this {
        return $this;
    }
    public function jinit_WeaponLayerCircularPool_0(): this {
        $this->jinit_AllBinaryLayerCircularPool_0();
        $this->initFields_WeaponLayerCircularPool();
        return $this;
    }
    public function getInstanceWeaponLayer_8(dynamic $sourceLayerInterface, int $x, int $y, int $z, int $angle, int $otherAngle, dynamic $weaponProperties, dynamic $scoreable): dynamic {
        $weaponLayer = parent::getNextInstance_0();
        $weaponLayer->initXYZ_3($x, $y, $z);
        $weaponLayer->init_5($sourceLayerInterface, $angle, $otherAngle, $weaponProperties, $scoreable);
        return $weaponLayer;
    }
}

<<__DynamicallyCallable>>
function jclinit_WeaponLayerCircularPool(): void {
    \org\allbinary\game\layer\weapon\WeaponLayerCircularPool::jclinit();
}

