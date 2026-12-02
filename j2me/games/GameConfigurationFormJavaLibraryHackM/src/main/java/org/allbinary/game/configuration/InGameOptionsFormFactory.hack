// Generated Code Do Not Modify
namespace org\allbinary\game\configuration;

class InGameOptionsFormFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $SINGLETON = null;
    public static bool $jci_InGameOptionsFormFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InGameOptionsFormFactory) {
            return;
        }
        self::$jci_InGameOptionsFormFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_InGameOptionsFormFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->SINGLETON = \org\allbinary\graphics\displayable\screen\CommandForm::getNullCommandForm_0();
        return $this;
    }

    public function jinit_InGameOptionsFormFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InGameOptionsFormFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\configuration\InGameOptionsFormFactory())->jinit_InGameOptionsFormFactory_0();
        }
        return self::$instance;
    }
    public function init_5(dynamic $commandListener, dynamic $initInterface, dynamic $title, dynamic $backgrounBasicColor, dynamic $foregroundBasicColor): void {
        try {
            if ((\JR::same($this->SINGLETON, \org\allbinary\graphics\displayable\screen\CommandForm::getNullCommandForm_0()))) {
                $initInterface->init_0();
                $this->SINGLETON = (new \org\allbinary\game\configuration\InGameOptionsForm())->jinit_InGameOptionsForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
            }
        } catch (\Throwable $jxN75714) {
            $jcN75714 = \JR::caught($jxN75714);
            if (($jcN75714 is \java\lang\Exception)) {
                $e = $jcN75714;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->INIT, $e);
            } else {
                throw $jxN75714;
            }
        }
    }
    public function get_0(): dynamic {
        return $this->SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_InGameOptionsFormFactory(): void {
    \org\allbinary\game\configuration\InGameOptionsFormFactory::jclinit();
}

