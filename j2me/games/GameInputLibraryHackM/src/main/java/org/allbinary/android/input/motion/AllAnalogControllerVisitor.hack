// Generated Code Do Not Modify
namespace org\allbinary\android\input\motion;

class AllAnalogControllerVisitor extends \org\allbinary\android\input\motion\AnalogControllerVisitor {
    public static bool $jci_AllAnalogControllerVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_AllAnalogControllerVisitor) {
            return;
        }
        self::$jci_AllAnalogControllerVisitor = true;
    }

    public function initFields_AllAnalogControllerVisitor(): this {
        return $this;
    }

    public function jinit_AllAnalogControllerVisitor_0(): this {
        $this->jinit_AnalogControllerVisitor_0();
        $this->initFields_AllAnalogControllerVisitor();
        return $this;
    }
    public function process_2(dynamic $allbinaryLayerManager, dynamic $analogLocationInputProcessor): void {
        $analogLocationInputList = \org\allbinary\game\input\analog\AnalogLocationInputFactory::getInstance_0()->getList_0();
        $analogLocationInput = \JR::nul();
        $index = \JR::i32($analogLocationInputList->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $analogLocationInput = $analogLocationInputList->get_1($index);
            $analogLocationInputProcessor->process_2($allbinaryLayerManager, $analogLocationInput);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AllAnalogControllerVisitor(): void {
    \org\allbinary\android\input\motion\AllAnalogControllerVisitor::jclinit();
}

