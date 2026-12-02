// Generated Code Do Not Modify
namespace org\allbinary\image\opengles;

class OpenGLESGL11VBOImage extends \org\allbinary\image\opengles\OpenGLESImage {
    public dynamic $glUtil = null;
    public dynamic $textureVertexFloatBuffer = null;
    public dynamic $regionRectangleFloatArray = null;
    public dynamic $regionRectangleVertexFloatBuffer = null;
    public dynamic $regionTextureRectangleFloatArray = null;
    public dynamic $regionTextureVertexFloatBuffer = null;
    public static bool $jci_OpenGLESGL11VBOImage = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLESGL11VBOImage) {
            return;
        }
        self::$jci_OpenGLESGL11VBOImage = true;
    }

    public function initFields_OpenGLESGL11VBOImage(): this {
        $this->glUtil = \org\allbinary\opengles\GLUtil::getInstance_0();
        $this->textureVertexFloatBuffer = \java\nio\ByteBuffer::allocateDirect_1(\JR::i32(\JR::i32(4 * 4) * 2))->order_1(\java\nio\ByteOrder::nativeOrder_0())->asFloatBuffer_0();
        $this->regionRectangleFloatArray = \JR::arr(vec[\JR::f32(0.0), \JR::f32(0.0), \JR::f32(0.0), \JR::f32(0.0), \JR::f32(0.0), \JR::f32(0.0), \JR::f32(0.0), \JR::f32(0.0), \JR::f32(0.0), \JR::f32(0.0), \JR::f32(0.0), \JR::f32(0.0)]);
        $this->regionRectangleVertexFloatBuffer = \java\nio\ByteBuffer::allocateDirect_1(\JR::i32(\JR::i32(4 * 4) * 3))->order_1(\java\nio\ByteOrder::nativeOrder_0())->asFloatBuffer_0();
        $this->regionTextureRectangleFloatArray = \JR::newArray(8, 0.0);
        $this->regionTextureVertexFloatBuffer = \java\nio\ByteBuffer::allocateDirect_1(\JR::i32(\JR::i32(4 * 4) * 2))->order_1(\java\nio\ByteOrder::nativeOrder_0())->asFloatBuffer_0();
        return $this;
    }
    public function jinit_OpenGLESGL11VBOImage_3(dynamic $image, dynamic $bitmapFactory, dynamic $textureFactory): this {
        $this->jinit_OpenGLESImage_3($image, $bitmapFactory, $textureFactory);
        $this->initFields_OpenGLESGL11VBOImage();
        $this->initVertices_0();
        $this->regionRectangleVertexFloatBuffer->put_1(\java\nio\FloatBuffer::wrap_1($this->regionRectangleFloatArray));
        $this->regionTextureVertexFloatBuffer->put_1(\java\nio\FloatBuffer::wrap_1($this->regionTextureRectangleFloatArray));
        return $this;
    }
    public function initVertices_0(): void {
        $this->textureVertexFloatBuffer->put_1(\JR::f32(0.0));
        $this->textureVertexFloatBuffer->put_1(\JR::f32(1.0));
        $this->textureVertexFloatBuffer->put_1(\JR::f32(1.0));
        $this->textureVertexFloatBuffer->put_1(\JR::f32(1.0));
        $this->textureVertexFloatBuffer->put_1(\JR::f32(0.0));
        $this->textureVertexFloatBuffer->put_1(\JR::f32(0.0));
        $this->textureVertexFloatBuffer->put_1(\JR::f32(1.0));
        $this->textureVertexFloatBuffer->put_1(\JR::f32(0.0));
        $this->textureVertexFloatBuffer->rewind_0();
    }
    public function set_1(dynamic $gl): void {
        $gl10 = $gl;
        if (parent::initTexture_1($gl10)) {
            $this->textureFactory->load_6($gl10, \javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D, 0, $this, 0, true);
            $gl10->glDisable_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D);
            \org\allbinary\graphics\opengles\OpenGLLogUtil::getInstance_0()->logError_2($gl10, $this);
        }
    }
    public function drawRegion_9(dynamic $gl, int $viewHeight, num $x_src, num $y_src, num $width, num $height, int $x, int $y, int $z): void {
        $this->regionRectangleFloatArray->a[0] = \JR::f32($x);
        $this->regionRectangleFloatArray->a[7] = \JR::f32(\JR::i32($viewHeight - $y));
        $this->regionRectangleFloatArray->a[1] = \JR::f32($this->regionRectangleFloatArray->a[7] - $height);
        $this->regionRectangleFloatArray->a[3] = \JR::f32(\JR::f32($x) + $width);
        $this->regionRectangleFloatArray->a[4] = $this->regionRectangleFloatArray->a[1];
        $this->regionRectangleFloatArray->a[6] = \JR::f32($x);
        $this->regionRectangleFloatArray->a[9] = $this->regionRectangleFloatArray->a[3];
        $this->regionRectangleFloatArray->a[10] = $this->regionRectangleFloatArray->a[7];
        $this->regionTextureRectangleFloatArray->a[0] = \JR::f32(\JR::ddiv($x_src, \JR::f32($this->getWidth_0())));
        $this->regionTextureRectangleFloatArray->a[1] = \JR::f32(\JR::ddiv((\JR::f32($y_src + $height)), \JR::f32($this->getHeight_0())));
        $this->regionTextureRectangleFloatArray->a[2] = \JR::f32(\JR::ddiv((\JR::f32($x_src + $width)), \JR::f32($this->getWidth_0())));
        $this->regionTextureRectangleFloatArray->a[3] = $this->regionTextureRectangleFloatArray->a[1];
        $this->regionTextureRectangleFloatArray->a[4] = $this->regionTextureRectangleFloatArray->a[0];
        $this->regionTextureRectangleFloatArray->a[5] = \JR::f32(\JR::ddiv($y_src, \JR::f32($this->getHeight_0())));
        $this->regionTextureRectangleFloatArray->a[6] = $this->regionTextureRectangleFloatArray->a[2];
        $this->regionTextureRectangleFloatArray->a[7] = $this->regionTextureRectangleFloatArray->a[5];
        $this->glUtil->position_2($this->regionRectangleVertexFloatBuffer, 0);
        $gl->glVertexPointer_4(3, \javax\microedition\khronos\opengles\GL10_jstatics::$GL_FLOAT, 0, $this->regionRectangleVertexFloatBuffer);
        $gl->glEnableClientState_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_VERTEX_ARRAY);
        $gl->glEnable_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D);
        $gl->glBindTexture_2(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D, $this->openGLESImageProperties->textureID);
        $gl->glEnableClientState_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_COORD_ARRAY);
        $this->glUtil->position_2($this->regionTextureVertexFloatBuffer, 0);
        $gl->glTexCoordPointer_4(2, \javax\microedition\khronos\opengles\GL10_jstatics::$GL_FLOAT, 0, $this->regionTextureVertexFloatBuffer);
        $gl->glDrawArrays_3(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TRIANGLE_STRIP, 0, 4);
        $gl->glDisableClientState_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_VERTEX_ARRAY);
        $gl->glDisableClientState_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_COORD_ARRAY);
        $gl->glDisable_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D);
    }
    public function draw_4(dynamic $gl, int $x, int $y, int $z): void {
        $this->regionRectangleFloatArray->a[0] = \JR::f32($x);
        $this->regionRectangleFloatArray->a[7] = \JR::f32((\JR::i32(\org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0()->getLastHeight_0() - $y)));
        $this->regionRectangleFloatArray->a[1] = \JR::f32($this->regionRectangleFloatArray->a[7] - \JR::f32($this->getHeight_0()));
        $this->regionRectangleFloatArray->a[3] = \JR::f32((\JR::i32($x + $this->getWidth_0())));
        $this->regionRectangleFloatArray->a[4] = $this->regionRectangleFloatArray->a[1];
        $this->regionRectangleFloatArray->a[6] = \JR::f32($x);
        $this->regionRectangleFloatArray->a[9] = $this->regionRectangleFloatArray->a[3];
        $this->regionRectangleFloatArray->a[10] = $this->regionRectangleFloatArray->a[7];
        $this->glUtil->position_2($this->regionRectangleVertexFloatBuffer, 0);
        $gl->glVertexPointer_4(3, \javax\microedition\khronos\opengles\GL10_jstatics::$GL_FLOAT, 0, $this->regionRectangleVertexFloatBuffer);
        $gl->glEnableClientState_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_VERTEX_ARRAY);
        $gl->glEnable_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D);
        $gl->glBindTexture_2(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D, $this->openGLESImageProperties->textureID);
        $gl->glEnableClientState_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_COORD_ARRAY);
        $this->glUtil->position_2($this->textureVertexFloatBuffer, 0);
        $gl->glTexCoordPointer_4(2, \javax\microedition\khronos\opengles\GL10_jstatics::$GL_FLOAT, 0, $this->textureVertexFloatBuffer);
        $gl->glDrawArrays_3(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TRIANGLE_STRIP, 0, 4);
        $gl->glDisableClientState_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_VERTEX_ARRAY);
        $gl->glDisableClientState_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_COORD_ARRAY);
        $gl->glDisable_1(\javax\microedition\khronos\opengles\GL10_jstatics::$GL_TEXTURE_2D);
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLESGL11VBOImage(): void {
    \org\allbinary\image\opengles\OpenGLESGL11VBOImage::jclinit();
}

