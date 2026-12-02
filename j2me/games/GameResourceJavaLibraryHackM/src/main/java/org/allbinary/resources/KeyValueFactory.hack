// Generated Code Do Not Modify
namespace org\allbinary\resources;

class KeyValueFactory extends \java\lang\Object_ {
    public dynamic $MAP = null;
    public static bool $jci_KeyValueFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_KeyValueFactory) {
            return;
        }
        self::$jci_KeyValueFactory = true;
        self::$instance = (new \org\allbinary\resources\KeyValueFactory())->jinit_KeyValueFactory_0();
    }

    public function initFields_KeyValueFactory(): this {
        $this->MAP = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        return $this;
    }

    public function jinit_KeyValueFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_KeyValueFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function get_1(dynamic $key): dynamic {
        if ((!$this->MAP->containsKey_1($key))) {
            return $key;
        }
        return $this->MAP->get_1($key);
    }
}

<<__DynamicallyCallable>>
function jclinit_KeyValueFactory(): void {
    \org\allbinary\resources\KeyValueFactory::jclinit();
}

