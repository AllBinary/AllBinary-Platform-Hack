// Generated Code Do Not Modify
namespace org\allbinary\logic\system\hardware\components\linux;

class Unknown extends \java\lang\Object_ implements \org\allbinary\logic\system\hardware\components\interfaces\HardwareComponentInterface {
    public dynamic $data = null;
    public static bool $jci_Unknown = false;

    public static function jclinit(): void {
        if (self::$jci_Unknown) {
            return;
        }
        self::$jci_Unknown = true;
    }

    public function initFields_Unknown(): this {
        return $this;
    }
    public function jinit_Unknown_1(dynamic $data): this {
        $this->jinit_Object_0();
        $this->initFields_Unknown();
        $this->data = $data;
        return $this;
    }
    public function compareTo_1(dynamic $componentInterface): bool {
        return true;
    }
    public function toString_0(): dynamic {
        return $this->data;
    }
}

<<__DynamicallyCallable>>
function jclinit_Unknown(): void {
    \org\allbinary\logic\system\hardware\components\linux\Unknown::jclinit();
}

