// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class HighScoreCommandsFactory extends \org\allbinary\game\score\HighScoreCommandsBaseFactory {
    public static bool $jci_HighScoreCommandsFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HighScoreCommandsFactory) {
            return;
        }
        self::$jci_HighScoreCommandsFactory = true;
        self::$instance = (new \org\allbinary\game\score\HighScoreCommandsFactory())->jinit_HighScoreCommandsFactory_0();
    }

    public function initFields_HighScoreCommandsFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_HighScoreCommandsFactory_0(): this {
        $this->jinit_HighScoreCommandsBaseFactory_1(\JR::arr(vec[\org\allbinary\game\score\HighScoreCommands::getInstance_0()->PERSONAL, \org\allbinary\game\score\HighScoreCommands::getInstance_0()->WORLD]));
        $this->initFields_HighScoreCommandsFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_HighScoreCommandsFactory(): void {
    \org\allbinary\game\score\HighScoreCommandsFactory::jclinit();
}

