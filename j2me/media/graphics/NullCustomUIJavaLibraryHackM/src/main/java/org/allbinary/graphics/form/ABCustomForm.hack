// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ABCustomForm extends \org\allbinary\graphics\form\CustomScreen {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_ABCustomForm = false;

    public static function jclinit(): void {
        if (self::$jci_ABCustomForm) {
            return;
        }
        self::$jci_ABCustomForm = true;
    }

    public function initFields_ABCustomForm(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_ABCustomForm_4(dynamic $title, dynamic $items, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_CustomScreen_0();
        $this->initFields_ABCustomForm();
        return $this;
    }
    public function getAllitems_0(): dynamic {
        return \JR::newArray(0, null);
    }
    public function size_0(): int {
        return 0;
    }
    public function setSelectedIndex_1(int $index): void {
    }
    public function getSelectedIndex_0(): int {
        return 0;
    }
    public function deleteAll_0(): void {
    }
    public function delete_1(int $itemNum): void {
    }
    public function append_1(dynamic $item): int {
        return -1;
    }
    public function insert_2(int $itemNum, dynamic $item): void {
    }
    public function set_2(int $itemNum, dynamic $item): void {
    }
    public function get_1(int $itemNum): dynamic {
        return \org\allbinary\graphics\form\item\ABCustomItem::getNullInstance_0();
    }
    public function getWidth_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function getTitle_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
}

<<__DynamicallyCallable>>
function jclinit_ABCustomForm(): void {
    \org\allbinary\graphics\form\ABCustomForm::jclinit();
}

