// Generated Code Do Not Modify
namespace org\allbinary\opengles;

class JOGL10 extends \java\lang\Object_ implements \javax\microedition\khronos\opengles\GL10 {
    public dynamic $RED = null;
    public dynamic $GREEN = null;
    public dynamic $BLUE = null;
    public dynamic $ALPHA = null;
    public dynamic $PNAME = null;
    public dynamic $_PNAME = null;
    public dynamic $PARAM = null;
    public dynamic $PARAMS = null;
    public dynamic $LIGHT = null;
    public dynamic $FACE = null;
    public dynamic $TARGET = null;
    public dynamic $gl10 = null;
    public dynamic $glu = null;
    public int $GL_LINE = 0;
    public int $GL_QUAD_STRIP = 0;
    public static bool $jci_JOGL10 = false;

    public static function jclinit(): void {
        if (self::$jci_JOGL10) {
            return;
        }
        self::$jci_JOGL10 = true;
    }

    public function initFields_JOGL10(): this {
        $this->RED = 'red: ';
        $this->GREEN = ' green: ';
        $this->BLUE = ' blue: ';
        $this->ALPHA = ' alpha: ';
        $this->PNAME = 'pname: ';
        $this->_PNAME = ' pname: ';
        $this->PARAM = ' param: ';
        $this->PARAMS = ' params: ';
        $this->LIGHT = 'light: ';
        $this->FACE = 'face: ';
        $this->TARGET = 'target: ';
        return $this;
    }
    public function jinit_JOGL10_2(dynamic $gl, dynamic $gl2): this {
        $this->jinit_Object_0();
        $this->initFields_JOGL10();
        $this->gl10 = $gl2;
        $this->glu = \com\jogamp\opengl\glu\GLU::createGLU_1($this->gl10);
        $this->GL_LINE = \com\jogamp\opengl\GL2::$GL_LINE;
        $this->GL_QUAD_STRIP = \com\jogamp\opengl\GL2::$GL_QUAD_STRIP;
        return $this;
    }
    public function getJOGLGL_0(): dynamic {
        return $this->gl10;
    }
    public function glActiveTexture_1(int $texture): void {
        $this->gl10->glActiveTexture_1($texture);
    }
    public function glAlphaFunc_2(int $func, num $ref): void {
        $this->gl10->glAlphaFunc_2($func, $ref);
    }
    public function glBindTexture_2(int $target, int $texture): void {
        $this->gl10->glBindTexture_2($target, $texture);
    }
    public function glBlendFunc_2(int $sfactor, int $dfactor): void {
        $this->gl10->glBlendFunc_2($sfactor, $dfactor);
    }
    public function glClear_1(int $mask): void {
        $this->gl10->glClear_1($mask);
    }
    public function glClearColor_4(num $red, num $green, num $blue, num $alpha): void {
        $this->gl10->glClearColor_4($red, $green, $blue, $alpha);
    }
    public function glClearDepthf_1(num $depth): void {
        $this->gl10->glClearDepthf_1($depth);
    }
    public function glClearStencil_1(int $s): void {
        $this->gl10->glClearStencil_1($s);
    }
    public function glClientActiveTexture_1(int $texture): void {
        $this->gl10->glClientActiveTexture_1($texture);
    }
    public function glColor4f_4(num $red, num $green, num $blue, num $alpha): void {
        $this->gl10->glColor4f_4($red, $green, $blue, $alpha);
    }
    public function glColorMask_4(bool $red, bool $green, bool $blue, bool $alpha): void {
        $this->gl10->glColorMask_4($red, $green, $blue, $alpha);
    }
    public function glColorPointer_4(int $size, int $type, int $stride, dynamic $pointer): void {
        $this->gl10->glColorPointer_4($size, $type, $stride, $pointer);
    }
    public function glCompressedTexImage2D_8(int $target, int $level, int $internalformat, int $width, int $height, int $border, int $imageSize, dynamic $data): void {
        $this->gl10->glCompressedTexImage2D_8($target, $level, $internalformat, $width, $height, $border, $imageSize, $data);
    }
    public function glCompressedTexSubImage2D_9(int $target, int $level, int $xoffset, int $yoffset, int $width, int $height, int $format, int $imageSize, dynamic $data): void {
        $this->gl10->glCompressedTexSubImage2D_9($target, $level, $xoffset, $yoffset, $width, $height, $format, $imageSize, $data);
    }
    public function glCopyTexImage2D_8(int $target, int $level, int $internalformat, int $x, int $y, int $width, int $height, int $border): void {
        $this->gl10->glCopyTexImage2D_8($target, $level, $internalformat, $x, $y, $width, $height, $border);
    }
    public function glCopyTexSubImage2D_8(int $target, int $level, int $xoffset, int $yoffset, int $x, int $y, int $width, int $height): void {
        $this->gl10->glCopyTexSubImage2D_8($target, $level, $xoffset, $yoffset, $x, $y, $width, $height);
    }
    public function glCullFace_1(int $mode): void {
        $this->gl10->glCullFace_1($mode);
    }
    public function glDeleteTextures_3(int $n, dynamic $textures, int $offset): void {
        $this->gl10->glDeleteTextures_3($n, $textures, $offset);
    }
    public function glDeleteTextures_2(int $n, dynamic $textures): void {
        $this->gl10->glDeleteTextures_2($n, $textures);
    }
    public function glDepthFunc_1(int $func): void {
        $this->gl10->glDepthFunc_1($func);
    }
    public function glDepthMask_1(bool $flag): void {
        $this->gl10->glDepthMask_1($flag);
    }
    public function glDepthRangef_2(num $zNear, num $zFar): void {
        $this->gl10->glDepthRangef_2($zNear, $zFar);
    }
    public function glDisable_1(int $cap): void {
        $this->gl10->glDisable_1($cap);
    }
    public function glDisableClientState_1(int $array): void {
        $this->gl10->glDisableClientState_1($array);
    }
    public function glDrawArrays_3(int $mode, int $first, int $count): void {
        $this->gl10->glDrawArrays_3($mode, $first, $count);
    }
    public function glDrawElements_4(int $mode, int $count, int $type, dynamic $indices): void {
        $this->gl10->glDrawElements_4($mode, $count, $type, $indices);
    }
    public function glEnable_1(int $cap): void {
        $this->gl10->glEnable_1($cap);
    }
    public function glEnableClientState_1(int $array): void {
        $this->gl10->glEnableClientState_1($array);
    }
    public function glFinish_0(): void {
        $this->gl10->glFinish_0();
    }
    public function glFlush_0(): void {
        $this->gl10->glFlush_0();
    }
    public function glFogf_2(int $pname, num $param): void {
        $this->gl10->glFogf_2($pname, $param);
    }
    public function glFogfv_3(int $pname, dynamic $params, int $offset): void {
        $this->gl10->glFogfv_3($pname, $params, $offset);
    }
    public function glFogfv_2(int $pname, dynamic $params): void {
        $this->gl10->glFogfv_2($pname, $params);
    }
    public function glFrontFace_1(int $mode): void {
        $this->gl10->glFrontFace_1($mode);
    }
    public function glFrustumf_6(num $left, num $right, num $bottom, num $top, num $zNear, num $zFar): void {
        $this->gl10->glFrustumf_6($left, $right, $bottom, $top, $zNear, $zFar);
    }
    public function glGenTextures_3(int $n, dynamic $textures, int $offset): void {
        $this->gl10->glGenTextures_3($n, $textures, $offset);
    }
    public function glGenTextures_2(int $n, dynamic $textures): void {
        $this->gl10->glGenTextures_2($n, $textures);
    }
    public function glGetError_0(): int {
        return $this->gl10->glGetError_0();
    }
    public function glGetIntegerv_3(int $pname, dynamic $params, int $offset): void {
        $this->gl10->glGetIntegerv_3($pname, $params, $offset);
    }
    public function glGetIntegerv_2(int $pname, dynamic $params): void {
        $this->gl10->glGetIntegerv_2($pname, $params);
    }
    public function glGetString_1(int $name): dynamic {
        return $this->gl10->glGetString_1($name);
    }
    public function glHint_2(int $target, int $mode): void {
        $this->gl10->glHint_2($target, $mode);
    }
    public function glLightModelf_2(int $pname, num $param): void {
        $this->gl10->glLightModelf_2($pname, $param);
    }
    public function glLightModelfv_3(int $pname, dynamic $params, int $offset): void {
        $this->gl10->glLightModelfv_3($pname, $params, $offset);
    }
    public function glLightModelfv_2(int $pname, dynamic $params): void {
        $this->gl10->glLightModelfv_2($pname, $params);
    }
    public function glLightf_3(int $light, int $pname, num $param): void {
        $this->gl10->glLightf_3($light, $pname, $param);
    }
    public function glLightfv_4(int $light, int $pname, dynamic $params, int $offset): void {
        $this->gl10->glLightfv_4($light, $pname, $params, $offset);
    }
    public function glLightfv_3(int $light, int $pname, dynamic $params): void {
        $this->gl10->glLightfv_3($light, $pname, $params);
    }
    public function glLineWidth_1(num $width): void {
        $this->gl10->glLineWidth_1($width);
    }
    public function glLoadIdentity_0(): void {
        $this->gl10->glLoadIdentity_0();
    }
    public function glLoadMatrixf_2(dynamic $m, int $offset): void {
        $this->gl10->glLoadMatrixf_2($m, $offset);
    }
    public function glLoadMatrixf_1(dynamic $m): void {
        $this->gl10->glLoadMatrixf_1($m);
    }
    public function glLogicOp_1(int $opcode): void {
        $this->gl10->glLogicOp_1($opcode);
    }
    public function glMaterialf_3(int $face, int $pname, num $param): void {
        $this->gl10->glMaterialf_3($face, $pname, $param);
    }
    public function glMaterialfv_4(int $face, int $pname, dynamic $params, int $offset): void {
        $this->gl10->glMaterialfv_4($face, $pname, $params, $offset);
    }
    public function glMaterialfv_3(int $face, int $pname, dynamic $params): void {
        $this->gl10->glMaterialfv_3($face, $pname, $params);
    }
    public function glMatrixMode_1(int $mode): void {
        $this->gl10->glMatrixMode_1($mode);
    }
    public function glMultMatrixf_2(dynamic $m, int $offset): void {
        $this->gl10->glMultMatrixf_2($m, $offset);
    }
    public function glMultMatrixf_1(dynamic $m): void {
        $this->gl10->glMultMatrixf_1($m);
    }
    public function glMultiTexCoord4f_5(int $target, num $s, num $t, num $r, num $q): void {
        $this->gl10->glMultiTexCoord4f_5($target, $s, $t, $r, $q);
    }
    public function glNormal3f_3(num $nx, num $ny, num $nz): void {
        $this->gl10->glNormal3f_3($nx, $ny, $nz);
    }
    public function glNormalPointer_3(int $type, int $stride, dynamic $pointer): void {
        $this->gl10->glNormalPointer_3($type, $stride, $pointer);
    }
    public function glOrthof_6(num $left, num $right, num $bottom, num $top, num $zNear, num $zFar): void {
        $this->gl10->glOrthof_6($left, $right, $bottom, $top, $zNear, $zFar);
    }
    public function glPixelStorei_2(int $pname, int $param): void {
        $this->gl10->glPixelStorei_2($pname, $param);
    }
    public function glPointSize_1(num $size): void {
        $this->gl10->glPointSize_1($size);
    }
    public function glPolygonOffset_2(num $factor, num $units): void {
        $this->gl10->glPolygonOffset_2($factor, $units);
    }
    public function glPopMatrix_0(): void {
        $this->gl10->glPopMatrix_0();
    }
    public function glPushMatrix_0(): void {
        $this->gl10->glPushMatrix_0();
    }
    public function glReadPixels_7(int $x, int $y, int $width, int $height, int $format, int $type, dynamic $pixels): void {
        $this->gl10->glReadPixels_7($x, $y, $width, $height, $format, $type, $pixels);
    }
    public function glRotatef_4(num $angle, num $x, num $y, num $z): void {
        $this->gl10->glRotatef_4($angle, $x, $y, $z);
    }
    public function glRotatex_4(int $angle, int $x, int $y, int $z): void {
        $this->gl10->glRotatef_4($angle, $x, $y, $z);
    }
    public function glSampleCoverage_2(num $value, bool $invert): void {
        $this->gl10->glSampleCoverage_2($value, $invert);
    }
    public function glScalef_3(num $x, num $y, num $z): void {
        $this->gl10->glScalef_3($x, $y, $z);
    }
    public function glScalex_3(int $x, int $y, int $z): void {
        $this->gl10->glScalef_3($x, $y, $z);
    }
    public function glScissor_4(int $x, int $y, int $width, int $height): void {
        $this->gl10->glScissor_4($x, $y, $width, $height);
    }
    public function glShadeModel_1(int $mode): void {
        $this->gl10->glShadeModel_1($mode);
    }
    public function glStencilFunc_3(int $func, int $ref, int $mask): void {
        $this->gl10->glStencilFunc_3($func, $ref, $mask);
    }
    public function glStencilMask_1(int $mask): void {
        $this->gl10->glStencilMask_1($mask);
    }
    public function glStencilOp_3(int $fail, int $zfail, int $zpass): void {
        $this->gl10->glStencilOp_3($fail, $zfail, $zpass);
    }
    public function glTexCoordPointer_4(int $size, int $type, int $stride, dynamic $pointer): void {
        $this->gl10->glTexCoordPointer_4($size, $type, $stride, $pointer);
    }
    public function glTexEnvf_3(int $target, int $pname, num $param): void {
        $this->gl10->glTexEnvf_3($target, $pname, $param);
    }
    public function glTexEnvfv_4(int $target, int $pname, dynamic $params, int $offset): void {
        $this->gl10->glTexEnvfv_4($target, $pname, $params, $offset);
    }
    public function glTexEnvfv_3(int $target, int $pname, dynamic $params): void {
        $this->gl10->glTexEnvfv_3($target, $pname, $params);
    }
    public function glTexImage2D_9(int $target, int $level, int $internalformat, int $width, int $height, int $border, int $format, int $type, dynamic $pixels): void {
        $this->gl10->glTexImage2D_9($target, $level, $internalformat, $width, $height, $border, $format, $type, $pixels);
    }
    public function glTexParameterf_3(int $target, int $pname, num $param): void {
        $this->gl10->glTexParameterf_3($target, $pname, $param);
    }
    public function glTexParameteri_3(int $target, int $pname, int $param): void {
        $this->gl10->glTexParameteri_3($target, $pname, $param);
    }
    public function glTexSubImage2D_9(int $target, int $level, int $xoffset, int $yoffset, int $width, int $height, int $format, int $type, dynamic $pixels): void {
        $this->gl10->glTexSubImage2D_9($target, $level, $xoffset, $yoffset, $width, $height, $format, $type, $pixels);
    }
    public function glTranslatef_3(num $x, num $y, num $z): void {
        $this->gl10->glTranslatef_3($x, $y, $z);
    }
    public function glVertexPointer_4(int $size, int $type, int $stride, dynamic $pointer): void {
        $this->gl10->glVertexPointer_4($size, $type, $stride, $pointer);
    }
    public function glViewport_4(int $x, int $y, int $width, int $height): void {
        $this->gl10->glViewport_4($x, $y, $width, $height);
    }
    public function glBegin_1(int $i): void {
        $this->gl10->glBegin_1($i);
    }
    public function glEnd_0(): void {
        $this->gl10->glEnd_0();
    }
    public function glVertex3f_3(num $f, num $f2, num $f3): void {
        $this->gl10->glVertex3f_3($f, $f2, $f3);
    }
    public function glPolygonMode_2(int $i, int $i1): void {
        $this->gl10->glPolygonMode_2($i, $i1);
    }
}

<<__DynamicallyCallable>>
function jclinit_JOGL10(): void {
    \org\allbinary\opengles\JOGL10::jclinit();
}

