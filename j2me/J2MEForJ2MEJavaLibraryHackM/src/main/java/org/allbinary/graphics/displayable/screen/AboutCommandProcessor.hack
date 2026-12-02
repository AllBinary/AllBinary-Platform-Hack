// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable\screen;

class AboutCommandProcessor extends \java\lang\Object_ {
    public static bool $jci_AboutCommandProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AboutCommandProcessor) {
            return;
        }
        self::$jci_AboutCommandProcessor = true;
        self::$instance = (new \org\allbinary\graphics\displayable\screen\AboutCommandProcessor())->jinit_AboutCommandProcessor_0();
    }

    public function initFields_AboutCommandProcessor(): this {
        return $this;
    }

    public function jinit_AboutCommandProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AboutCommandProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function process_3(dynamic $midletCommandListener, dynamic $command, dynamic $canvas): void {
        $midletCommandListener->commandAction_2($command, $canvas);
    }
}

<<__DynamicallyCallable>>
function jclinit_AboutCommandProcessor(): void {
    \org\allbinary\graphics\displayable\screen\AboutCommandProcessor::jclinit();
}

