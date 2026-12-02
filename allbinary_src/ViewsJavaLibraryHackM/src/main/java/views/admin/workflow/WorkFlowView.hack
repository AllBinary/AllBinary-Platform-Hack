// Generated Code Do Not Modify
namespace views\admin\workflow;

class WorkFlowView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $workFlowInterface = null;
    public static bool $jci_WorkFlowView = false;

    public static function jclinit(): void {
        if (self::$jci_WorkFlowView) {
            return;
        }
        self::$jci_WorkFlowView = true;
    }

    public function initFields_WorkFlowView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_WorkFlowView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_WorkFlowView();
        return $this;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            return null;
        } catch (\Throwable $jxN70211) {
            $jcN70211 = \JR::caught($jxN70211);
            if (($jcN70211 is \java\lang\Exception)) {
                $e = $jcN70211;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toXmlNode()', $e);
            }
            return null;
            } else {
                throw $jxN70211;
            }
        }
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1($this);
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN70503) {
            $jcN70503 = \JR::caught($jxN70503);
            if (($jcN70503 is \java\lang\Exception)) {
                $e = $jcN70503;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70503;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowView(): void {
    \views\admin\workflow\WorkFlowView::jclinit();
}

