// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class LazyImageRotationAnimation extends \org\allbinary\animation\RotationAnimation {
    public dynamic $logUtil = null;
    public int $layoutIndex = 0;
    public int $instanceId = 0;
    public dynamic $animationInterfaceFactoryInterface = null;
    public dynamic $NULL_INDEX_ANIMATION = null;
    public dynamic $animation = null;
    public dynamic $scaleProperties = null;
    public static bool $jci_LazyImageRotationAnimation = false;
    public static dynamic $SET_REAL_ANIMATION = 'setRealAnimation';

    public static function jclinit(): void {
        if (self::$jci_LazyImageRotationAnimation) {
            return;
        }
        self::$jci_LazyImageRotationAnimation = true;
    }

    public function initFields_LazyImageRotationAnimation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->scaleProperties = \org\allbinary\media\ScaleProperties::$instance;
        return $this;
    }
    public function jinit_LazyImageRotationAnimation_5(int $layoutIndex, int $instanceId, dynamic $scaleProperties, dynamic $animationInterfaceFactoryInterface, dynamic $animationBehavior): this {
        $this->jinit_RotationAnimation_3(\org\allbinary\math\AngleInfo::getInstance_1(\org\allbinary\math\AngleFactory::getInstance_0()->QUARTER_TOTAL_ANGLE), \org\allbinary\util\CircularIndexUtil::createInstance_1(4), $animationBehavior);
        $this->initFields_LazyImageRotationAnimation();
        $this->layoutIndex = $layoutIndex;
        $this->instanceId = $instanceId;
        $this->animationInterfaceFactoryInterface = $animationInterfaceFactoryInterface;
        $imageCache = \org\allbinary\image\ImageCacheFactory::getInstance_0();
        $imageCache->add_1($this);
        $this->scaleProperties = $scaleProperties;
        $this->NULL_INDEX_ANIMATION = \org\allbinary\animation\NullRotationAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
        
        $this->animation = ((dynamic $jlocal) ==> { $jlocal->animationBehavior = $animationBehavior; $jlocal->jouter = $this; return $jlocal; })((new \org\allbinary\animation\image\LazyImageRotationAnimation_ActualRotationAnimation())->jinit_LazyImageRotationAnimation_ActualRotationAnimation_1($this));
        return $this;
    }
    public function setRealAnimation_0(): void {
        try {
            $animation = $this->animation;
            $this->animationInterfaceFactoryInterface->setInitialScale_1($this->scaleProperties);
            $this->animation = $this->animationInterfaceFactoryInterface->getInstance_1($this->instanceId);
            $this->animation->setState_1($animation);
        } catch (\Throwable $jxN77305) {
            $jcN77305 = \JR::caught($jxN77305);
            if (($jcN77305 is \java\lang\Exception)) {
                $e = $jcN77305;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, self::$SET_REAL_ANIMATION, $e);
            } else {
                throw $jxN77305;
            }
        }
    }
    public function setScale_2(num $scaleX, num $scaleY): void {
        $this->animation->setScale_2($scaleX, $scaleY);
    }
    public function getAnimationBehavior_0(): dynamic {
        return $this->animation->getAnimationBehavior_0();
    }
    public function set_1(dynamic $gl): void {
        $this->animation->set_1($gl);
    }
    public function setAlpha_1(int $alpha): void {
        $this->animation->setAlpha_1($alpha);
    }
    public function setDx_1(int $dx): void {
        $this->animation->setDx_1($dx);
    }
    public function setDy_1(int $dy): void {
        $this->animation->setDy_1($dy);
    }
    public function setMaxScale_2(num $maxScaleX, num $maxScaleY): void {
        $this->animation->setMaxScale_2($maxScaleX, $maxScaleY);
    }
    public function nextRotation_0(): void {
        $rotationAnimation = ($this->animation);
        $rotationAnimation->nextRotation_0();
    }
    public function previousRotation_0(): void {
        $rotationAnimation = ($this->animation);
        $rotationAnimation->previousRotation_0();
    }
    public function nextRotationX_0(): void {
        $rotationAnimation = ($this->animation);
        $rotationAnimation->nextRotationX_0();
    }
    public function previousRotationX_0(): void {
        $rotationAnimation = ($this->animation);
        $rotationAnimation->previousRotationX_0();
    }
    public function nextRotationZ_0(): void {
        $rotationAnimation = ($this->animation);
        $rotationAnimation->nextRotationZ_0();
    }
    public function previousRotationZ_0(): void {
        $rotationAnimation = ($this->animation);
        $rotationAnimation->previousRotationZ_0();
    }
    public function changeBasicColor_1(dynamic $basicColor): void {
        $this->animation->changeBasicColor_1($basicColor);
    }
    public function getBasicColorP_0(): dynamic {
        return $this->animation->getBasicColorP_0();
    }
    public function getChangeBasicColor_0(): dynamic {
        return $this->animation->getChangeBasicColor_0();
    }
    public function getChangeColor_0(): int {
        return $this->animation->getChangeColor_0();
    }
    public function getColor_0(): int {
        return $this->animation->getColor_0();
    }
    public function getDx_0(): int {
        return $this->animation->getDx_0();
    }
    public function getDy_0(): int {
        return $this->animation->getDy_0();
    }
    public function isThreed_0(): bool {
        return $this->animation->isThreed_0();
    }
    public function nextFrame_0(): void {
        $this->animation->nextFrame_0();
    }
    public function reset_0(): void {
        $this->animation->reset_0();
    }
    public function setFrame_1(int $index): void {
        $this->animation->setFrame_1($index);
    }
    public function getFrame_0(): int {
        return $this->animation->getFrame_0();
    }
    public function getAnimationSize_0(): int {
        return $this->animation->getAnimationSize_0();
    }
    public function getSize_0(): int {
        return $this->animation->getSize_0();
    }
    public function previousFrame_0(): void {
        $this->animation->previousFrame_0();
    }
    public function isLastFrame_0(): bool {
        return $this->animation->isLastFrame_0();
    }
    public function setSequence_1(dynamic $sequence): void {
        $this->animation->setSequence_1($sequence);
    }
    public function getSequence_0(): dynamic {
        return $this->animation->getSequence_0();
    }
    public function getWidth_0(): int {
        return $this->animation->getWidth_0();
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        try {
            $this->animation->paintXY_3($graphics, $x, $y);
        } catch (\Throwable $jxN80337) {
            $jcN80337 = \JR::caught($jxN80337);
            if (($jcN80337 is \java\lang\Exception)) {
                $e = $jcN80337;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
            } else {
                throw $jxN80337;
            }
        }
    }
    public function paintThreedXYZ_4(dynamic $graphics, int $x, int $y, int $z): void {
        try {
            $this->animation->paintThreedXYZ_4($graphics, $x, $y, $z);
        } catch (\Throwable $jxN80608) {
            $jcN80608 = \JR::caught($jxN80608);
            if (($jcN80608 is \java\lang\Exception)) {
                $e = $jcN80608;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
            } else {
                throw $jxN80608;
            }
        }
    }
    public function toString_0(): dynamic {
        $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $image = $this->animationInterfaceFactoryInterface->getImage_0();
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(parent::toString_0())->append_1($commonSeps->SPACE)->append_1($image->getName_0())->append_1($commonSeps->SPACE)->appendint_1(\JR::d2i($image->getWidth_0()))->append_1($commonSeps->SPACE)->appendint_1($image->getHeight_0())->toString_0();
    }
}

