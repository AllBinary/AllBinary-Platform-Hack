// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class SpriteFactory extends \java\lang\Object_ implements \org\allbinary\game\layer\SpriteFactoryInterface {
    public dynamic $logUtil = null;
    public static bool $jci_SpriteFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SpriteFactory) {
            return;
        }
        self::$jci_SpriteFactory = true;
        self::$instance = (new \org\allbinary\game\layer\SpriteFactory())->jinit_SpriteFactory_0();
    }

    public function initFields_SpriteFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_SpriteFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SpriteFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function createSprite_3(dynamic $image, int $frameWidth, int $frameHeight): dynamic {
        return (new \javax\microedition\lcdui\game\Sprite())->jinit_Sprite_5($image, $frameWidth, $frameHeight, \JR::idiv($image->getWidth_0(), $frameWidth), \JR::idiv($image->getHeight_0(), $frameHeight));
    }
}

<<__DynamicallyCallable>>
function jclinit_SpriteFactory(): void {
    \org\allbinary\game\layer\SpriteFactory::jclinit();
}

