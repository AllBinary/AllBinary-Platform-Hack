// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition\processors\input;

class KeyNameDefaultComboBoxModelFactory extends \java\lang\Object_ {
    public static bool $jci_KeyNameDefaultComboBoxModelFactory = false;

    public static function jclinit(): void {
        if (self::$jci_KeyNameDefaultComboBoxModelFactory) {
            return;
        }
        self::$jci_KeyNameDefaultComboBoxModelFactory = true;
    }

    public function initFields_KeyNameDefaultComboBoxModelFactory(): this {
        return $this;
    }
    public function jinit_KeyNameDefaultComboBoxModelFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_KeyNameDefaultComboBoxModelFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        $defaultComboBoxModel = (new \org\allbinary\input\automation\actions\script\condition\processors\input\DefaultComboBoxModel())->jinit_DefaultComboBoxModel_0();
        $keyArray = \org\allbinary\input\KeySingletonFactory::getArray_0();
        $index = 0;
        for (; ($index < \JR::alen($keyArray)); $index = \JR::i32($index + 1)) {
            $keyAsString = \java\awt\event\KeyEvent::getKeyText_1($keyArray->a[$index]);
            $defaultComboBoxModel->addElement_1($keyAsString);
        }
        return $defaultComboBoxModel;
    }
}

<<__DynamicallyCallable>>
function jclinit_KeyNameDefaultComboBoxModelFactory(): void {
    \org\allbinary\input\automation\actions\script\condition\processors\input\KeyNameDefaultComboBoxModelFactory::jclinit();
}

