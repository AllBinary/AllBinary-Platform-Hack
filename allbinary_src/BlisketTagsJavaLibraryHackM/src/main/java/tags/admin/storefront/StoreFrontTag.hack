// Generated Code Do Not Modify
namespace tags\admin\storefront;

class StoreFrontTag extends \tags\StoreValidationTransformTag {
    public static bool $jci_StoreFrontTag = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontTag) {
            return;
        }
        self::$jci_StoreFrontTag = true;
    }

    public function initFields_StoreFrontTag(): this {
        return $this;
    }
    public function jinit_StoreFrontTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_StoreFrontTag();
        return $this;
    }
    public function doStartTag_0(): int {
        try {
            if (($this->getCommand_0() !== null)) {
                if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->INSERT) == 0)) {
                    $this->setName_1('Add Validation StoreFront View');
                    $this->setObjectFile_1('views.admin.storefront.AddValidationStoreFrontView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('View not implemented'));
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$EDIT) == 0)) {
                    $this->setName_1('Edit Validation StoreFront View');
                    $this->setObjectFile_1('views.admin.storefront.EditValidationStoreFrontView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->UPDATE) == 0)) {
                    $this->setName_1('Update Validation StoreFront View');
                    $this->setObjectFile_1('views.admin.storefront.UpdateValidationStoreFrontView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->DELETE) == 0)) {
                    $this->setName_1('Delete Validation StoreFront View');
                    $this->setObjectFile_1('views.admin.storefront.DeleteValidationStoreFrontView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$BACKUP) == 0)) {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('View not implemented'));
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$RESTORE) == 0)) {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('View not implemented'));
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->DROP) == 0)) {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('View not implemented'));
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->CREATE) == 0)) {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('View not implemented'));
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
                return parent::doStartTag_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN67440) {
            $jcN67440 = \JR::caught($jxN67440);
            if (($jcN67440 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN67440;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN67440 is \java\lang\Exception)) {
                $e = $jcN67440;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67440;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontTag(): void {
    \tags\admin\storefront\StoreFrontTag::jclinit();
}

