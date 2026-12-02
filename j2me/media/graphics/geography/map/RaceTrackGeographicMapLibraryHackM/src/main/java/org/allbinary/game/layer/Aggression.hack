// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class Aggression extends \java\lang\Object_ {
    public dynamic $ram = null;
    public dynamic $projectile = null;
    public dynamic $drops = null;
    public static bool $jci_Aggression = false;

    public static function jclinit(): void {
        if (self::$jci_Aggression) {
            return;
        }
        self::$jci_Aggression = true;
    }

    public function initFields_Aggression(): this {
        $this->ram = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0);
        $this->projectile = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0);
        $this->drops = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0);
        return $this;
    }
    public function jinit_Aggression_3(dynamic $ram, dynamic $projectile, dynamic $drops): this {
        $this->jinit_Object_0();
        $this->initFields_Aggression();
        $this->setRam_1($ram);
        $this->setProjectile_1($projectile);
        $this->setDrops_1($drops);
        return $this;
    }
    public function getRam_0(): dynamic {
        return $this->ram;
    }
    public function setRam_1(dynamic $ram): void {
        $this->ram = $ram;
    }
    public function getProjectile_0(): dynamic {
        return $this->projectile;
    }
    public function setProjectile_1(dynamic $projectile): void {
        $this->projectile = $projectile;
    }
    public function getDrops_0(): dynamic {
        return $this->drops;
    }
    public function setDrops_1(dynamic $drops): void {
        $this->drops = $drops;
    }
}

<<__DynamicallyCallable>>
function jclinit_Aggression(): void {
    \org\allbinary\game\layer\Aggression::jclinit();
}

