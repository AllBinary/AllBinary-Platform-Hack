// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class HighScoresHelper2 extends \org\allbinary\game\score\HighScoresHelperBase {
    public dynamic $circularIndexUtil = null;
    public dynamic $selectedHighScores = null;
    public static bool $jci_HighScoresHelper2 = false;

    public static function jclinit(): void {
        if (self::$jci_HighScoresHelper2) {
            return;
        }
        self::$jci_HighScoresHelper2 = true;
    }

    public function initFields_HighScoresHelper2(): this {
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstanceAt_2(0, 0);
        $this->selectedHighScores = \org\allbinary\game\score\NullHighScoresSingletonFactory::getInstance_0();
        return $this;
    }

    public function jinit_HighScoresHelper2_0(): this {
        $this->jinit_HighScoresHelperBase_0();
        $this->initFields_HighScoresHelper2();
        return $this;
    }
    public function setSelectedHighScores_1(dynamic $selectedHighScores): void {
        $this->selectedHighScores = $selectedHighScores;
    }
    public function getSelectedHighScores_0(): dynamic {
        return $this->selectedHighScores;
    }
    public function setHighScoresArray_1(dynamic $highScoresArrayP): void {
        parent::setHighScoresArray_1($highScoresArrayP);
        $this->circularIndexUtil->setSize_1(\JR::alen($this->highScoresArrayP));
        $this->selectHighScores_0();
    }
    public function selectHighScores_0(): void {
        if ((\JR::alen($this->highScoresArrayP) == 0)) {
            $this->setSelectedHighScores_1(\org\allbinary\game\score\NullHighScoresSingletonFactory::getInstance_0());
            return;
        }
        $this->circularIndexUtil->next_0();
        $highScores = $this->highScoresArrayP->a[$this->circularIndexUtil->getIndex_0()];
        $index = 0;
        while ((($highScores->getTotal_0() < 1) && ($index < \JR::alen($this->highScoresArrayP)))) {
            $highScores = $this->highScoresArrayP->a[$this->circularIndexUtil->next_0()];
            $index = \JR::i32($index + 1);
        }
        $this->setSelectedHighScores_1($highScores);
    }
}

<<__DynamicallyCallable>>
function jclinit_HighScoresHelper2(): void {
    \org\allbinary\game\score\HighScoresHelper2::jclinit();
}

