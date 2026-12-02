// Generated Code Do Not Modify
namespace tags\generic\user;

class UsersTag extends \tags\StoreValidationTransformTag {
    public dynamic $role = null;
    public static bool $jci_UsersTag = false;

    public static function jclinit(): void {
        if (self::$jci_UsersTag) {
            return;
        }
        self::$jci_UsersTag = true;
    }

    public function initFields_UsersTag(): this {
        return $this;
    }
    public function jinit_UsersTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_UsersTag();
        return $this;
    }
    public function setRole_1(dynamic $value): void {
        $this->role = $value;
    }
    public function doStartTag_0(): int {
        try {
            $this->setName_1('Generic Users View');
            $this->setObjectFile_1('views.generic.user.UsersValidationView');
            if (($this->getCommand_0() !== null)) {
                $this->getPropertiesHashMap_0()->put_2(\org\allbinary\business\user\role\UserRoleData::$NAME, $this->role);
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
                return parent::doStartTag_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN67547) {
            $jcN67547 = \JR::caught($jxN67547);
            if (($jcN67547 is \java\lang\Exception)) {
                $e = $jcN67547;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67547;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_UsersTag(): void {
    \tags\generic\user\UsersTag::jclinit();
}

