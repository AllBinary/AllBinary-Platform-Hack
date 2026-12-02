// Generated Code Do Not Modify
namespace org\allbinary\util;

class ABVector extends \java\util\Vector {
    public static bool $jci_ABVector = false;

    public static function jclinit(): void {
        if (self::$jci_ABVector) {
            return;
        }
        self::$jci_ABVector = true;
    }

    public function initFields_ABVector(): this {
        return $this;
    }

    public function jinit_ABVector_0(): this {
        $this->jinit_Vector_0();
        $this->initFields_ABVector();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ABVector(): void {
    \org\allbinary\util\ABVector::jclinit();
}

