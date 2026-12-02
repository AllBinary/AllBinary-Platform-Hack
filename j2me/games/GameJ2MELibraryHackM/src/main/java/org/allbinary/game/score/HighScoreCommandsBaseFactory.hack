// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class HighScoreCommandsBaseFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $HIGH_SCORE_COMMANDS = null;
    public static bool $jci_HighScoreCommandsBaseFactory = false;

    public static function jclinit(): void {
        if (self::$jci_HighScoreCommandsBaseFactory) {
            return;
        }
        self::$jci_HighScoreCommandsBaseFactory = true;
    }

    public function initFields_HighScoreCommandsBaseFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_HighScoreCommandsBaseFactory_1(dynamic $HIGH_SCORE_COMMANDS): this {
        $this->jinit_Object_0();
        $this->initFields_HighScoreCommandsBaseFactory();
        $this->HIGH_SCORE_COMMANDS = $HIGH_SCORE_COMMANDS;
        return $this;
    }
    public function isHighScoreCommand_1(dynamic $command): bool {
        $index = \JR::i32(\JR::alen($this->HIGH_SCORE_COMMANDS) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            if (($command === $this->HIGH_SCORE_COMMANDS->a[$index])) {
                return true;
            }
        }
        return false;
    }
    public function getIndex_1(dynamic $command): int {
        $index = \JR::i32(\JR::alen($this->HIGH_SCORE_COMMANDS) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            if (($command === $this->HIGH_SCORE_COMMANDS->a[$index])) {
                return $index;
            }
        }
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Such Command'));
    }
}

<<__DynamicallyCallable>>
function jclinit_HighScoreCommandsBaseFactory(): void {
    \org\allbinary\game\score\HighScoreCommandsBaseFactory::jclinit();
}

