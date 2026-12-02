// Generated Code Do Not Modify
namespace org\allbinary\game\layer\special;

class CollidableDestroyableDamageableLayer extends \org\allbinary\game\layer\CollidableCompositeLayer implements \org\allbinary\game\combat\destroy\DestroyableInterface, \org\allbinary\game\combat\damage\DamageableInterface, \org\allbinary\game\layer\pickup\PickupCompositeInterface, \org\allbinary\game\layer\special\SpecialGameInputInterface {
    public dynamic $groupInterface = null;
    public bool $readyForExplosion = false;
    public int $initWidth = 0;
    public int $initHeight = 0;
    public int $initX = 0;
    public int $initY = 0;
    public int $initZ = 0;
    public dynamic $partInterfaceArrayP = null;
    public dynamic $pickupBehavior = null;
    public dynamic $allBinaryGameLayerManagerP = null;
    public bool $isDraggable = false;
    public bool $isDragged = false;
    public bool $isDropped = false;
    public static bool $jci_CollidableDestroyableDamageableLayer = false;
    public static dynamic $NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = null;
    public static dynamic $READYFOREXPLOSION = 'ReadyForExplosion: ';

    public static function jclinit(): void {
        if (self::$jci_CollidableDestroyableDamageableLayer) {
            return;
        }
        self::$jci_CollidableDestroyableDamageableLayer = true;
        self::$NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_CollidableDestroyableDamageableLayer(): this {
        $this->partInterfaceArrayP = \org\allbinary\game\part\PartInterfaceUtil::getZeroArray_0();
        $this->allBinaryGameLayerManagerP = \org\allbinary\game\layer\AllBinaryGameLayerManager::getNullInstance_0();
        $this->isDraggable = false;
        $this->isDragged = false;
        $this->isDropped = false;
        return $this;
    }
    public static function getNullInstance_0(): dynamic {
        if ((\JR::same(self::$NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = (new \org\allbinary\game\layer\special\CollidableDestroyableDamageableLayer())->jinit_CollidableDestroyableDamageableLayer_4(\org\allbinary\game\identification\BasicGroupFactory::getInstance_0()->NONE_ARRAY, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\graphics\RectangleFactory::$SINGLETON, \org\allbinary\view\ViewPositionBase::$NULL_VIEW_POSITION);
        }
        return self::$NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER;
    }
    public function jinit_CollidableDestroyableDamageableLayer_4(dynamic $groupInterface, dynamic $name, dynamic $layerInfo, dynamic $viewPosition): this {
        $this->jinit_CollidableCompositeLayer_4($name, $layerInfo, $viewPosition, \org\allbinary\game\collision\CollidableNeverCollideBehaviorFactory::getInstance_0());
        $this->initFields_CollidableDestroyableDamageableLayer();
        $this->initWidth = $layerInfo->getWidth_0();
        $this->initHeight = $layerInfo->getHeight_0();
        $this->groupInterface = $groupInterface;
        $this->pickupBehavior = \org\allbinary\game\layer\pickup\PickupBehavior::getNullInstance_0();
        return $this;
    }
    public function initPosition_0(): void {
        $this->setPosition_3($this->initX, $this->initY, $this->initZ);
    }
    public function initPositionXYZ_3(int $x, int $y, int $z): void {
        $this->initX = $x;
        $this->initY = $y;
        $this->initZ = $z;
    }
    public function paint_1(dynamic $graphics): void {
        parent::paint_1($graphics);
    }
    public function damage_2(int $damage, int $damageType): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function getDamage_1(int $damageType): int {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function isDestroyed_0(): bool {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function getGroupInterface_0(): dynamic {
        return $this->groupInterface;
    }
    public function setGroupInterface_1(dynamic $teamInterface): void {
        $this->groupInterface = $teamInterface;
    }
    public function setAllBinaryGameLayerManager_1(dynamic $allBinaryGameLayerManager): void {
        $this->allBinaryGameLayerManagerP = $allBinaryGameLayerManager;
        if (($this->allBinaryGameLayerManagerP === null)) {
            throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
        }
    }
    public function isReadyForExplosion_0(): bool {
        return $this->readyForExplosion;
    }
    public function setReadyForExplosion_1(bool $isReadyForExplosion): void {
        $this->readyForExplosion = $isReadyForExplosion;
    }
    public function getInitWidth_0(): int {
        return $this->initWidth;
    }
    public function getInitHeight_0(): int {
        return $this->initHeight;
    }
    public function getInitX_0(): int {
        return $this->initX;
    }
    public function getInitY_0(): int {
        return $this->initY;
    }
    public function up_0(): void {
    }
    public function down_0(): void {
    }
    public function right_0(): void {
    }
    public function left_0(): void {
    }
    public function strafeLeft_0(): void {
    }
    public function strafeRight_0(): void {
    }
    public function fire_2(dynamic $layerManager, dynamic $gameKeyEvent): void {
    }
    public function special1_2(dynamic $layerManager, dynamic $gameKeyEvent): void {
    }
    public function special2_2(dynamic $layerManager, dynamic $gameKeyEvent): void {
    }
    public function special3_2(dynamic $layerManager, dynamic $gameKeyEvent): void {
    }
    public function special4_2(dynamic $layerManager, dynamic $gameKeyEvent): void {
    }
    public function special5_2(dynamic $layerManager, dynamic $gameKeyEvent): void {
    }
    public function upAnalog_1(int $yAnalogValue): void {
    }
    public function downAnalog_1(int $yAnalogValue): void {
    }
    public function rightAnalog_1(int $xAnalogValue): void {
    }
    public function leftAnalog_1(int $xAnalogValue): void {
    }
    public function rightTrigger_3(dynamic $layerManager, dynamic $gameKeyEvent, int $xAnalogValue): void {
    }
    public function leftTrigger_3(dynamic $layerManager, dynamic $gameKeyEvent, int $xAnalogValue): void {
    }
    public function onDestroyed_1(dynamic $destroyedEvent): void {
    }
    public function getPickupBehavior_0(): dynamic {
        return $this->pickupBehavior;
    }
    public function setPickupBehavior_1(dynamic $pickupBehavior): void {
        $this->pickupBehavior = $pickupBehavior;
    }
    public function addPart_1(dynamic $pickedUpLayerInterfaceFactoryInterface): void {
    }
    public function setPartInterfaceArray_1(dynamic $partInterfaceArray): void {
        $this->partInterfaceArrayP = $partInterfaceArray;
    }
    public function getPartInterfaceArray_0(): dynamic {
        return $this->partInterfaceArrayP;
    }
    public function toStringAppend_1(dynamic $stringBuffer): void {
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $positionStrings = \org\allbinary\math\PositionStrings::getInstance_0();
        parent::toStringAppend_1($stringBuffer);
        $stringBuffer->append_1($commonSeps->NEW_LINE);
        $groupInterfaceArray = $this->getGroupInterface_0();
        $size = \JR::alen($groupInterfaceArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $stringBuffer->append_1(\JV::toString_0($groupInterfaceArray->a[$index]));
            $stringBuffer->append_1($commonSeps->COMMA);
        }
        $pickupBehavior = $this->getPickupBehavior_0();
        if (($pickupBehavior !== null)) {
            $stringBuffer->append_1($commonSeps->NEW_LINE);
            $stringBuffer->append_1($pickupBehavior->toString_0());
        }
        $stringBuffer->append_1($commonSeps->NEW_LINE);
        $stringBuffer->append_1(self::$READYFOREXPLOSION);
        $stringBuffer->appendboolean_1($this->readyForExplosion);
        $stringBuffer->append_1($commonSeps->NEW_LINE);
        $stringBuffer->append_1($this->commonStrings->INIT);
        $stringBuffer->append_1($commonSeps->SPACE);
        $stringBuffer->append_1($positionStrings->X_LABEL);
        $stringBuffer->appendint_1($this->initX);
        $stringBuffer->append_1($positionStrings->Y_LABEL);
        $stringBuffer->appendint_1($this->initX);
        $stringBuffer->append_1($positionStrings->Z_LABEL);
        $stringBuffer->appendint_1($this->initZ);
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $this->toStringAppend_1($stringBuffer);
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_CollidableDestroyableDamageableLayer(): void {
    \org\allbinary\game\layer\special\CollidableDestroyableDamageableLayer::jclinit();
}

