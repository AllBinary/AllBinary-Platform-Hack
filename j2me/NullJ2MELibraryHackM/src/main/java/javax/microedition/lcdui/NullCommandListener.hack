// Generated Code Do Not Modify
namespace javax\microedition\lcdui;

class NullCommandListener extends \java\lang\Object_ implements \javax\microedition\lcdui\CommandListener {
    public static bool $jci_NullCommandListener = false;
    public static dynamic $NULL_COMMAND_LISTENER = null;

    public static function jclinit(): void {
        if (self::$jci_NullCommandListener) {
            return;
        }
        self::$jci_NullCommandListener = true;
        self::$NULL_COMMAND_LISTENER = (new \javax\microedition\lcdui\NullCommandListener())->jinit_NullCommandListener_0();
    }

    public function initFields_NullCommandListener(): this {
        return $this;
    }

    public function jinit_NullCommandListener_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullCommandListener();
        return $this;
    }
    public function commandAction_2(dynamic $c, dynamic $d): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullCommandListener(): void {
    \javax\microedition\lcdui\NullCommandListener::jclinit();
}

