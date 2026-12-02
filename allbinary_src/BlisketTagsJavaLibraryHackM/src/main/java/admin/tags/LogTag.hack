// Generated Code Do Not Modify
namespace admin\tags;

class LogTag extends \admin\tags\TableTag {
    public static bool $jci_LogTag = false;

    public static function jclinit(): void {
        if (self::$jci_LogTag) {
            return;
        }
        self::$jci_LogTag = true;
    }

    public function initFields_LogTag(): this {
        return $this;
    }
    public function jinit_LogTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_LogTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\LogHelperFactory())->jinit_LogHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\LogHelperFactory())->jinit_LogHelperFactory_0());
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_LogTag(): void {
    \admin\tags\LogTag::jclinit();
}

