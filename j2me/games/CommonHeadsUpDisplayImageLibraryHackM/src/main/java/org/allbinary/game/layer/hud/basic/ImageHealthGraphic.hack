// Generated Code Do Not Modify
namespace org\allbinary\game\layer\hud\basic;

class ImageHealthGraphic extends \org\allbinary\game\layer\hud\basic\HealthGraphic {
    public dynamic $image = null;
    public static bool $jci_ImageHealthGraphic = false;

    public static function jclinit(): void {
        if (self::$jci_ImageHealthGraphic) {
            return;
        }
        self::$jci_ImageHealthGraphic = true;
    }

    public function initFields_ImageHealthGraphic(): this {
        return $this;
    }
    public function jinit_ImageHealthGraphic_4(dynamic $animationInterface, dynamic $healthInterface, int $location, int $direction): this {
        $this->jinit_HealthGraphic_4($animationInterface, $healthInterface, $location, $direction);
        $this->initFields_ImageHealthGraphic();
        $this->image = \JR::newArray($this->healthInterface->getMaxHealth_0(), null);
        $imageCacheFactory = \org\allbinary\image\ImageCacheFactory::getInstance_0();
        $numOfHealth = 0;
        for (; ($numOfHealth <= $this->max); $numOfHealth = \JR::i32($numOfHealth + 1)) {
            $this->image->a[$numOfHealth] = $imageCacheFactory->get_3($this, \JR::i32($numOfHealth + \JR::i32(1 * 10)), 10);
        }
        $numOfHealth = 0;
        for (; ($numOfHealth <= $this->max); $numOfHealth = \JR::i32($numOfHealth + 1)) {
            $index = 0;
            for (; ($index < $numOfHealth); $index = \JR::i32($index + 1)) {
                $this->animationInterface->paint_3($this->image->a[$numOfHealth]->getGraphics_0(), \JR::i32($numOfHealth * 10), 0);
            }
        }
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $graphics->drawImage_4($this->image->a[$this->max], $this->x, $this->y, \org\allbinary\graphics\Anchor::$TOP_LEFT);
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageHealthGraphic(): void {
    \org\allbinary\game\layer\hud\basic\ImageHealthGraphic::jclinit();
}

