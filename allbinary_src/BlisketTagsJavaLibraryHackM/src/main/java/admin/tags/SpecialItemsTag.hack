// Generated Code Do Not Modify
namespace admin\tags;

class SpecialItemsTag extends \admin\tags\TableTag {
    public static bool $jci_SpecialItemsTag = false;

    public static function jclinit(): void {
        if (self::$jci_SpecialItemsTag) {
            return;
        }
        self::$jci_SpecialItemsTag = true;
    }

    public function initFields_SpecialItemsTag(): this {
        return $this;
    }
    public function jinit_SpecialItemsTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_SpecialItemsTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\SpecialItemsHelperFactory())->jinit_SpecialItemsHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\SpecialItemsRequestHelperFactory())->jinit_SpecialItemsRequestHelperFactory_0());
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_SpecialItemsTag(): void {
    \admin\tags\SpecialItemsTag::jclinit();
}

