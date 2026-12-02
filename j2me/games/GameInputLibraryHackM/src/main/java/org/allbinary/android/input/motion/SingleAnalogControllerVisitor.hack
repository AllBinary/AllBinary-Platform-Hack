// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion;

class SingleAnalogControllerVisitor extends \org\allbinary\android\input\motion\AnalogControllerVisitor {
    public int $playerInputId = 0;
    public static bool $jci_SingleAnalogControllerVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_SingleAnalogControllerVisitor) {
            return;
        }
        self::$jci_SingleAnalogControllerVisitor = true;
    }

    public function initFields_SingleAnalogControllerVisitor(): this {
        return $this;
    }
    public function jinit_SingleAnalogControllerVisitor_1(int $playerInputId): this {
        $this->jinit_AnalogControllerVisitor_0();
        $this->initFields_SingleAnalogControllerVisitor();
        $this->playerInputId = $playerInputId;
        return $this;
    }
    public function process_2(dynamic $allbinaryLayerManager, dynamic $analogLocationInputProcessor): void {
        $analogLocationInput = \org\allbinary\game\input\analog\AnalogLocationInputFactory::getInstance_0()->getInstanceForPlayer_1($this->playerInputId);
        $analogLocationInputProcessor->process_2($allbinaryLayerManager, $analogLocationInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_SingleAnalogControllerVisitor(): void {
    \org\allbinary\android\input\motion\SingleAnalogControllerVisitor::jclinit();
}

