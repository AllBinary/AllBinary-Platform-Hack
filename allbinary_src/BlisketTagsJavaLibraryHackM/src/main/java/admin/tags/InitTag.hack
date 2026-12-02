// Generated Code Do Not Modify
namespace admin\tags;

class InitTag extends \admin\tags\TableTag {
    public static bool $jci_InitTag = false;

    public static function jclinit(): void {
        if (self::$jci_InitTag) {
            return;
        }
        self::$jci_InitTag = true;
    }

    public function initFields_InitTag(): this {
        return $this;
    }
    public function jinit_InitTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_InitTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\InitHelperFactory())->jinit_InitHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\InitHelperFactory())->jinit_InitHelperFactory_0());
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InitTag(): void {
    \admin\tags\InitTag::jclinit();
}

