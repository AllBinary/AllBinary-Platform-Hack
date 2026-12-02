// Generated Code Do Not Modify
namespace org\allbinary\game\part\weapon;

class BasicProjectileWeaponPart extends \org\allbinary\game\part\weapon\BasicWeaponPart {
    public dynamic $weaponLayerCircularStaticPool = null;
    public static bool $jci_BasicProjectileWeaponPart = false;

    public static function jclinit(): void {
        if (self::$jci_BasicProjectileWeaponPart) {
            return;
        }
        self::$jci_BasicProjectileWeaponPart = true;
    }

    public function initFields_BasicProjectileWeaponPart(): this {
        return $this;
    }
    public static function createBasicProjectileWeaponPart_2(dynamic $animationInterface, dynamic $weaponLayerCircularStaticPool): dynamic {
        return (new \org\allbinary\game\part\weapon\BasicProjectileWeaponPart())->jinit_BasicProjectileWeaponPart_6($animationInterface, \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER, $weaponLayerCircularStaticPool, \org\allbinary\game\combat\weapon\WeaponProperties::$NULL_WEAPON_PROPERTIES, \org\allbinary\game\score\NoScoreable::getInstance_0(), \org\allbinary\graphics\RelativeRelationship::$NULL_RELATIVE_RELATIONSHIP);
    }
    public function jinit_BasicProjectileWeaponPart_6(dynamic $animationInterface, dynamic $sourceLayerInterface, dynamic $weaponLayerCircularStaticPool, dynamic $weaponProperties, dynamic $scoreableInterface, dynamic $relativeRelationship): this {
        $this->jinit_BasicWeaponPart_5($animationInterface, $sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship);
        $this->initFields_BasicProjectileWeaponPart();
        $this->weaponLayerCircularStaticPool = $weaponLayerCircularStaticPool;
        return $this;
    }
    public function processScore_5(dynamic $allbinaryLayerManager, int $angle, int $otherAngle, dynamic $weaponProperties, dynamic $scoreableInterface): void {
        $weaponLayer = $this->weaponLayerCircularStaticPool->getInstanceWeaponLayer_8($this->getOwnerLayerInterface_0(), $this->relativeRelationship->getX_0(), $this->relativeRelationship->getY_0(), $this->relativeRelationship->getZ_0(), $angle, $otherAngle, $weaponProperties, $scoreableInterface);
        $allbinaryLayerManager->append_1($weaponLayer);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicProjectileWeaponPart(): void {
    \org\allbinary\game\part\weapon\BasicProjectileWeaponPart::jclinit();
}

