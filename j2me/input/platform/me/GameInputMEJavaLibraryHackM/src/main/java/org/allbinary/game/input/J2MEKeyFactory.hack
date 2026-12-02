// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class J2MEKeyFactory extends \java\lang\Object_ {
    public dynamic $gameKeyFactory = null;
    public static bool $jci_J2MEKeyFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_J2MEKeyFactory) {
            return;
        }
        self::$jci_J2MEKeyFactory = true;
        self::$instance = (new \org\allbinary\game\input\J2MEKeyFactory())->jinit_J2MEKeyFactory_0();
    }

    public function initFields_J2MEKeyFactory(): this {
        $this->gameKeyFactory = \org\allbinary\game\input\GameKeyFactory::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_J2MEKeyFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_J2MEKeyFactory();
        return $this;
    }
    public function init_0(): void {
        $gameKeyArray = \JR::arr(vec[$this->gameKeyFactory->DOWN, $this->gameKeyFactory->FIRE, $this->gameKeyFactory->GAME_A, $this->gameKeyFactory->GAME_B, $this->gameKeyFactory->GAME_C, $this->gameKeyFactory->GAME_D, $this->gameKeyFactory->KEY_NUM0, $this->gameKeyFactory->KEY_NUM1, $this->gameKeyFactory->KEY_NUM2, $this->gameKeyFactory->KEY_NUM3, $this->gameKeyFactory->KEY_NUM4, $this->gameKeyFactory->KEY_NUM5, $this->gameKeyFactory->KEY_NUM6, $this->gameKeyFactory->KEY_NUM7, $this->gameKeyFactory->KEY_NUM8, $this->gameKeyFactory->KEY_NUM9, $this->gameKeyFactory->KEY_POUND, $this->gameKeyFactory->KEY_STAR, $this->gameKeyFactory->LEFT, $this->gameKeyFactory->LEVEL_DOWN, $this->gameKeyFactory->LEVEL_UP, $this->gameKeyFactory->NONE, $this->gameKeyFactory->RIGHT, $this->gameKeyFactory->UP]);
        $inputFactory = \org\allbinary\game\input\InputFactory::getInstance_0();
        $index = \JR::alen($gameKeyArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $inputFactory->add_2($gameKeyArray->a[$index]->getId_0(), $gameKeyArray->a[$index]);
        }
    }
    public function isSubmission_1(dynamic $input): bool {
        if ((\JR::same($input, $this->gameKeyFactory->FIRE))) {
            return true;
        }
        return false;
    }
    public function isDelete_1(dynamic $input): bool {
        if ((\JR::same($input, $this->gameKeyFactory->GAME_D))) {
            return true;
        }
        return false;
    }
    public function isBackSpace_1(dynamic $input): bool {
        return false;
    }
    public function isUp_1(dynamic $input): bool {
        if ((\JR::same($input, $this->gameKeyFactory->UP))) {
            return true;
        }
        return false;
    }
    public function isDown_1(dynamic $input): bool {
        if ((\JR::same($input, $this->gameKeyFactory->DOWN))) {
            return true;
        }
        return false;
    }
    public function isLeft_1(dynamic $input): bool {
        if ((\JR::same($input, $this->gameKeyFactory->LEFT))) {
            return true;
        }
        return false;
    }
    public function isRight_1(dynamic $input): bool {
        if ((\JR::same($input, $this->gameKeyFactory->RIGHT))) {
            return true;
        }
        return false;
    }
    public function isEnter_1(dynamic $input): bool {
        if ((\JR::same($input, $this->gameKeyFactory->FIRE))) {
            return true;
        }
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_J2MEKeyFactory(): void {
    \org\allbinary\game\input\J2MEKeyFactory::jclinit();
}

