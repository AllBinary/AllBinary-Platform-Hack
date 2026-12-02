// Generated Code Do Not Modify
namespace admin\tags;

class CustomItemsTag extends \admin\tags\TableTag {
    public static bool $jci_CustomItemsTag = false;

    public static function jclinit(): void {
        if (self::$jci_CustomItemsTag) {
            return;
        }
        self::$jci_CustomItemsTag = true;
    }

    public function initFields_CustomItemsTag(): this {
        return $this;
    }
    public function jinit_CustomItemsTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_CustomItemsTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\CustomItemsHelperFactory())->jinit_CustomItemsHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\CustomItemsRequestHelperFactory())->jinit_CustomItemsRequestHelperFactory_0());
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomItemsTag(): void {
    \admin\tags\CustomItemsTag::jclinit();
}

