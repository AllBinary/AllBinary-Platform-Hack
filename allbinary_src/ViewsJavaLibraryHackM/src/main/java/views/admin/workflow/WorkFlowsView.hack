// Generated Code Do Not Modify
namespace views\admin\workflow;

class WorkFlowsView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\data\tree\dom\DomNodeInterface {
    public dynamic $logUtil = null;
    public dynamic $workFlowsVector = null;
    public static bool $jci_WorkFlowsView = false;

    public static function jclinit(): void {
        if (self::$jci_WorkFlowsView) {
            return;
        }
        self::$jci_WorkFlowsView = true;
    }

    public function initFields_WorkFlowsView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_WorkFlowsView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_WorkFlowsView();
        $this->workFlowsVector = \org\allbinary\data\tables\workflow\WorkFlowEntityFactory::getInstance_0()->create2_0()->get_1($this->getWeblisketSession_0()->getStoreName_0());
        return $this;
    }
    public function addDomNodeInterfaces_0(): void {
        $this->addDomNodeInterface_1($this);
    }
    public function view_0(): dynamic {
        try {
            $this->addDomNodeInterfaces_0();
            return parent::view_0();
        } catch (\Throwable $jxN72567) {
            $jcN72567 = \JR::caught($jxN72567);
            if (($jcN72567 is \java\lang\Exception)) {
                $e = $jcN72567;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN72567;
            }
        }
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        try {
            $node = $document->createElement_1(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->WORKFLOWS);
            $size = $this->workFlowsVector->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $workFlowInterface = $this->workFlowsVector->get_1($index);
            }
            return $node;
        } catch (\Throwable $jxN72815) {
            $jcN72815 = \JR::caught($jxN72815);
            if (($jcN72815 is \java\lang\Exception)) {
                $e = $jcN72815;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'toXmlNode()', $e);
            }
            return null;
            } else {
                throw $jxN72815;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WorkFlowsView(): void {
    \views\admin\workflow\WorkFlowsView::jclinit();
}

