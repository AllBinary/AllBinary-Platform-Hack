// Generated Code Do Not Modify
namespace org\allbinary\animation\text;

class TextChangeListener extends \java\lang\Object_ {
    public static bool $jci_TextChangeListener = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TextChangeListener) {
            return;
        }
        self::$jci_TextChangeListener = true;
        self::$instance = (new \org\allbinary\animation\text\TextChangeListener())->jinit_TextChangeListener_0();
    }

    public function initFields_TextChangeListener(): this {
        return $this;
    }

    public function jinit_TextChangeListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TextChangeListener();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function onMeasure_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_TextChangeListener(): void {
    \org\allbinary\animation\text\TextChangeListener::jclinit();
}

