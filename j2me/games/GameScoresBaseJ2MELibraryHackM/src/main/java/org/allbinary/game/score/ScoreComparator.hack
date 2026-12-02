// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class ScoreComparator extends \java\lang\Object_ implements \javax\microedition\rms\RecordComparator {
    public dynamic $logUtil = null;
    public bool $isHighestBest = false;
    public static bool $jci_ScoreComparator = false;

    public static function jclinit(): void {
        if (self::$jci_ScoreComparator) {
            return;
        }
        self::$jci_ScoreComparator = true;
    }

    public function initFields_ScoreComparator(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ScoreComparator_1(bool $isHighestBest): this {
        $this->jinit_Object_0();
        $this->initFields_ScoreComparator();
        $this->isHighestBest = $isHighestBest;
        return $this;
    }
    public function getBestScore_0(): int {
        return ($this->isHighestBest ? \java\lang\Long::$MAX_VALUE : 0);
    }
    public function compare_2(dynamic $recordOne, dynamic $recordTwo): int {
        $byteArrayInputStreamOne = (new \java\io\ByteArrayInputStream())->jinit_ByteArrayInputStream_1($recordOne);
        $inputStreamOne = (new \java\io\DataInputStream())->jinit_DataInputStream_1($byteArrayInputStreamOne);
        $byteArrayInputStreamTwo = (new \java\io\ByteArrayInputStream())->jinit_ByteArrayInputStream_1($recordTwo);
        $inputStreamTwo = (new \java\io\DataInputStream())->jinit_DataInputStream_1($byteArrayInputStreamTwo);
        $scoreOne = 0;
        $scoreTwo = 0;
        try {
            $inputStreamOne->readUTF_0();
            $inputStreamTwo->readUTF_0();
            $scoreOne = $inputStreamOne->readLong_0();
            $scoreTwo = $inputStreamTwo->readLong_0();
        } catch (\Throwable $jxN69727) {
            $jcN69727 = \JR::caught($jxN69727);
            if (($jcN69727 is \java\io\EOFException)) {
                $e = $jcN69727;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'compare', $e);
            } else if (($jcN69727 is \java\io\IOException)) {
                $e = $jcN69727;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'compare', $e);
            } else if (($jcN69727 is \java\lang\Exception)) {
                $e = $jcN69727;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, 'compare', $e);
            } else {
                throw $jxN69727;
            }
        }
        if ($this->isHighestBest) {
            return $this->getHighTooLow_2($scoreOne, $scoreTwo);
        } else {
            return $this->getLowTooHigh_2($scoreOne, $scoreTwo);
        }
    }
    public function getHighTooLow_2(int $scoreOne, int $scoreTwo): int {
        if (($scoreOne > $scoreTwo)) {
            return \javax\microedition\rms\RecordComparator_jstatics::$PRECEDES;
        } else if (($scoreOne < $scoreTwo)) {
            return \javax\microedition\rms\RecordComparator_jstatics::$FOLLOWS;
        } else {
            return \javax\microedition\rms\RecordComparator_jstatics::$EQUIVALENT;
        }
    }
    public function getLowTooHigh_2(int $scoreOne, int $scoreTwo): int {
        if (($scoreOne < $scoreTwo)) {
            return \javax\microedition\rms\RecordComparator_jstatics::$PRECEDES;
        } else if (($scoreOne > $scoreTwo)) {
            return \javax\microedition\rms\RecordComparator_jstatics::$FOLLOWS;
        } else {
            return \javax\microedition\rms\RecordComparator_jstatics::$EQUIVALENT;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ScoreComparator(): void {
    \org\allbinary\game\score\ScoreComparator::jclinit();
}