class LazyImageRotationAnimation_ActualRotationAnimation extends \org\allbinary\animation\RotationAnimation {
    public dynamic $animationBehavior = null;
    public dynamic $jouter = null;
    public dynamic $lazyImageRotationAnimation = null;
    public int $index = 0;
    public static bool $jci_LazyImageRotationAnimation_ActualRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_LazyImageRotationAnimation_ActualRotationAnimation) {
            return;
        }
        self::$jci_LazyImageRotationAnimation_ActualRotationAnimation = true;
    }

    public function initFields_LazyImageRotationAnimation_ActualRotationAnimation(): this {
        return $this;
    }
            public function jinit_LazyImageRotationAnimation_ActualRotationAnimation_1(dynamic $lazyImageRotationAnimation): this {
                $this->jinit_RotationAnimation_3(\org\allbinary\math\AngleInfo::getInstance_1(\org\allbinary\math\AngleFactory::getInstance_0()->QUARTER_TOTAL_ANGLE), \org\allbinary\util\CircularIndexUtil::createInstance_1(4), $this->animationBehavior);
                $this->initFields_LazyImageRotationAnimation_ActualRotationAnimation();
                $this->lazyImageRotationAnimation = $lazyImageRotationAnimation;
                return $this;
            }
            public function setFrame_1(int $index): void {
                $this->index = $index;
            }
            public function getFrame_0(): int {
                return $this->index;
            }
            public function paintXY_3(dynamic $graphics, int $x, int $y): void {
                try {
                    \org\allbinary\image\ImageCacheFactory::getInstance_0()->insertFirst_1($this->jouter);
                    $this->lazyImageRotationAnimation->animation = $this->lazyImageRotationAnimation->NULL_INDEX_ANIMATION;
                } catch (\Throwable $jxN76354) {
                    $jcN76354 = \JR::caught($jxN76354);
                    if (($jcN76354 is \java\lang\Exception)) {
                        $e = $jcN76354;
                    $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
                    $logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
                    } else {
                        throw $jxN76354;
                    }
                }
            }
            public function paintThreedXYZ_4(dynamic $graphics, int $x, int $y, int $z): void {
                try {
                    \org\allbinary\image\ImageCacheFactory::getInstance_0()->insertFirst_1($this->jouter);
                    $this->lazyImageRotationAnimation->animation = $this->lazyImageRotationAnimation->NULL_INDEX_ANIMATION;
                } catch (\Throwable $jxN76708) {
                    $jcN76708 = \JR::caught($jxN76708);
                    if (($jcN76708 is \java\lang\Exception)) {
                        $e = $jcN76708;
                    $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
                    $logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
                    } else {
                        throw $jxN76708;
                    }
                }
            }
}

<<__DynamicallyCallable>>
function jclinit_LazyImageRotationAnimation(): void {
    \org\allbinary\animation\image\LazyImageRotationAnimation::jclinit();
    \org\allbinary\animation\image\LazyImageRotationAnimation_ActualRotationAnimation::jclinit();
}

