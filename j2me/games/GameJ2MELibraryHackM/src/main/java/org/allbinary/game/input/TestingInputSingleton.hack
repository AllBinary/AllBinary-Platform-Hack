// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class TestingInputSingleton extends \org\allbinary\game\layer\AllBinaryGameLayer implements \org\allbinary\game\input\GameInputInterface {
    public dynamic $inputProcessorArray = null;
    public dynamic $testInputPaintable = null;
    public static bool $jci_TestingInputSingleton = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TestingInputSingleton) {
            return;
        }
        self::$jci_TestingInputSingleton = true;
        self::$instance = (new \org\allbinary\game\input\TestingInputSingleton())->jinit_TestingInputSingleton_0();
    }

    public function initFields_TestingInputSingleton(): this {
        $this->inputProcessorArray = \JR::newArray(\org\allbinary\game\input\InputFactory::getInstance_0()->MAX, null);
        $this->testInputPaintable = \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_TestingInputSingleton_0(): this {
        $this->jinit_AllBinaryGameLayer_3(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\graphics\RectangleFactory::$SINGLETON, \org\allbinary\view\ViewPosition::getInstanceD_0());
        $this->initFields_TestingInputSingleton();
        \org\allbinary\game\input\GameInputProcessorUtil::init_1($this->inputProcessorArray);
        return $this;
    }
    public function initInputProcessors_0(): void {
    }
    public function initInputProcessorsForTestInput_1(dynamic $aTestInputInterface): void {
        $testInputInterface = $aTestInputInterface;
        $this->testInputPaintable = $testInputInterface;
        $this->inputProcessorArray->a[\javax\microedition\lcdui\Canvas::$UP] = (new \org\allbinary\game\input\TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1())->jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_1($testInputInterface);
        $this->inputProcessorArray->a[\javax\microedition\lcdui\Canvas::$DOWN] = (new \org\allbinary\game\input\TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2())->jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_1($testInputInterface);
        $this->inputProcessorArray->a[\javax\microedition\lcdui\Canvas::$LEFT] = (new \org\allbinary\game\input\TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3())->jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_1($testInputInterface);
        $this->inputProcessorArray->a[\javax\microedition\lcdui\Canvas::$RIGHT] = (new \org\allbinary\game\input\TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4())->jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_1($testInputInterface);
        $this->inputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM7] = (new \org\allbinary\game\input\TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5())->jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_1($testInputInterface);
        $this->inputProcessorArray->a[\javax\microedition\lcdui\Canvas::$KEY_NUM9] = (new \org\allbinary\game\input\TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6())->jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_1($testInputInterface);
        \org\allbinary\game\input\GameInputProcessorUtil::init_1($this->inputProcessorArray);
    }
    public function processInputList_2(dynamic $allbinaryLayerManager, dynamic $list): void {
        $key = 0;
        $gameKeyEvent = \JR::nul();
        $size = $list->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $gameKeyEvent = ($list->objectArray->a[$index]);
            $key = $gameKeyEvent->getKey_0();
            $this->inputProcessorArray->a[$key]->processEvent_2($allbinaryLayerManager, \org\allbinary\game\input\event\GameKeyEvent::$NONE);
        }
    }
    public function processInput_1(dynamic $allbinaryLayerManager): void {
        $this->processInputList_2($allbinaryLayerManager, $this->getGameKeyEventList_0());
        $this->getGameKeyEventList_0()->clear_0();
    }
    public function paint_1(dynamic $graphics): void {
        $this->testInputPaintable->paint_1($graphics);
    }
    public function implmentsGameInputInterface_0(): bool {
        return true;
    }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 extends \org\allbinary\game\input\GameInputProcessor {
    public dynamic $testInputInterface = null;
    public static bool $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 = false;

    public static function jclinit(): void {
        if (self::$jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1) {
            return;
        }
        self::$jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 = true;
    }

    public function initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1(): this {
        return $this;
    }
        public function jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_1(dynamic $testInputInterface): this {
            $this->jinit_GameInputProcessor_0();
            $this->initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1();
            $this->testInputInterface = $testInputInterface;
            return $this;
        }
        public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
            $this->testInputInterface->up_0();
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 extends \org\allbinary\game\input\GameInputProcessor {
    public dynamic $testInputInterface = null;
    public static bool $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 = false;

    public static function jclinit(): void {
        if (self::$jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2) {
            return;
        }
        self::$jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 = true;
    }

    public function initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2(): this {
        return $this;
    }
        public function jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_1(dynamic $testInputInterface): this {
            $this->jinit_GameInputProcessor_0();
            $this->initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2();
            $this->testInputInterface = $testInputInterface;
            return $this;
        }
        public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
            $this->testInputInterface->down_0();
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 extends \org\allbinary\game\input\GameInputProcessor {
    public dynamic $testInputInterface = null;
    public static bool $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 = false;

    public static function jclinit(): void {
        if (self::$jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3) {
            return;
        }
        self::$jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 = true;
    }

    public function initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3(): this {
        return $this;
    }
        public function jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_1(dynamic $testInputInterface): this {
            $this->jinit_GameInputProcessor_0();
            $this->initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3();
            $this->testInputInterface = $testInputInterface;
            return $this;
        }
        public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
            $this->testInputInterface->left_0();
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 extends \org\allbinary\game\input\GameInputProcessor {
    public dynamic $testInputInterface = null;
    public static bool $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 = false;

    public static function jclinit(): void {
        if (self::$jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4) {
            return;
        }
        self::$jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 = true;
    }

    public function initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4(): this {
        return $this;
    }
        public function jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_1(dynamic $testInputInterface): this {
            $this->jinit_GameInputProcessor_0();
            $this->initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4();
            $this->testInputInterface = $testInputInterface;
            return $this;
        }
        public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
            $this->testInputInterface->right_0();
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 extends \org\allbinary\game\input\GameInputProcessor {
    public dynamic $testInputInterface = null;
    public static bool $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 = false;

    public static function jclinit(): void {
        if (self::$jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5) {
            return;
        }
        self::$jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 = true;
    }

    public function initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5(): this {
        return $this;
    }
        public function jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_1(dynamic $testInputInterface): this {
            $this->jinit_GameInputProcessor_0();
            $this->initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5();
            $this->testInputInterface = $testInputInterface;
            return $this;
        }
        public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
            $this->testInputInterface->strafeLeft_0();
        }
}

class TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 extends \org\allbinary\game\input\GameInputProcessor {
    public dynamic $testInputInterface = null;
    public static bool $jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 = false;

    public static function jclinit(): void {
        if (self::$jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6) {
            return;
        }
        self::$jci_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 = true;
    }

    public function initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6(): this {
        return $this;
    }
        public function jinit_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_1(dynamic $testInputInterface): this {
            $this->jinit_GameInputProcessor_0();
            $this->initFields_TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6();
            $this->testInputInterface = $testInputInterface;
            return $this;
        }
        public function processEvent_2(dynamic $allbinaryLayerManager, dynamic $gameKeyEvent): void {
            $this->testInputInterface->strafeRight_0();
        }
}

<<__DynamicallyCallable>>
function jclinit_TestingInputSingleton(): void {
    \org\allbinary\game\input\TestingInputSingleton::jclinit();
    \org\allbinary\game\input\TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1::jclinit();
    \org\allbinary\game\input\TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2::jclinit();
    \org\allbinary\game\input\TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3::jclinit();
    \org\allbinary\game\input\TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4::jclinit();
    \org\allbinary\game\input\TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5::jclinit();
    \org\allbinary\game\input\TestingInputSingleton_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6::jclinit();
}

