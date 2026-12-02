// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonsListBuilder extends \org\allbinary\input\motion\button\BaseTouchInput {
    public dynamic $baseTouchInputList = null;
    public static bool $jci_TouchButtonsListBuilder = false;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonsListBuilder) {
            return;
        }
        self::$jci_TouchButtonsListBuilder = true;
    }

    public function initFields_TouchButtonsListBuilder(): this {
        $this->baseTouchInputList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_TouchButtonsListBuilder_0(): this {
        $this->jinit_BaseTouchInput_0();
        $this->initFields_TouchButtonsListBuilder();
        return $this;
    }
    public function addList_1(dynamic $list): void {
        $size = $this->baseTouchInputList->size_0();
        $baseTouchInput = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $baseTouchInput = $this->baseTouchInputList->get_1($index);
            $list->addAllList_1($baseTouchInput->getList_0());
        }
    }
    public function add_1(dynamic $baseTouchInput): void {
        $this->baseTouchInputList->add_1($baseTouchInput);
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonsListBuilder(): void {
    \org\allbinary\input\motion\button\TouchButtonsListBuilder::jclinit();
}

