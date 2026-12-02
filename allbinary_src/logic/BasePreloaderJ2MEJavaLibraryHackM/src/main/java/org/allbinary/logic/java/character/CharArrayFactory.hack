// Generated Code Do Not Modify
namespace org\allbinary\logic\java\character;

class CharArrayFactory extends \java\lang\Object_ {
    public dynamic $zeroCharArray = null;
    public static bool $jci_CharArrayFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CharArrayFactory) {
            return;
        }
        self::$jci_CharArrayFactory = true;
        self::$instance = (new \org\allbinary\logic\java\character\CharArrayFactory())->jinit_CharArrayFactory_0();
    }

    public function initFields_CharArrayFactory(): this {
        $this->zeroCharArray = \JR::newArray(0, 0);
        return $this;
    }

    public function jinit_CharArrayFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CharArrayFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getZeroCharArray_0(): dynamic {
        return $this->zeroCharArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_CharArrayFactory(): void {
    \org\allbinary\logic\java\character\CharArrayFactory::jclinit();
}

