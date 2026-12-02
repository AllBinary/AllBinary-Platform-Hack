// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion;

class AnalogLocationInputProcessor extends \java\lang\Object_ {
    public static bool $jci_AnalogLocationInputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_AnalogLocationInputProcessor) {
            return;
        }
        self::$jci_AnalogLocationInputProcessor = true;
    }

    public function initFields_AnalogLocationInputProcessor(): this {
        return $this;
    }

    public function jinit_AnalogLocationInputProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AnalogLocationInputProcessor();
        return $this;
    }
    public function process_2(dynamic $allbinaryLayerManager, dynamic $analogLocationInput): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_AnalogLocationInputProcessor(): void {
    \org\allbinary\android\input\motion\AnalogLocationInputProcessor::jclinit();
}

