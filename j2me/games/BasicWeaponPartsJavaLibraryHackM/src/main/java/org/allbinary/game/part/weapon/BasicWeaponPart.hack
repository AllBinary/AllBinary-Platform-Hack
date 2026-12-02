// Generated Code Do Not Modify
namespace org\allbinary\game\part\weapon;

class BasicWeaponPart extends \java\lang\Object_ implements \org\allbinary\game\part\PartInterface, \org\allbinary\game\part\weapon\SalvoInterface {
    public dynamic $animationInterface = null;
    public dynamic $ownerLayerInterface = null;
    public dynamic $weaponProperties = null;
    public dynamic $scoreableInterface = null;
    public dynamic $relativeRelationship = null;
    public static bool $jci_BasicWeaponPart = false;
    public static dynamic $NULL_BASIC_WEAPON_PART = null;

    public static function jclinit(): void {
        if (self::$jci_BasicWeaponPart) {
            return;
        }
        self::$jci_BasicWeaponPart = true;
        self::$NULL_BASIC_WEAPON_PART = \org\allbinary\game\part\weapon\BasicWeaponPart::createBasicWeaponPart_1(\org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0));
    }

    public function initFields_BasicWeaponPart(): this {
        $this->animationInterface = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
        $this->ownerLayerInterface = \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER;
        $this->weaponProperties = \org\allbinary\game\combat\weapon\WeaponProperties::$NULL_WEAPON_PROPERTIES;
        $this->scoreableInterface = \org\allbinary\game\score\NoScoreable::getInstance_0();
        $this->relativeRelationship = \org\allbinary\graphics\RelativeRelationship::$NULL_RELATIVE_RELATIONSHIP;
        return $this;
    }
    public static function createBasicWeaponPart_1(dynamic $animationInterface): dynamic {
        return (new \org\allbinary\game\part\weapon\BasicWeaponPart())->jinit_BasicWeaponPart_5($animationInterface, \org\allbinary\layer\AllBinaryLayer::$NULL_ALLBINARY_LAYER, \org\allbinary\game\combat\weapon\WeaponProperties::$NULL_WEAPON_PROPERTIES, \org\allbinary\game\score\NoScoreable::getInstance_0(), \org\allbinary\graphics\RelativeRelationship::$NULL_RELATIVE_RELATIONSHIP);
    }
    public function jinit_BasicWeaponPart_5(dynamic $animationInterface, dynamic $sourceLayerInterface, dynamic $weaponProperties, dynamic $scoreableInterface, dynamic $relativeRelationship): this {
        $this->jinit_Object_0();
        $this->initFields_BasicWeaponPart();
        $this->init_4($sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship);
        $this->setAnimationInterface_1($animationInterface);
        return $this;
    }
    public function init_4(dynamic $sourceLayerInterface, dynamic $weaponProperties, dynamic $scoreableInterface, dynamic $relativeRelationship): void {
        $this->setOwnerLayerInterface_1($sourceLayerInterface);
        $this->setWeaponProperties_1($weaponProperties);
        $this->scoreableInterface = $scoreableInterface;
        $this->relativeRelationship = $relativeRelationship;
    }
    public function process_3(dynamic $allbinaryLayerManager, int $angle, int $otherAngle): void {
        $this->processScore_5($allbinaryLayerManager, $angle, $otherAngle, $this->getWeaponProperties_0(), $this->scoreableInterface);
    }
    public function processScore_5(dynamic $allbinaryLayerManager, int $angle, int $otherAngle, dynamic $weaponProperties, dynamic $scoreableInterface): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(\org\allbinary\string\CommonStrings::getInstance_0()->NOT_IMPLEMENTED));
    }
    public function getOwnerLayerInterface_0(): dynamic {
        return $this->ownerLayerInterface;
    }
    public function setOwnerLayerInterface_1(dynamic $ownerLayerInterface): void {
        $this->ownerLayerInterface = $ownerLayerInterface;
    }
    public function getAnimationInterface_0(): dynamic {
        return $this->animationInterface;
    }
    public function setAnimationInterface_1(dynamic $animationInterface): void {
        $this->animationInterface = $animationInterface;
    }
    public function paint_1(dynamic $graphics): void {
        $viewPosition = $this->getOwnerLayerInterface_0()->getViewPosition_0();
        $viewX = $viewPosition->getX_0();
        $viewY = $viewPosition->getY_0();
        $this->animationInterface->paintXY_3($graphics, $viewX, $viewY);
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
    public function getWeaponProperties_0(): dynamic {
        return $this->weaponProperties;
    }
    public function setWeaponProperties_1(dynamic $weaponProperties): void {
        $this->weaponProperties = $weaponProperties;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicWeaponPart(): void {
    \org\allbinary\game\part\weapon\BasicWeaponPart::jclinit();
}

