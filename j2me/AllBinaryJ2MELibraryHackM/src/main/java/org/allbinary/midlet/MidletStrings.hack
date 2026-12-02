// Generated Code Do Not Modify
namespace org\allbinary\midlet;

class MidletStrings extends \java\lang\Object_ {
    public dynamic $COMMAND_ACTION = null;
    public static bool $jci_MidletStrings = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_MidletStrings) {
            return;
        }
        self::$jci_MidletStrings = true;
        self::$instance = (new \org\allbinary\midlet\MidletStrings())->jinit_MidletStrings_0();
    }

    public function initFields_MidletStrings(): this {
        $this->COMMAND_ACTION = 'commandAction';
        return $this;
    }

    public function jinit_MidletStrings_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MidletStrings();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_MidletStrings(): void {
    \org\allbinary\midlet\MidletStrings::jclinit();
}

