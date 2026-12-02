// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory extends \org\allbinary\animation\resource\BaseResourceAnimationInterfaceFactoryInterfaceFactory {
    public static bool $jci_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory) {
            return;
        }
        self::$jci_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory = true;
    }

    public function initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory(): this {
        return $this;
    }
    public static function createFactory_0(): dynamic {
        return (new \org\allbinary\input\motion\button\TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory())->jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1('TouchButton Animations');
    }
    public function jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1(dynamic $name): this {
        $this->jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4($name, \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0(), \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0(), \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0());
        $this->initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory();
        return $this;
    }
    public function init_1(int $level): void {
        $this->initImageCache_2(\org\allbinary\image\ImageCacheFactory::getInstance_0(), $level);
    }
    public function initImageCache_2(dynamic $imageCache, int $level): void {
        if ($this->isInitialized_0()) {
            return;
        }
        parent::init_1($level);
    }
    public function isLoadingLevel_1(int $level): bool {
        $resourceLoadingLevelFactory = \org\allbinary\game\resource\ResourceLoadingLevelFactory::getInstance_0();
        if (($level == $resourceLoadingLevelFactory->LOAD_TOUCH->getLevel_0())) {
            return true;
        } else {
            return parent::isLoadingLevel_1($level);
        }
    }
    public function isFeature_0(): bool {
        if ((!\org\allbinary\game\configuration\feature\Features::getInstance_0()->isDefault_1(\org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0()->OPENGL))) {
            return true;
        } else {
            return false;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory(): void {
    \org\allbinary\input\motion\button\TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory::jclinit();
}

