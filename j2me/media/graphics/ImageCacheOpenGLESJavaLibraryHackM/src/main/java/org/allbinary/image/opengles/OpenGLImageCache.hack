// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLImageCache extends \org\allbinary\image\ImageCache {
    public dynamic $imageCache = null;
    public dynamic $preResourceImageUtil = null;
    public dynamic $gl = null;
    public dynamic $lock = null;
    public dynamic $list = null;
    public dynamic $renderer = null;
    public static bool $jci_OpenGLImageCache = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLImageCache) {
            return;
        }
        self::$jci_OpenGLImageCache = true;
    }

    public function initFields_OpenGLImageCache(): this {
        $this->imageCache = \org\allbinary\image\ImageCacheFactory::getInstance_0();
        $this->preResourceImageUtil = \org\allbinary\image\PreResourceImageUtil::getInstance_0();
        $this->gl = \org\allbinary\device\NullGL10::$NULL_GL10;
        $this->lock = (new \org\allbinary\thread\SynchObject())->jinit_SynchObject_0();
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->renderer = (new \org\allbinary\graphics\opengles\renderer\AllBinaryRendererBase3())->jinit_AllBinaryRendererBase3_0();
        return $this;
    }
    public function jinit_OpenGLImageCache_0(): this {
        $this->jinit_ImageCache_0();
        $this->initFields_OpenGLImageCache();
        return $this;
    }
    public function addListener_1(dynamic $renderer): void {
        $this->renderer = $renderer;
    }
    public function update_1(dynamic $gl): void {
        $this->gl = $gl;
        {
            $index = \JR::i32($this->list->size_0() - 1);
            for (; ($index >= 0); $index = \JR::i32($index - 1)) {
                $openGLESImage = ($this->list->objectArray->a[$index]);
                if ((!\JR::same($openGLESImage, \org\allbinary\image\opengles\OpenGLESImage::$NULL_OPENGL_IMAGE))) {
                    $openGLESImage->set_1($gl);
                }
            }
        }
    }
    public function createImage_3(dynamic $caller, int $width, int $height): dynamic {
        $textureSize = $width;
        if (($height > $width)) {
            $textureSize = $height;
        }
        while (((\JR::irem($textureSize, 4)) != 0)) {
            $textureSize = \JR::i32($textureSize + 1);
        }
        $width = $textureSize;
        $height = $textureSize;
        $image2 = $this->imageCache->get_3($caller, $width, $height);
        $image = $this->preResourceImageUtil->encapsulate_1($image2);
        {
            if ((!\JR::same($image, \javax\microedition\lcdui\NullImage::$NULL_IMAGE))) {
                $this->list->add_1($image);
            }
        }
        return $image;
    }
    public function createImageFromInputStream_2(dynamic $key, dynamic $inputStream): dynamic {
        $cachedImage = $this->imageCache->getWithKey_1($key);
        $image = $this->preResourceImageUtil->encapsulate_1($cachedImage);
        {
            if ((!\JR::same($image, \javax\microedition\lcdui\NullImage::$NULL_IMAGE))) {
                $this->list->add_1($image);
            }
        }
        return $image;
    }
    public function getGlP_0(): dynamic {
        return $this->gl;
    }
    public function init_1(dynamic $image): void {
        try {
            {
                if ($this->list->contains_1($image)) {
                    throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
                }
                $this->list->add_1($image);
            }
            $this->renderer->add_1($image);
        } catch (\Throwable $jxN78749) {
            $jcN78749 = \JR::caught($jxN78749);
            if (($jcN78749 is \java\lang\Exception)) {
                $e = $jcN78749;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->INIT, $e);
            } else {
                throw $jxN78749;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLImageCache(): void {
    \org\allbinary\image\opengles\OpenGLImageCache::jclinit();
}

