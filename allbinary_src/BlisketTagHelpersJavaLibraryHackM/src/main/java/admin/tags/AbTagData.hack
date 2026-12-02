// Generated Code Do Not Modify
namespace admin\tags;

class AbTagData extends \java\lang\Object_ {
    public static bool $jci_AbTagData = false;
    public static dynamic $PARENT = 'TAG_PARENT';

    public static function jclinit(): void {
        if (self::$jci_AbTagData) {
            return;
        }
        self::$jci_AbTagData = true;
    }

    public function initFields_AbTagData(): this {
        return $this;
    }
    public function jinit_AbTagData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbTagData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbTagData(): void {
    \admin\tags\AbTagData::jclinit();
}

