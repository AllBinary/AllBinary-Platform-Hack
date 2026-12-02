// Generated Code Do Not Modify
namespace admin\tags;

class XmlOptionItemsTag extends \admin\tags\TableTag {
    public static bool $jci_XmlOptionItemsTag = false;

    public static function jclinit(): void {
        if (self::$jci_XmlOptionItemsTag) {
            return;
        }
        self::$jci_XmlOptionItemsTag = true;
    }

    public function initFields_XmlOptionItemsTag(): this {
        return $this;
    }
    public function jinit_XmlOptionItemsTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_XmlOptionItemsTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\XmlOptionItemsHelperFactory())->jinit_XmlOptionItemsHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\XmlOptionItemsRequestHelperFactory())->jinit_XmlOptionItemsRequestHelperFactory_0());
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_XmlOptionItemsTag(): void {
    \admin\tags\XmlOptionItemsTag::jclinit();
}

