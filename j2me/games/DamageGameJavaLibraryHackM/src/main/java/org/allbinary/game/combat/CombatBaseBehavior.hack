// Generated Code Do Not Modify
namespace org\allbinary\game\combat;

class CombatBaseBehavior extends \java\lang\Object_ {
    public dynamic $damageableBaseBehavior = null;
    public dynamic $destroyableBaseBehavior = null;
    public bool $readyForExplosion = false;
    public static bool $jci_CombatBaseBehavior = false;
    public static dynamic $NULL_COMBAT_BEHAVIOR = null;

    public static function jclinit(): void {
        if (self::$jci_CombatBaseBehavior) {
            return;
        }
        self::$jci_CombatBaseBehavior = true;
        self::$NULL_COMBAT_BEHAVIOR = (new \org\allbinary\game\combat\CombatBaseBehavior())->jinit_CombatBaseBehavior_2(\org\allbinary\game\combat\damage\DamageableBaseBehavior::getInstance_0(), \org\allbinary\game\combat\destroy\DestroyableBaseBehavior::getInstance_0());
    }

    public function initFields_CombatBaseBehavior(): this {
        return $this;
    }
    public function jinit_CombatBaseBehavior_2(dynamic $damageableBaseBehavior, dynamic $destroyableBaseBehavior): this {
        $this->jinit_Object_0();
        $this->initFields_CombatBaseBehavior();
        $this->damageableBaseBehavior = $damageableBaseBehavior;
        $this->destroyableBaseBehavior = $destroyableBaseBehavior;
        return $this;
    }
    public function getDamageableBaseBehavior_0(): dynamic {
        return $this->damageableBaseBehavior;
    }
    public function getDestroyableBaseBehavior_0(): dynamic {
        return $this->destroyableBaseBehavior;
    }
    public function isReadyForExplosion_0(): bool {
        return $this->readyForExplosion;
    }
    public function setReadyForExplosion_1(bool $readyForExplosion): void {
        $this->readyForExplosion = $readyForExplosion;
    }
}

<<__DynamicallyCallable>>
function jclinit_CombatBaseBehavior(): void {
    \org\allbinary\game\combat\CombatBaseBehavior::jclinit();
}

