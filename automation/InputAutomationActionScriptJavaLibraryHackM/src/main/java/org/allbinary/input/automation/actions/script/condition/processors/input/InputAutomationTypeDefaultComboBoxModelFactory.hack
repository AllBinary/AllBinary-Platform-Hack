// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition\processors\input;

class InputAutomationTypeDefaultComboBoxModelFactory extends \java\lang\Object_ {
    public static bool $jci_InputAutomationTypeDefaultComboBoxModelFactory = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationTypeDefaultComboBoxModelFactory) {
            return;
        }
        self::$jci_InputAutomationTypeDefaultComboBoxModelFactory = true;
    }

    public function initFields_InputAutomationTypeDefaultComboBoxModelFactory(): this {
        return $this;
    }
    public function jinit_InputAutomationTypeDefaultComboBoxModelFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationTypeDefaultComboBoxModelFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        $defaultComboBoxModel = (new \org\allbinary\input\automation\actions\script\condition\processors\input\DefaultComboBoxModel())->jinit_DefaultComboBoxModel_0();
        $set = \org\allbinary\input\automation\robot\InputRobotFactory::getInstance_0()->get_0()->keySet_0();
        $nameArray = $set->toArray_0();
        $size = \JR::alen($nameArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $defaultComboBoxModel->addElement_1($nameArray->a[$index]);
        }
        return $defaultComboBoxModel;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationTypeDefaultComboBoxModelFactory(): void {
    \org\allbinary\input\automation\actions\script\condition\processors\input\InputAutomationTypeDefaultComboBoxModelFactory::jclinit();
}

