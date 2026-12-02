// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class HighScoresHelper extends \org\allbinary\game\score\HighScoresHelperBase {
    public dynamic $circularIndexUtil = null;
    public int $lastIndex = 0;
    public static bool $jci_HighScoresHelper = false;

    public static function jclinit(): void {
        if (self::$jci_HighScoresHelper) {
            return;
        }
        self::$jci_HighScoresHelper = true;
    }

    public function initFields_HighScoresHelper(): this {
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstanceAt_2(0, 0);
        $this->lastIndex = -1;
        return $this;
    }

    public function jinit_HighScoresHelper_0(): this {
        $this->jinit_HighScoresHelperBase_0();
        $this->initFields_HighScoresHelper();
        return $this;
    }
    public function setHighScoresArray_1(dynamic $highScoresArrayP): void {
        parent::setHighScoresArray_1($highScoresArrayP);
        $this->circularIndexUtil->setSize_1(\JR::alen($this->highScoresArrayP));
    }
    public function getNextHighScores_0(): dynamic {
        $highScores = $this->highScoresArrayP->a[$this->circularIndexUtil->getIndex_0()];
        $index = 0;
        while ((((($highScores->getTotal_0() < 1) || ($this->lastIndex == $this->circularIndexUtil->getIndex_0()))) && ($index < \JR::alen($this->highScoresArrayP)))) {
            $this->circularIndexUtil->next_0();
            $highScores = $this->highScoresArrayP->a[$this->circularIndexUtil->getIndex_0()];
            $index = \JR::i32($index + 1);
        }
        $this->lastIndex = $this->circularIndexUtil->getIndex_0();
        return $highScores;
    }
    public function isAnyHighScores_0(): bool {
        if ((\JR::alen($this->highScoresArrayP) < 1)) {
            return false;
        }
        $anyScores = false;
        $highScores = \JR::nul();
        $index = \JR::i32(\JR::alen($this->highScoresArrayP) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $highScores = $this->highScoresArrayP->a[$index];
            if (($highScores->getTotal_0() > 0)) {
                $anyScores = true;
            }
        }
        return $anyScores;
    }
}

<<__DynamicallyCallable>>
function jclinit_HighScoresHelper(): void {
    \org\allbinary\game\score\HighScoresHelper::jclinit();
}

