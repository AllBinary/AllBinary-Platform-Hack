// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\game;

class HitPointGameObject extends \org\allbinary\input\automation\module\game\MeteredGameObject implements \org\allbinary\input\automation\module\game\HitPointGameObjectInterface {
    public bool $damaged = false;
    public bool $closeDeath = false;
    public dynamic $HP_LABEL = null;
    public dynamic $IS_DAMAGED_LABEL = null;
    public dynamic $IS_CLOSE_DEATH_LABEL = null;
    public static bool $jci_HitPointGameObject = false;

    public static function jclinit(): void {
        if (self::$jci_HitPointGameObject) {
            return;
        }
        self::$jci_HitPointGameObject = true;
    }

    public function initFields_HitPointGameObject(): this {
        $this->damaged = false;
        $this->closeDeath = false;
        $this->HP_LABEL = 'HP: ';
        $this->IS_DAMAGED_LABEL = 'isDamaged: ';
        $this->IS_CLOSE_DEATH_LABEL = 'isCloseDeath: ';
        return $this;
    }
    public function jinit_HitPointGameObject_4(dynamic $bufferedImage, dynamic $minX, dynamic $maxX, dynamic $y): this {
        $this->jinit_MeteredGameObject_4($bufferedImage, $minX, $maxX, $y);
        $this->initFields_HitPointGameObject();
        if ((\JV::doubleValue_0($this->getRatios_0()->a[\JR::i32(\JR::alen($bufferedImage) - 1)]) < ((float) (\JR::f32(1.0))))) {
            $this->setDamaged_1(true);
        } else {
            $this->setDamaged_1(false);
        }
        if ((\JV::doubleValue_0($this->getRatios_0()->a[\JR::i32(\JR::alen($bufferedImage) - 1)]) > ((float) (\JR::f32(0.25))))) {
            $this->closeDeath = false;
        } else {
            $this->closeDeath = true;
        }
        return $this;
    }
    public function isMoreThan_1(num $aFloat): bool {
        if ((\JV::doubleValue_0($this->getRatios_0()->a[\JR::i32(\JR::alen($this->getRatios_0()) - 1)]) > ((float) ($aFloat)))) {
            return true;
        } else {
            return false;
        }
    }
    public function isCloseDeath_0(): bool {
        return $this->closeDeath;
    }
    public function setCloseDeath_1(bool $closeDeath): void {
        $this->closeDeath = $closeDeath;
    }
    public function isDamaged_0(): bool {
        return $this->damaged;
    }
    public function setDamaged_1(bool $damaged): void {
        $this->damaged = $damaged;
    }
    public function toString_0(): dynamic {
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->HP_LABEL);
        $stringBuffer->append_1(parent::toString_0());
        $stringBuffer->append_1($commonSeps->NEW_LINE);
        $stringBuffer->append_1($this->IS_DAMAGED_LABEL);
        $stringBuffer->appendboolean_1($this->isDamaged_0());
        $stringBuffer->append_1($commonSeps->NEW_LINE);
        $stringBuffer->append_1($this->IS_CLOSE_DEATH_LABEL);
        $stringBuffer->appendboolean_1($this->isCloseDeath_0());
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_HitPointGameObject(): void {
    \org\allbinary\input\automation\module\game\HitPointGameObject::jclinit();
}

