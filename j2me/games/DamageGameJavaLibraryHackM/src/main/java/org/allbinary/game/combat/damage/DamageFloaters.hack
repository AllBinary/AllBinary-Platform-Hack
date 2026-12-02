// Generated Code Do Not Modify
namespace org\allbinary\game\combat\damage;

class DamageFloaters extends \org\allbinary\graphics\paint\Paintable {
    public static bool $jci_DamageFloaters = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_DamageFloaters) {
            return;
        }
        self::$jci_DamageFloaters = true;
        self::$SINGLETON = (new \org\allbinary\game\combat\damage\DamageFloaters())->jinit_DamageFloaters_0();
    }

    public function initFields_DamageFloaters(): this {
        return $this;
    }

    public function jinit_DamageFloaters_0(): this {
        $this->jinit_Paintable_0();
        $this->initFields_DamageFloaters();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function add_1(int $damage): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_DamageFloaters(): void {
    \org\allbinary\game\combat\damage\DamageFloaters::jclinit();
}

