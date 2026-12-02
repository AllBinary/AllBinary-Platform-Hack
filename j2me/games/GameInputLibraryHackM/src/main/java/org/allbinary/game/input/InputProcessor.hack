// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class InputProcessor extends \java\lang\Object_ {
    public dynamic $gameInputStrings = null;
    public static bool $jci_InputProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_InputProcessor) {
            return;
        }
        self::$jci_InputProcessor = true;
    }

    public function initFields_InputProcessor(): this {
        $this->gameInputStrings = \org\allbinary\game\input\GameInputStrings::getInstance_0();
        return $this;
    }

    public function jinit_InputProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputProcessor();
        return $this;
    }
    public function keyPressedByDevice_2(int $keyCode, int $deviceId): void {
    }
    public function keyReleasedByDevice_3(dynamic $canvas, int $keyCode, int $deviceId): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_InputProcessor(): void {
    \org\allbinary\game\input\InputProcessor::jclinit();
}

