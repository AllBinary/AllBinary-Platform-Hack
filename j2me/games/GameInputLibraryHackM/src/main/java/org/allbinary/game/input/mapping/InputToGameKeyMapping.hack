// Generated Code Do Not Modify
namespace org\allbinary\game\input\mapping;

class InputToGameKeyMapping extends \org\allbinary\game\input\mapping\InputMapping {
    public dynamic $gameKeyFactory = null;
    public dynamic $mappedGameKeys = null;
    public dynamic $platformToGameKeyMapping = null;
    public dynamic $negativePlatformToGameKeyMapping = null;
    public static bool $jci_InputToGameKeyMapping = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InputToGameKeyMapping) {
            return;
        }
        self::$jci_InputToGameKeyMapping = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_InputToGameKeyMapping(): this {
        $this->gameKeyFactory = \org\allbinary\game\input\GameKeyFactory::getInstance_0();
        $this->mappedGameKeys = \JR::arr(vec[$this->gameKeyFactory->UP, $this->gameKeyFactory->DOWN, $this->gameKeyFactory->LEFT, $this->gameKeyFactory->RIGHT]);
        $this->platformToGameKeyMapping = \JR::newArray(\org\allbinary\game\input\InputFactory::getInstance_0()->MAX, null);
        $this->negativePlatformToGameKeyMapping = \JR::newArray(0, null);
        return $this;
    }
    public static function getNullInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\input\mapping\InputToGameKeyMapping())->jinit_InputToGameKeyMapping_0();
        }
        return self::$instance;
    }
    public function jinit_InputToGameKeyMapping_0(): this {
        $this->jinit_InputMapping_0();
        $this->initFields_InputToGameKeyMapping();
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        $this->clear_0();
        return $this;
    }
    public function clear_0(): void {
        $index = \JR::i32(\JR::alen($this->platformToGameKeyMapping) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $this->platformToGameKeyMapping->a[$index] = $this->gameKeyFactory->NONE;
        }
    }
    public function removeAll_0(): void {
        parent::removeAll_0();
        $this->clear_0();
    }
    public function addMapping_1(dynamic $inputToGameKeyMapping): void {
        $index = \JR::i32($inputToGameKeyMapping->getMaxMappable_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $input = $inputToGameKeyMapping->getInstance_1($index);
            if ((!\JR::same($input, $this->gameKeyFactory->NONE))) {
                $this->addAll_2($input, $inputToGameKeyMapping->getMappedInput_1($input));
            }
        }
    }
    public function addAll_2(dynamic $input, dynamic $list): void {
        $index = \JR::i32($list->size_0() - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $mappedToInput = $list->objectArray->a[$index];
            $this->add_2($input, $mappedToInput);
        }
    }
    public function add_2(dynamic $input, dynamic $mappedToInput): void {
        parent::add_2($input, $mappedToInput);
        $this->set_2($input, $mappedToInput);
    }
    public function remove_2(dynamic $input, dynamic $mappedToInput): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->START_LABEL)->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($input))->append_1(' == ')->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($mappedToInput))->toString_0(), $this, 'InputToGameKeyMapping::remove');
        parent::remove_2($input, $mappedToInput);
        $this->set_2($input, $this->gameKeyFactory->NONE);
    }
    public function set_2(dynamic $input, dynamic $mappedToInput): void {
        $id = $mappedToInput->getId_0();
        if ((($id >= 0) && ($id < \JR::alen($this->platformToGameKeyMapping)))) {
            $this->platformToGameKeyMapping->a[$id] = $input;
        }
    }
    public function getMaxMappable_0(): int {
        return \JR::alen($this->platformToGameKeyMapping);
    }
    public function getReverseInstance_1(int $id): dynamic {
        $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $inputFactory = \org\allbinary\game\input\InputFactory::getInstance_0();
        $index = 0;
        for (; ($index < \JR::alen($this->platformToGameKeyMapping)); $index = \JR::i32($index + 1)) {
            if (($this->platformToGameKeyMapping->a[$index]->getId_0() == $id)) {
                $input = $inputFactory->getInstanceById_1($index);
                if (($input !== null)) {
                    $list->add_1($input);
                }
            }
        }
        return $list;
    }
    public function initGameKey_2(dynamic $canvas, dynamic $gameKey): void {
        $key = $canvas->getKeyCode_1($gameKey->getId_0());
        if ((($key < 0) && (\JR::i32(-$key) < \JR::alen($this->negativePlatformToGameKeyMapping)))) {
            $this->negativePlatformToGameKeyMapping->a[\JR::i32(-$key)] = $gameKey;
        } else if (($key > 0)) {
            if ((\JR::same($this->platformToGameKeyMapping->a[$key], $this->gameKeyFactory->NONE))) {
                $this->platformToGameKeyMapping->a[$key] = $gameKey;
            }
        } else {
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($gameKey->toString_0())->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->COLON_SEP)->appendint_1($key)->toString_0(), $this, $this->commonStrings->INIT, (new \java\lang\Exception())->jinit_Exception_0());
        }
    }
    public function getSmallestCanvasGameKeyCode_1(dynamic $canvas): int {
        $nextKey = 0;
        $smallestKey = 0;
        $index = \JR::alen($this->mappedGameKeys);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $nextKey = $canvas->getKeyCode_1($this->mappedGameKeys->a[$index]->getId_0());
            if (($nextKey < $smallestKey)) {
                $smallestKey = $nextKey;
            }
        }
        return $smallestKey;
    }
    public function init_1(dynamic $canvas): void {
        try {
            $negativePlatformToGameKeyMapping = \JR::newArray(0, null);
            $smallestKey = $this->getSmallestCanvasGameKeyCode_1($canvas);
            if (($smallestKey < 0)) {
                $smallestKey = \JR::i32($smallestKey - 1);
                if (($smallestKey < -256)) {
                    $smallestKey = -256;
                }
                $negativePlatformToGameKeyMapping = \JR::newArray(\JR::i32(-$smallestKey), null);
                $index = \JR::alen($negativePlatformToGameKeyMapping);
                for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
                    $negativePlatformToGameKeyMapping->a[$index] = $this->gameKeyFactory->NONE;
                }
                $this->negativePlatformToGameKeyMapping = $negativePlatformToGameKeyMapping;
            }
            $index = \JR::alen($this->mappedGameKeys);
            for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
                $this->initGameKey_2($canvas, $this->mappedGameKeys->a[$index]);
            }
        } catch (\Throwable $jxN78370) {
            $jcN78370 = \JR::caught($jxN78370);
            if (true) {
                $t = $jcN78370;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->INIT, $t);
            } else {
                throw $jxN78370;
            }
        }
    }
    public function getInstanceForCanvas_2(dynamic $canvas, int $id): dynamic {
        if ((($id >= 0) && ($id < \JR::alen($this->platformToGameKeyMapping)))) {
            return $this->platformToGameKeyMapping->a[$id];
        } else if ((($id < 0) && (\JR::i32(-$id) < \JR::alen($this->negativePlatformToGameKeyMapping)))) {
            return $this->negativePlatformToGameKeyMapping->a[\JR::i32(-$id)];
        } else {
            return $this->gameKeyFactory->NONE;
        }
    }
    public function getInstance_1(int $id): dynamic {
        if ((($id >= 0) && ($id < \JR::alen($this->platformToGameKeyMapping)))) {
            return $this->platformToGameKeyMapping->a[$id];
        } else if ((($id < 0) && (\JR::i32(-$id) < \JR::alen($this->negativePlatformToGameKeyMapping)))) {
            return $this->negativePlatformToGameKeyMapping->a[\JR::i32(-$id)];
        } else {
            return $this->gameKeyFactory->NONE;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_InputToGameKeyMapping(): void {
    \org\allbinary\game\input\mapping\InputToGameKeyMapping::jclinit();
}

