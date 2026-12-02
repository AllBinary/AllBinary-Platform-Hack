// Generated Code Do Not Modify
namespace org\allbinary\game\combat\weapon;

class SimpleWeaponProperties extends \java\lang\Object_ {
    public int $damage = 0;
    public int $dissipation = 0;
    public int $range = 0;
    public static bool $jci_SimpleWeaponProperties = false;

    public static function jclinit(): void {
        if (self::$jci_SimpleWeaponProperties) {
            return;
        }
        self::$jci_SimpleWeaponProperties = true;
    }

    public function initFields_SimpleWeaponProperties(): this {
        return $this;
    }

    public function jinit_SimpleWeaponProperties_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SimpleWeaponProperties();
        return $this;
    }
    public function set_1(dynamic $simpleWeaponProperties): void {
        $this->setDamage_1($simpleWeaponProperties->getDamage_0());
        $this->setDissipation_1($simpleWeaponProperties->getDissipation_0());
        $this->setRange_1($simpleWeaponProperties->getRange_0());
    }
    public function setDamage_1(int $damage): void {
        $this->damage = $damage;
    }
    public function getDamage_0(): int {
        return $this->damage;
    }
    public function setDissipation_1(int $dissipation): void {
        $this->dissipation = $dissipation;
    }
    public function getDissipation_0(): int {
        return $this->dissipation;
    }
    public function getRange_0(): int {
        return $this->range;
    }
    public function setRange_1(int $range): void {
        $this->range = $range;
    }
}

<<__DynamicallyCallable>>
function jclinit_SimpleWeaponProperties(): void {
    \org\allbinary\game\combat\weapon\SimpleWeaponProperties::jclinit();
}

