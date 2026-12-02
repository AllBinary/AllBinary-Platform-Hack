// Generated Code Do Not Modify
namespace org\allbinary\game\score;

class HighScore extends \java\lang\Object_ {
    public int $id = 0;
    public dynamic $name = null;
    public dynamic $gameInfo = null;
    public int $score = 0;
    public dynamic $scoreString = null;
    public static bool $jci_HighScore = false;

    public static function jclinit(): void {
        if (self::$jci_HighScore) {
            return;
        }
        self::$jci_HighScore = true;
    }

    public function initFields_HighScore(): this {
        return $this;
    }
    public function jinit_HighScore_4(int $id, dynamic $name, dynamic $gameInfo, int $score): this {
        $this->jinit_Object_0();
        $this->initFields_HighScore();
        $this->id = $id;
        $this->name = $name;
        $this->gameInfo = $gameInfo;
        $this->score = $score;
        $this->scoreString = \java\lang\Long::toString_1($this->score);
        return $this;
    }
    public function getId_0(): int {
        return $this->id;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getScore_0(): int {
        return $this->score;
    }
    public function getAsBytes_0(): dynamic {
        $byteArrayOutputStream = (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0();
        $outputStream = (new \java\io\DataOutputStream())->jinit_DataOutputStream_1($byteArrayOutputStream);
        $outputStream->writeUTF_1($this->getName_0());
        $outputStream->writeLong_1($this->getScore_0());
        return $byteArrayOutputStream->toByteArray_0();
    }
    public function getGameInfo_0(): dynamic {
        return $this->gameInfo;
    }
    public function getScoreString_0(): dynamic {
        return $this->scoreString;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function toString_0(): dynamic {
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->name)->append_1($commonSeps->COLON)->appendlong_1($this->score)->append_1($commonSeps->FORWARD_SLASH)->append_1($this->scoreString)->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_HighScore(): void {
    \org\allbinary\game\score\HighScore::jclinit();
}

