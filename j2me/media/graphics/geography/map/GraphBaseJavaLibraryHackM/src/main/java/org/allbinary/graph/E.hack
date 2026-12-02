// Generated Code Do Not Modify
namespace org\allbinary\graph;

class E extends \java\lang\Object_ {
    public static bool $jci_E = false;
    public static dynamic $e = null;

    public static function jclinit(): void {
        if (self::$jci_E) {
            return;
        }
        self::$jci_E = true;
        self::$e = (new \org\allbinary\graph\E())->jinit_E_0();
    }

    public function initFields_E(): this {
        return $this;
    }

    public function jinit_E_0(): this {
        $this->jinit_Object_0();
        $this->initFields_E();
        return $this;
    }
    public function newInstance_0(): dynamic {
        return self::$e;
    }
}

<<__DynamicallyCallable>>
function jclinit_E(): void {
    \org\allbinary\graph\E::jclinit();
}

