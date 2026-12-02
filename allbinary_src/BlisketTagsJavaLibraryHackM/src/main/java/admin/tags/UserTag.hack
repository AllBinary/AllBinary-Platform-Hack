// Generated Code Do Not Modify
namespace admin\tags;

class UserTag extends \admin\tags\TableTag {
    public dynamic $role = null;
    public dynamic $enable = null;
    public static bool $jci_UserTag = false;

    public static function jclinit(): void {
        if (self::$jci_UserTag) {
            return;
        }
        self::$jci_UserTag = true;
    }

    public function initFields_UserTag(): this {
        return $this;
    }
    public function jinit_UserTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_UserTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\UserHelperFactory())->jinit_UserHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\UserHelperFactory())->jinit_UserHelperFactory_0());
        return $this;
    }
    public function setRole_1(dynamic $value): void {
        $this->role = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\business\user\role\UserRoleData::$NAME, $this->role);
    }
    public function setEnable_1(dynamic $value): void {
        $this->enable = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\business\entry\EntryData::getInstance_0()->ENABLE, $this->enable);
    }
    public function doStartTag_0(): int {
        try {
            if ($this->isEnabled_0()) {
                return parent::doStartTag_0();
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN67545) {
            $jcN67545 = \JR::caught($jxN67545);
            if (($jcN67545 is \java\lang\Exception)) {
                $e = $jcN67545;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67545;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_UserTag(): void {
    \admin\tags\UserTag::jclinit();
}

