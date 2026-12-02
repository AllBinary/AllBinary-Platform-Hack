// Generated Code Do Not Modify
namespace org\allbinary\business\user\group;

class GroupData extends \java\lang\Object_ {
    public static bool $jci_GroupData = false;
    public static dynamic $NAME = 'GROUP_NAME';

    public static function jclinit(): void {
        if (self::$jci_GroupData) {
            return;
        }
        self::$jci_GroupData = true;
    }

    public function initFields_GroupData(): this {
        return $this;
    }
    public function jinit_GroupData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GroupData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GroupData(): void {
    \org\allbinary\business\user\group\GroupData::jclinit();
}

