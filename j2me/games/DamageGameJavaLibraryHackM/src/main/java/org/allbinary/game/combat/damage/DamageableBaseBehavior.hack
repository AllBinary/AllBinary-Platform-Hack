// Generated Code Do Not Modify
namespace org\allbinary\game\combat\damage;

class DamageableBaseBehavior extends \java\lang\Object_ implements \org\allbinary\game\combat\damage\DamageableInterface {
    public static bool $jci_DamageableBaseBehavior = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DamageableBaseBehavior) {
            return;
        }
        self::$jci_DamageableBaseBehavior = true;
        self::$instance = (new \org\allbinary\game\combat\damage\DamageableBaseBehavior())->jinit_DamageableBaseBehavior_0();
    }

    public function initFields_DamageableBaseBehavior(): this {
        return $this;
    }

    public function jinit_DamageableBaseBehavior_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DamageableBaseBehavior();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getName_0(): dynamic {
        return \JR::getClass($this)->getName_0();
    }
    public function damage_2(int $damage, int $damageType): void {
    }
    public function getDamage_1(int $damageType): int {
        return 6000;
    }
}

<<__DynamicallyCallable>>
function jclinit_DamageableBaseBehavior(): void {
    \org\allbinary\game\combat\damage\DamageableBaseBehavior::jclinit();
}

