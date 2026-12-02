// Generated Code Do Not Modify
namespace org\allbinary\game\ag\life;

class Life extends \java\lang\Object_ implements \org\allbinary\game\ag\life\LifeInterface {
    public int $lives = 0;
    public int $startLives = 0;
    public int $maxlives = 0;
    public static bool $jci_Life = false;
    public static dynamic $NO_LIFE = null;

    public static function jclinit(): void {
        if (self::$jci_Life) {
            return;
        }
        self::$jci_Life = true;
        self::$NO_LIFE = \org\allbinary\game\ag\life\Life::createLife_0();
    }

    public function initFields_Life(): this {
        return $this;
    }
    public static function createLife_0(): dynamic {
        try {
            return (new \org\allbinary\game\ag\life\Life())->jinit_Life_2(\JR::i16(0), \JR::i16(0));
        } catch (\Throwable $jxN66084) {
            $jcN66084 = \JR::caught($jxN66084);
            if (($jcN66084 is \java\lang\Exception)) {
                $e = $jcN66084;
            throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
            } else {
                throw $jxN66084;
            }
        }
    }
    public function jinit_Life_2(int $lives, int $maxlives): this {
        $this->jinit_Object_0();
        $this->initFields_Life();
        $this->maxlives = $maxlives;
        if (($lives > $this->maxlives)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('To Many Lives'));
        }
        $this->lives = $lives;
        $this->startLives = $lives;
        return $this;
    }
    public function get_0(): int {
        return $this->lives;
    }
    public function set_1(int $lives): void {
        $this->lives = $lives;
    }
    public function reset_0(): void {
        $this->lives = $this->startLives;
    }
    public function add_1(int $lives): void {
        if ((!$this->reachedLimit_0())) {
            if ((\JR::i32($this->lives + $lives) <= $this->getMaxlives_0())) {
                $this->lives = \JR::i16((\JR::i32($this->lives + $lives)));
            } else {
                $this->lives = $this->getMaxlives_0();
            }
        }
    }
    public function isAlive_0(): bool {
        if (($this->lives <= 0)) {
            return false;
        } else {
            return true;
        }
    }
    public function getMaxlives_0(): int {
        return $this->maxlives;
    }
    public function reachedLimit_0(): bool {
        if ((($this->lives > $this->maxlives) || ($this->lives < 0))) {
            return true;
        } else {
            return false;
        }
    }
    public function deaths_1(int $lives): void {
        if ((!$this->reachedLimit_0())) {
            if ((\JR::i32($this->lives - $lives) >= 0)) {
                $this->lives = \JR::i16((\JR::i32($this->lives - $lives)));
            } else {
                $this->lives = 0;
            }
        }
    }
    public function getStartLives_0(): int {
        return $this->startLives;
    }
    public function setStartLives_1(int $startLives): void {
        $this->startLives = $startLives;
    }
}

<<__DynamicallyCallable>>
function jclinit_Life(): void {
    \org\allbinary\game\ag\life\Life::jclinit();
}

