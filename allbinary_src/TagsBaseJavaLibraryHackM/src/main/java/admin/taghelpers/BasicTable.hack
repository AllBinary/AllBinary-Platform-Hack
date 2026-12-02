// Generated Code Do Not Modify
namespace admin\taghelpers;

class BasicTable extends \java\lang\Object_ implements \admin\taghelpers\BasicTableInterface {
    public dynamic $commonStrings = null;
    public static bool $jci_BasicTable = false;

    public static function jclinit(): void {
        if (self::$jci_BasicTable) {
            return;
        }
        self::$jci_BasicTable = true;
    }

    public function initFields_BasicTable(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_BasicTable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicTable();
        return $this;
    }
    public function drop_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function create_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function restore_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function backup_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicTable(): void {
    \admin\taghelpers\BasicTable::jclinit();
}

