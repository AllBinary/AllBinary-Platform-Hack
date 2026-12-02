// Generated Code Do Not Modify
namespace admin\tags;

class UpdateOrderTag extends \admin\tags\TableTag {
    public static bool $jci_UpdateOrderTag = false;

    public static function jclinit(): void {
        if (self::$jci_UpdateOrderTag) {
            return;
        }
        self::$jci_UpdateOrderTag = true;
    }

    public function initFields_UpdateOrderTag(): this {
        return $this;
    }
    public function jinit_UpdateOrderTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_UpdateOrderTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\UpdateOrderHelperFactory())->jinit_UpdateOrderHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\UpdateOrderHelperFactory())->jinit_UpdateOrderHelperFactory_0());
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UpdateOrderTag(): void {
    \admin\tags\UpdateOrderTag::jclinit();
}

