// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module;

class DefaultListModelHelper extends \java\lang\Object_ {
    public dynamic $defaultListModel = null;
    public dynamic $vector = null;
    public static bool $jci_DefaultListModelHelper = false;

    public static function jclinit(): void {
        if (self::$jci_DefaultListModelHelper) {
            return;
        }
        self::$jci_DefaultListModelHelper = true;
    }

    public function initFields_DefaultListModelHelper(): this {
        return $this;
    }
    public function jinit_DefaultListModelHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DefaultListModelHelper();
        $this->vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->defaultListModel = (new \org\allbinary\input\automation\module\DefaultListModel())->jinit_DefaultListModel_0();
        return $this;
    }
    public function initDefaultModelList_0(): void {
        $this->defaultListModel = (new \org\allbinary\input\automation\module\DefaultListModel())->jinit_DefaultListModel_0();
        $size = $this->vector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $moduleName = $this->vector->get_1($index);
            $this->defaultListModel->addElement_1($moduleName);
        }
    }
    public function getListModel_0(): dynamic {
        return $this->defaultListModel;
    }
    public function add_1(dynamic $string): void {
        $this->vector->add_1($string);
    }
    public function remove_1(dynamic $string): void {
        $this->vector->remove_1($string);
    }
}

<<__DynamicallyCallable>>
function jclinit_DefaultListModelHelper(): void {
    \org\allbinary\input\automation\module\DefaultListModelHelper::jclinit();
}

