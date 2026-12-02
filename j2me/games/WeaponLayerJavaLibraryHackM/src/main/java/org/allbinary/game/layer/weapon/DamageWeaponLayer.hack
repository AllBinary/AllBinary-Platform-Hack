// Generated Code Do Not Modify
namespace org\allbinary\game\layer\weapon;

class DamageWeaponLayer extends \org\allbinary\game\layer\weapon\WeaponLayer {
    public static bool $jci_DamageWeaponLayer = false;

    public static function jclinit(): void {
        if (self::$jci_DamageWeaponLayer) {
            return;
        }
        self::$jci_DamageWeaponLayer = true;
    }

    public function initFields_DamageWeaponLayer(): this {
        return $this;
    }
    public function jinit_DamageWeaponLayer_11(dynamic $name, dynamic $remoteInfo, dynamic $movement, dynamic $animationInterface, dynamic $destroyedAnimationInterface, dynamic $rectangle, dynamic $viewPosition, dynamic $username, int $actorSessionId, int $id, int $multiPlayerType): this {
        $this->jinit_WeaponLayer_8($name, $remoteInfo, $multiPlayerType, $movement, $animationInterface, $destroyedAnimationInterface, $rectangle, $viewPosition);
        $this->initFields_DamageWeaponLayer();
        $this->setCollidableInferface_1((new \org\allbinary\game\layer\weapon\CollidableDamageWeaponBehavior())->jinit_CollidableDamageWeaponBehavior_1(true));
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_DamageWeaponLayer(): void {
    \org\allbinary\game\layer\weapon\DamageWeaponLayer::jclinit();
}

