// Generated Code Do Not Modify
namespace org\allbinary\animation\resource;

class BaseResourceAnimationInterfaceFactoryInterfaceFactory extends \java\lang\Object_ implements \org\allbinary\animation\resource\FeatureResourceAnimationInterfaceFactoryInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $hashtable = null;
    public dynamic $rectangleHashtable = null;
    public dynamic $rectangleArrayOfArraysHashtable = null;
    public dynamic $name = null;
    public bool $initialized = false;
    public static bool $jci_BaseResourceAnimationInterfaceFactoryInterfaceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BaseResourceAnimationInterfaceFactoryInterfaceFactory) {
            return;
        }
        self::$jci_BaseResourceAnimationInterfaceFactoryInterfaceFactory = true;
    }

    public function initFields_BaseResourceAnimationInterfaceFactoryInterfaceFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4(dynamic $name, dynamic $hashtable, dynamic $rectangleHashtable, dynamic $rectangleArrayHashtable): this {
        $this->jinit_Object_0();
        $this->initFields_BaseResourceAnimationInterfaceFactoryInterfaceFactory();
        $this->hashtable = $hashtable;
        $this->rectangleHashtable = $rectangleHashtable;
        $this->rectangleArrayOfArraysHashtable = $rectangleArrayHashtable;
        $this->name = $name;
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function init_1(int $level): void {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Available List of Animations: ')->append_1($this->hashtable->toString_0())->toString_0(), $this, $commonStrings->INIT);
        $this->setInitialized_1(true);
    }
    public function initImageCache_2(dynamic $imageCache, int $level): void {
    }
    public function add_2(dynamic $resource, dynamic $animationInterfaceFactoryInterface): void {
        if ($this->hashtable->containsKey_1($resource)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Resource Already Created: ')->append_1($resource)->toString_0()));
        }
        $this->hashtable->put_2($resource, $animationInterfaceFactoryInterface);
    }
    public function getBasicAnimationInterfaceFactoryInstance_1(dynamic $resource): dynamic {
        $basicAnimationInterfaceFactoryInterfaceCanBeNull = $this->hashtable->get_1($resource);
        if (($basicAnimationInterfaceFactoryInterfaceCanBeNull === null)) {
            return \org\allbinary\animation\NullAnimationFactory::$NULL_NOT_FOR_USE_ANIMATION_FACTORY;
        }
        return $basicAnimationInterfaceFactoryInterfaceCanBeNull;
    }
    public function getRectangle_1(dynamic $resource): dynamic {
        $rectangleCanBeNull = $this->rectangleHashtable->get_1($resource);
        if (($rectangleCanBeNull === null)) {
            return \org\allbinary\graphics\RectangleFactory::$SINGLETON;
        }
        return $rectangleCanBeNull;
    }
    public function addRectangle_2(dynamic $resource, dynamic $rectangle): void {
        $this->rectangleHashtable->put_2($resource, $rectangle);
    }
    public function getRectangleArrayOfArrays_1(dynamic $resource): dynamic {
        $valueCanBeNull = $this->rectangleArrayOfArraysHashtable->get_1($resource);
        if (($valueCanBeNull !== null)) {
            $rectangleArrayOfArrays = $valueCanBeNull;
            return $rectangleArrayOfArrays;
        } else {
            return \org\allbinary\graphics\RectangleFactory::$ARRAY_OF_ARRAYS;
        }
    }
    public function addRectangleArrayOfArrays_2(dynamic $resource, dynamic $rectangleArrayOfArrays): void {
        $this->rectangleArrayOfArraysHashtable->put_2($resource, $rectangleArrayOfArrays);
    }
    public function isFeature_0(): bool {
        return false;
    }
    public function isLoadingLevel_1(int $level): bool {
        $resourceLoadingLevelFactory = \org\allbinary\game\resource\ResourceLoadingLevelFactory::getInstance_0();
        if (($level == $resourceLoadingLevelFactory->LOAD_ALL->getLevel_0())) {
            return true;
        } else {
            return false;
        }
    }
    public function toString_0(): dynamic {
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\JR::getClass($this)->getName_0())->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SEMICOLON)->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE)->append_1($this->name)->toString_0();
    }
    public function getHashtable_0(): dynamic {
        return $this->hashtable;
    }
    public function getRectangleHashtable_0(): dynamic {
        return $this->rectangleHashtable;
    }
    public function getRectangleArrayOfArraysHashtable_0(): dynamic {
        return $this->rectangleArrayOfArraysHashtable;
    }
    public function setInitialized_1(bool $initialized): void {
        $this->initialized = $initialized;
    }
    public function isInitialized_0(): bool {
        return $this->initialized;
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory(): void {
    \org\allbinary\animation\resource\BaseResourceAnimationInterfaceFactoryInterfaceFactory::jclinit();
}

