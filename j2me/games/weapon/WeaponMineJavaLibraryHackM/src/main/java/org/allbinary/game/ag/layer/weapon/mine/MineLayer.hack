// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\weapon\mine;

class MineLayer extends \org\allbinary\game\layer\weapon\SimpleWeaponLayer {
    public dynamic $viewPositionEventHandler = null;
    public static bool $jci_MineLayer = false;
    public static dynamic $NAME = 'MineLayer';

    public static function jclinit(): void {
        if (self::$jci_MineLayer) {
            return;
        }
        self::$jci_MineLayer = true;
    }

    public function initFields_MineLayer(): this {
        $this->viewPositionEventHandler = \org\allbinary\view\event\ViewPositionEventHandler::getInstance_0();
        return $this;
    }
    public function jinit_MineLayer_1(dynamic $viewPosition): this {
        $this->jinit_SimpleWeaponLayer_8(self::$NAME, \org\allbinary\game\multiplayer\layer\RemoteInfo::$REMOTE_INFO, -1, \org\allbinary\physics\movement\NoMovementFactory::getInstance_0()->getMovmentInstance_0(), \org\allbinary\animation\FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance_0()->get_1(\org\allbinary\game\ag\layer\weapon\mine\MineWeaponResources::getInstance_0()->RESOURCE)->getInstance_1(0), \org\allbinary\game\layer\weapon\SimpleWeaponLayer::createDestroyed_0(), (new \org\allbinary\graphics\Rectangle())->jinit_Rectangle_3(\org\allbinary\graphics\PointFactory::getInstance_0()->ZERO_ZERO, 10, 10), $viewPosition);
        $this->initFields_MineLayer();
        return $this;
    }
    public function initXYZ_3(int $x, int $y, int $z): void {
        $this->setPosition_3(\JR::i32($x + 5), \JR::i32($y + 5), $z);
        $this->viewPositionEventHandler->addListener_1($this);
        \org\allbinary\media\audio\SecondaryPlayerQueueFactory::getInstance_0()->add_1(\org\allbinary\ag\weapon\media\audio\DropWeaponSound::getInstance_0());
    }
    public function damage_2(int $damage, int $damageType): void {
        $this->totalDamage = \JR::i32($this->getInitDamage_0() + 1);
    }
    public function getDamage_1(int $damageType): int {
        parent::getDamage_1($damageType);
        return $this->getInitDamage_0();
    }
    public function setDestroyed_1(bool $destroyed): void {
        parent::setDestroyed_1($destroyed);
        if ($this->isDestroyed_0()) {
            $this->viewPositionEventHandler->removeListener_1($this);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_MineLayer(): void {
    \org\allbinary\game\ag\layer\weapon\mine\MineLayer::jclinit();
}

