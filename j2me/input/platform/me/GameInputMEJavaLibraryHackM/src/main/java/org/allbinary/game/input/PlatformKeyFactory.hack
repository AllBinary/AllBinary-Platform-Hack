// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class PlatformKeyFactory extends \java\lang\Object_ {
    public static bool $jci_PlatformKeyFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PlatformKeyFactory) {
            return;
        }
        self::$jci_PlatformKeyFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_PlatformKeyFactory(): this {
        return $this;
    }

    public function jinit_PlatformKeyFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PlatformKeyFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\input\PlatformKeyFactory())->jinit_PlatformKeyFactory_0();
        }
        return self::$instance;
    }
    public function getString_1(int $keyCode): dynamic {
        return \org\allbinary\game\input\J2MEGameKey::getString_1($keyCode);
    }
    public function isSubmission_1(dynamic $input): bool {
        return \org\allbinary\game\input\J2MEKeyFactory::getInstance_0()->isSubmission_1($input);
    }
    public function isDelete_1(dynamic $input): bool {
        return \org\allbinary\game\input\J2MEKeyFactory::getInstance_0()->isDelete_1($input);
    }
    public function isBackSpace_1(dynamic $input): bool {
        return \org\allbinary\game\input\J2MEKeyFactory::getInstance_0()->isBackSpace_1($input);
    }
    public function isLeft_1(dynamic $input): bool {
        return \org\allbinary\game\input\J2MEKeyFactory::getInstance_0()->isLeft_1($input);
    }
    public function isRight_1(dynamic $input): bool {
        return \org\allbinary\game\input\J2MEKeyFactory::getInstance_0()->isRight_1($input);
    }
    public function isUp_1(dynamic $input): bool {
        return \org\allbinary\game\input\J2MEKeyFactory::getInstance_0()->isUp_1($input);
    }
    public function isDown_1(dynamic $input): bool {
        return \org\allbinary\game\input\J2MEKeyFactory::getInstance_0()->isDown_1($input);
    }
    public function isEnter_1(dynamic $input): bool {
        return \org\allbinary\game\input\J2MEKeyFactory::getInstance_0()->isEnter_1($input);
    }
}

<<__DynamicallyCallable>>
function jclinit_PlatformKeyFactory(): void {
    \org\allbinary\game\input\PlatformKeyFactory::jclinit();
}

