// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class PlayerQueue extends \java\lang\Object_ {
    public dynamic $commonStrings = null;
    public dynamic $list = null;
    public int $max = 0;
    public static bool $jci_PlayerQueue = false;
    public static dynamic $TOTAL = 'Sounds In Queue: ';

    public static function jclinit(): void {
        if (self::$jci_PlayerQueue) {
            return;
        }
        self::$jci_PlayerQueue = true;
    }

    public function initFields_PlayerQueue(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_PlayerQueue_1(int $max): this {
        $this->jinit_Object_0();
        $this->initFields_PlayerQueue();
        $this->max = $max;
        return $this;
    }
    public function add_1(dynamic $sound): void {
        try {
            if ((!$this->list->contains_1($sound))) {
                $this->list->add_1($sound);
            }
        } catch (\Throwable $jxN67771) {
            $jcN67771 = \JR::caught($jxN67771);
            if (($jcN67771 is \java\lang\Exception)) {
                $e = $jcN67771;
            \org\allbinary\logic\communication\log\PreLogUtil::put_3($this->commonStrings->EXCEPTION, $this, $this->commonStrings->ADD);
            } else {
                throw $jxN67771;
            }
        }
    }
    public function process_0(): bool {
        $sound = \org\allbinary\media\audio\NoSound::getInstance_0();
        try {
            $played = false;
            if (($this->list->size_0() > 0)) {
                $sound = $this->list->removeAt_1(0);
                if (($sound !== null)) {
                    $sound->getPlayerP_0()->start_0();
                }
                while (($this->list->size_0() > $this->max)) {
                    $this->list->removeAt_1(0);
                }
                $played = true;
            }
            return $played;
        } catch (\Throwable $jxN68050) {
            $jcN68050 = \JR::caught($jxN68050);
            if (($jcN68050 is \java\lang\Exception)) {
                $e = $jcN68050;
            $resource = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
            if (($sound !== null)) {
                $resource = $sound->getResource_0();
            }
            \org\allbinary\logic\communication\log\PreLogUtil::put_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->commonStrings->EXCEPTION_LABEL)->append_1($resource)->toString_0(), $this, $this->commonStrings->PROCESS);
            return false;
            } else {
                throw $jxN68050;
            }
        }
    }
    public function clear_0(): void {
        $this->list->clear_0();
    }
    public function toString_0(): dynamic {
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(self::$TOTAL)->appendint_1($this->list->size_0())->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_PlayerQueue(): void {
    \org\allbinary\media\audio\PlayerQueue::jclinit();
}

