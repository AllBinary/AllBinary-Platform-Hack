// Generated Code Do Not Modify
namespace admin\tags;

class BasicOptionItemsTag extends \admin\tags\TableTag {
    public dynamic $propertiesHashMap = null;
    public static bool $jci_BasicOptionItemsTag = false;

    public static function jclinit(): void {
        if (self::$jci_BasicOptionItemsTag) {
            return;
        }
        self::$jci_BasicOptionItemsTag = true;
    }

    public function initFields_BasicOptionItemsTag(): this {
        return $this;
    }
    public function jinit_BasicOptionItemsTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_BasicOptionItemsTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\BasicOptionItemsHelperFactory())->jinit_BasicOptionItemsHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\BasicOptionItemsRequestHelperFactory())->jinit_BasicOptionItemsRequestHelperFactory_0());
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicOptionItemsTag(): void {
    \admin\tags\BasicOptionItemsTag::jclinit();
}

