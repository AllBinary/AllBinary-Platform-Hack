// Generated Code Do Not Modify
namespace org\allbinary\game\rts\technology;

class UnitTechnologySingletonFactory extends \java\lang\Object_ {
    public int $damage = 0;
    public int $health = 0;
    public int $reload = 0;
    public int $repair = 0;
    public int $speed = 0;
    public static bool $jci_UnitTechnologySingletonFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_UnitTechnologySingletonFactory) {
            return;
        }
        self::$jci_UnitTechnologySingletonFactory = true;
        self::$instance = (new \org\allbinary\game\rts\technology\UnitTechnologySingletonFactory())->jinit_UnitTechnologySingletonFactory_0();
    }

    public function initFields_UnitTechnologySingletonFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_UnitTechnologySingletonFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UnitTechnologySingletonFactory();
        return $this;
    }
    public function init_0(): void {
        $this->setDamage_1(0);
        $this->setHealth_1(0);
        $this->setReload_1(0);
        $this->setRepair_1(0);
        $this->setSpeed_1(0);
    }
    public function getDamage_0(): int {
        return $this->damage;
    }
    public function setDamage_1(int $damage): void {
        $this->damage = $damage;
    }
    public function getHealth_0(): int {
        return $this->health;
    }
    public function setHealth_1(int $health): void {
        $this->health = $health;
    }
    public function getReload_0(): int {
        return $this->reload;
    }
    public function setReload_1(int $reload): void {
        $this->reload = $reload;
    }
    public function getRepair_0(): int {
        return $this->repair;
    }
    public function setRepair_1(int $repair): void {
        $this->repair = $repair;
    }
    public function getSpeed_0(): int {
        return $this->speed;
    }
    public function setSpeed_1(int $speed): void {
        $this->speed = $speed;
    }
}

<<__DynamicallyCallable>>
function jclinit_UnitTechnologySingletonFactory(): void {
    \org\allbinary\game\rts\technology\UnitTechnologySingletonFactory::jclinit();
}

