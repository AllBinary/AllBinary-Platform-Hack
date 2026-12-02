// Generated Code Do Not Modify
namespace org\allbinary\game\configuration;

class GameOptionsFormFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_GameOptionsFormFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameOptionsFormFactory) {
            return;
        }
        self::$jci_GameOptionsFormFactory = true;
        self::$instance = (new \org\allbinary\game\configuration\GameOptionsFormFactory())->jinit_GameOptionsFormFactory_0();
    }

    public function initFields_GameOptionsFormFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_GameOptionsFormFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameOptionsFormFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_4(dynamic $commandListener, dynamic $title, dynamic $backgrounBasicColor, dynamic $foregroundBasicColor): dynamic {
        try {
            return (new \org\allbinary\game\configuration\GameOptionsForm())->jinit_GameOptionsForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
        } catch (\Throwable $jxN75236) {
            $jcN75236 = \JR::caught($jxN75236);
            if (($jcN75236 is \java\lang\Exception)) {
                $e = $jcN75236;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->INIT, $e);
            return \org\allbinary\graphics\displayable\screen\CommandForm::getNullCommandForm_0();
            } else {
                throw $jxN75236;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_GameOptionsFormFactory(): void {
    \org\allbinary\game\configuration\GameOptionsFormFactory::jclinit();
}

