// Generated Code Do Not Modify
namespace org\allbinary\util;

class ABHashMap extends \java\util\HashMap {
    public static bool $jci_ABHashMap = false;

    public static function jclinit(): void {
        if (self::$jci_ABHashMap) {
            return;
        }
        self::$jci_ABHashMap = true;
    }

    public function initFields_ABHashMap(): this {
        return $this;
    }

    public function jinit_ABHashMap_0(): this {
        $this->jinit_HashMap_0();
        $this->initFields_ABHashMap();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ABHashMap(): void {
    \org\allbinary\util\ABHashMap::jclinit();
}

