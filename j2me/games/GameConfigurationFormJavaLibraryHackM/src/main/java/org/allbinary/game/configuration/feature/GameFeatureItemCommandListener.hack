// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class GameFeatureItemCommandListener extends \java\lang\Object_ implements \javax\microedition\lcdui\ItemCommandListener {
    public dynamic $logUtil = null;
    public dynamic $gameOptionsForm = null;
    public static bool $jci_GameFeatureItemCommandListener = false;

    public static function jclinit(): void {
        if (self::$jci_GameFeatureItemCommandListener) {
            return;
        }
        self::$jci_GameFeatureItemCommandListener = true;
    }

    public function initFields_GameFeatureItemCommandListener(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_GameFeatureItemCommandListener_1(dynamic $gameOptionsForm): this {
        $this->jinit_Object_0();
        $this->initFields_GameFeatureItemCommandListener();
        $this->gameOptionsForm = $gameOptionsForm;
        return $this;
    }
    public function commandAction_2(dynamic $command, dynamic $item): void {
        try {
            $itemLabel = $item->getLabel_0();
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->ITEM_LABEL)->append_1($itemLabel)->toString_0(), $this, \org\allbinary\midlet\MidletStrings::getInstance_0()->COMMAND_ACTION);
            if (($item is \org\allbinary\game\configuration\GameConfigurationGauge)) {
                \org\allbinary\game\configuration\GameConfigurationUtil::getInstance_0()->change_2($this->gameOptionsForm, $item);
            }
        } catch (\Throwable $jxN76951) {
            $jcN76951 = \JR::caught($jxN76951);
            if (($jcN76951 is \java\lang\Exception)) {
                $e = $jcN76951;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, \org\allbinary\midlet\MidletStrings::getInstance_0()->COMMAND_ACTION, $e);
            } else {
                throw $jxN76951;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameFeatureItemCommandListener(): void {
    \org\allbinary\game\configuration\feature\GameFeatureItemCommandListener::jclinit();
}

