// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item\special;

class SpecialItemData extends \java\lang\Object_ {
    public static bool $jci_SpecialItemData = false;
    public static dynamic $START_TIME = 'SPECIALITEM_START_TIME';
    public static dynamic $END_TIME = 'SPECIALITEM_END_TIME';

    public static function jclinit(): void {
        if (self::$jci_SpecialItemData) {
            return;
        }
        self::$jci_SpecialItemData = true;
    }

    public function initFields_SpecialItemData(): this {
        return $this;
    }

    public function jinit_SpecialItemData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SpecialItemData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialItemData(): void {
    \org\allbinary\business\user\commerce\inventory\item\special\SpecialItemData::jclinit();
}

