// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\tools;

class ToolFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $selectedTool = null;
    public dynamic $tool = null;
    public dynamic $SELECTED_LABEL = null;
    public static bool $jci_ToolFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ToolFactory) {
            return;
        }
        self::$jci_ToolFactory = true;
        self::$instance = (new \org\allbinary\graphics\j2me\workarea\tools\ToolFactory())->jinit_ToolFactory_0();
    }

    public function initFields_ToolFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->selectedTool = null;
        $this->tool = null;
        $this->SELECTED_LABEL = 'Selected: ';
        return $this;
    }

    public function jinit_ToolFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ToolFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setSelectedTool_1(dynamic $tool): void {
        try {
            \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1((\JR::s($this->SELECTED_LABEL) . \JR::s($tool)));
            $this->tool = $tool;
        } catch (\Throwable $jxN67925) {
            $jcN67925 = \JR::caught($jxN67925);
            if (($jcN67925 is \java\lang\Exception)) {
                $e = $jcN67925;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setSelectionTool', $e);
            } else {
                throw $jxN67925;
            }
        }
    }
    public function getSelectedToolFactory_0(): dynamic {
        \org\allbinary\graphics\j2me\StatusFactory::getInstance_0()->setStatus_1(('Tool In Use: ' . \JR::s($this->tool)));
        if (($this->tool !== null)) {
            $this->selectedTool = \org\allbinary\graphics\j2me\workarea\tools\GraphicItemFactory::getInstance_0()->getInstance_1($this->tool);
            $this->logUtil->putF_3(('New Tool: ' . \JR::str($this->selectedTool)), $this, 'getSelectedToolFactory');
            return $this->selectedTool;
        } else {
            return null;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ToolFactory(): void {
    \org\allbinary\graphics\j2me\workarea\tools\ToolFactory::jclinit();
}

