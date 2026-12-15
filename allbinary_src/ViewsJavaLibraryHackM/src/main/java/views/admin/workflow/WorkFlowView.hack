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
        } catch (\Throwable $jxN71382) {
            $jcN71382 = \JR::caught($jxN71382);
            if (($jcN71382 is \java\lang\Exception)) {
                $e = $jcN71382;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toXmlNode()', $e);
            }
            return null;
            } else {
                throw $jxN71382;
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
        } catch (\Throwable $jxN71674) {
            $jcN71674 = \JR::caught($jxN71674);
            if (($jcN71674 is \java\lang\Exception)) {
                $e = $jcN71674;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71674;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowView(): void {
    \views\admin\workflow\WorkFlowView::jclinit();
}

