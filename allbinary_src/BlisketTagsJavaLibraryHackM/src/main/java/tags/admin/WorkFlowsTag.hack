// Generated Code Do Not Modify
namespace tags\admin;

class WorkFlowsTag extends \tags\StoreValidationTransformTag {
    public static bool $jci_WorkFlowsTag = false;

    public static function jclinit(): void {
        if (self::$jci_WorkFlowsTag) {
            return;
        }
        self::$jci_WorkFlowsTag = true;
    }

    public function initFields_WorkFlowsTag(): this {
        return $this;
    }
    public function jinit_WorkFlowsTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_WorkFlowsTag();
        return $this;
    }
    public function doStartTag_0(): int {
        try {
            if (($this->getCommand_0() !== null)) {
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$NEW) == 0)) {
                    $this->setName_1('New WorkFlow View');
                    $this->setObjectFile_1('views.admin.workflow.NewView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->INSERT) == 0)) {
                    $this->setName_1('Add Validation WorkFlow View');
                    $this->setObjectFile_1('views.admin.workflow.AddValidationView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                    $this->setName_1('Validation WorkFlow View');
                    $this->setObjectFile_1('views.admin.workflow.WorkflowsValidationView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$EDIT) == 0)) {
                    $this->setName_1('Validation WorkFlow View');
                    $this->setObjectFile_1('views.admin.workflow.EditValidationView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->UPDATE) == 0)) {
                    $this->setName_1('Update Validation WorkFlow View');
                    $this->setObjectFile_1('views.admin.workflow.UpdateValidationView');
                } else if ((\JV::compareTo_1($this->getCommand_0(), $this->commonStrings->DELETE) == 0)) {
                    $this->setName_1('Delete Validation WorkFlow View');
                    $this->setObjectFile_1('views.admin.workflow.DeleteValidationView');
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
        } catch (\Throwable $jxN67376) {
            $jcN67376 = \JR::caught($jxN67376);
            if (($jcN67376 is \java\lang\Exception)) {
                $e = $jcN67376;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN67376;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowsTag(): void {
    \tags\admin\WorkFlowsTag::jclinit();
}

