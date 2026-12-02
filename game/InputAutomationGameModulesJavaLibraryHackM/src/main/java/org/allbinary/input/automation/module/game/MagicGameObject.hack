// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\game;

class MagicGameObject extends \org\allbinary\input\automation\module\game\MeteredGameObject implements \org\allbinary\input\automation\module\game\MagicGameObjectInterface {
    public dynamic $MP_LABEL = null;
    public static bool $jci_MagicGameObject = false;

    public static function jclinit(): void {
        if (self::$jci_MagicGameObject) {
            return;
        }
        self::$jci_MagicGameObject = true;
    }

    public function initFields_MagicGameObject(): this {
        $this->MP_LABEL = 'MP:';
        return $this;
    }
    public function jinit_MagicGameObject_4(dynamic $bufferedImage, dynamic $minX, dynamic $maxX, dynamic $y): this {
        $this->jinit_MeteredGameObject_4($bufferedImage, $minX, $maxX, $y);
        $this->initFields_MagicGameObject();
        return $this;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->NEW_LINE);
        $stringBuffer->append_1($this->MP_LABEL);
        $stringBuffer->append_1(parent::toString_0());
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_MagicGameObject(): void {
    \org\allbinary\input\automation\module\game\MagicGameObject::jclinit();
}

