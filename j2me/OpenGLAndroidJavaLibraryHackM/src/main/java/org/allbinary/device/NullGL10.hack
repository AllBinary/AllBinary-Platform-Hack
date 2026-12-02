// Generated Code Do Not Modify
namespace org\allbinary\device;

class NullGL10 extends \java\lang\Object_ implements \javax\microedition\khronos\opengles\GL10 {
    public static bool $jci_NullGL10 = false;
    public static dynamic $NULL_GL10 = null;

    public static function jclinit(): void {
        if (self::$jci_NullGL10) {
            return;
        }
        self::$jci_NullGL10 = true;
        self::$NULL_GL10 = (new \org\allbinary\device\NullGL10())->jinit_NullGL10_0();
    }

    public function initFields_NullGL10(): this {
        return $this;
    }

    public function jinit_NullGL10_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullGL10();
        return $this;
    }
    public function glActiveTexture_1(int $texture): void {
        return;
    }
    public function glAlphaFunc_2(int $func, num $ref): void {
        return;
    }
    public function glAlphaFuncx_2(int $func, int $ref): void {
    }
    public function glBindTexture_2(int $target, int $texture): void {
        return;
    }
    public function glBlendFunc_2(int $sfactor, int $dfactor): void {
        return;
    }
    public function glClear_1(int $mask): void {
        return;
    }
    public function glClearColor_4(num $red, num $green, num $blue, num $alpha): void {
        return;
    }
    public function glClearColorx_4(int $red, int $green, int $blue, int $alpha): void {
    }
    public function glClearDepthf_1(num $depth): void {
        return;
    }
    public function glClearDepthx_1(int $depth): void {
    }
    public function glClearStencil_1(int $s): void {
        return;
    }
    public function glClientActiveTexture_1(int $texture): void {
        return;
    }
    public function glColor4f_4(num $red, num $green, num $blue, num $alpha): void {
        return;
    }
    public function glColor4x_4(int $red, int $green, int $blue, int $alpha): void {
    }
    public function glColorMask_4(bool $red, bool $green, bool $blue, bool $alpha): void {
        return;
    }
    public function glColorPointer_4(int $size, int $type, int $stride, dynamic $pointer): void {
        return;
    }
    public function glCompressedTexImage2D_8(int $target, int $level, int $internalformat, int $width, int $height, int $border, int $imageSize, dynamic $data): void {
        return;
    }
    public function glCompressedTexSubImage2D_9(int $target, int $level, int $xoffset, int $yoffset, int $width, int $height, int $format, int $imageSize, dynamic $data): void {
        return;
    }
    public function glCopyTexImage2D_8(int $target, int $level, int $internalformat, int $x, int $y, int $width, int $height, int $border): void {
        return;
    }
    public function glCopyTexSubImage2D_8(int $target, int $level, int $xoffset, int $yoffset, int $x, int $y, int $width, int $height): void {
        return;
    }
    public function glCullFace_1(int $mode): void {
        return;
    }
    public function glDeleteTextures_3(int $n, dynamic $textures, int $offset): void {
        return;
    }
    public function glDeleteTextures_2(int $n, dynamic $textures): void {
        return;
    }
    public function glDepthFunc_1(int $func): void {
        return;
    }
    public function glDepthMask_1(bool $flag): void {
        return;
    }
    public function glDepthRangef_2(num $zNear, num $zFar): void {
        return;
    }
    public function glDepthRangex_2(int $zNear, int $zFar): void {
    }
    public function glDisable_1(int $cap): void {
        return;
    }
    public function glDisableClientState_1(int $array): void {
        return;
    }
    public function glDrawArrays_3(int $mode, int $first, int $count): void {
        return;
    }
    public function glDrawElements_4(int $mode, int $count, int $type, dynamic $indices): void {
        return;
    }
    public function glEnable_1(int $cap): void {
        return;
    }
    public function glEnableClientState_1(int $array): void {
        return;
    }
    public function glFinish_0(): void {
        return;
    }
    public function glFlush_0(): void {
        return;
    }
    public function glFogf_2(int $pname, num $param): void {
        return;
    }
    public function glFogfv_3(int $pname, dynamic $params, int $offset): void {
        return;
    }
    public function glFogfv_2(int $pname, dynamic $params): void {
        return;
    }
    public function glFogx_2(int $pname, int $param): void {
    }
    public function glFogxv_3(int $pname, dynamic $params, int $offset): void {
    }
    public function glFogxv_2(int $pname, dynamic $params): void {
    }
    public function glFrontFace_1(int $mode): void {
        return;
    }
    public function glFrustumf_6(num $left, num $right, num $bottom, num $top, num $zNear, num $zFar): void {
        return;
    }
    public function glFrustumx_6(int $left, int $right, int $bottom, int $top, int $zNear, int $zFar): void {
    }
    public function glGenTextures_3(int $n, dynamic $textures, int $offset): void {
        return;
    }
    public function glGenTextures_2(int $n, dynamic $textures): void {
        return;
    }
    public function glGetError_0(): int {
        return 0;
    }
    public function glGetIntegerv_3(int $pname, dynamic $params, int $offset): void {
        return;
    }
    public function glGetIntegerv_2(int $pname, dynamic $params): void {
        return;
    }
    public function glGetString_1(int $name): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function glHint_2(int $target, int $mode): void {
        return;
    }
    public function glLightModelf_2(int $pname, num $param): void {
        return;
    }
    public function glLightModelfv_3(int $pname, dynamic $params, int $offset): void {
        return;
    }
    public function glLightModelfv_2(int $pname, dynamic $params): void {
        return;
    }
    public function glLightModelx_2(int $pname, int $param): void {
    }
    public function glLightModelxv_3(int $pname, dynamic $params, int $offset): void {
    }
    public function glLightModelxv_2(int $pname, dynamic $params): void {
    }
    public function glLightf_3(int $light, int $pname, num $param): void {
        return;
    }
    public function glLightfv_4(int $light, int $pname, dynamic $params, int $offset): void {
        return;
    }
    public function glLightfv_3(int $light, int $pname, dynamic $params): void {
        return;
    }
    public function glLightx_3(int $light, int $pname, int $param): void {
    }
    public function glLightxv_4(int $light, int $pname, dynamic $params, int $offset): void {
    }
    public function glLightxv_3(int $light, int $pname, dynamic $params): void {
    }
    public function glLineWidth_1(num $width): void {
        return;
    }
    public function glLineWidthx_1(int $width): void {
    }
    public function glLoadIdentity_0(): void {
        return;
    }
    public function glLoadMatrixf_2(dynamic $m, int $offset): void {
        return;
    }
    public function glLoadMatrixf_1(dynamic $m): void {
        return;
    }
    public function glLoadMatrixx_2(dynamic $m, int $offset): void {
    }
    public function glLoadMatrixx_1(dynamic $m): void {
    }
    public function glLogicOp_1(int $opcode): void {
        return;
    }
    public function glMaterialf_3(int $face, int $pname, num $param): void {
        return;
    }
    public function glMaterialfv_4(int $face, int $pname, dynamic $params, int $offset): void {
        return;
    }
    public function glMaterialfv_3(int $face, int $pname, dynamic $params): void {
        return;
    }
    public function glMaterialx_3(int $face, int $pname, int $param): void {
    }
    public function glMaterialxv_4(int $face, int $pname, dynamic $params, int $offset): void {
    }
    public function glMaterialxv_3(int $face, int $pname, dynamic $params): void {
    }
    public function glMatrixMode_1(int $mode): void {
        return;
    }
    public function glMultMatrixf_2(dynamic $m, int $offset): void {
        return;
    }
    public function glMultMatrixf_1(dynamic $m): void {
        return;
    }
    public function glMultMatrixx_2(dynamic $m, int $offset): void {
    }
    public function glMultMatrixx_1(dynamic $m): void {
    }
    public function glMultiTexCoord4f_5(int $target, num $s, num $t, num $r, num $q): void {
        return;
    }
    public function glMultiTexCoord4x_5(int $target, int $s, int $t, int $r, int $q): void {
    }
    public function glNormal3f_3(num $nx, num $ny, num $nz): void {
        return;
    }
    public function glNormal3x_3(int $nx, int $ny, int $nz): void {
    }
    public function glNormalPointer_3(int $type, int $stride, dynamic $pointer): void {
        return;
    }
    public function glOrthof_6(num $left, num $right, num $bottom, num $top, num $zNear, num $zFar): void {
        return;
    }
    public function glOrthox_6(int $left, int $right, int $bottom, int $top, int $zNear, int $zFar): void {
    }
    public function glPixelStorei_2(int $pname, int $param): void {
        return;
    }
    public function glPointSize_1(num $size): void {
        return;
    }
    public function glPointSizex_1(int $size): void {
    }
    public function glPolygonOffset_2(num $factor, num $units): void {
        return;
    }
    public function glPolygonOffsetx_2(int $factor, int $units): void {
    }
    public function glPopMatrix_0(): void {
        return;
    }
    public function glPushMatrix_0(): void {
        return;
    }
    public function glReadPixels_7(int $x, int $y, int $width, int $height, int $format, int $type, dynamic $pixels): void {
        return;
    }
    public function glRotatef_4(num $angle, num $x, num $y, num $z): void {
        return;
    }
    public function glRotatex_4(int $angle, int $x, int $y, int $z): void {
        return;
    }
    public function glSampleCoverage_2(num $value, bool $invert): void {
        return;
    }
    public function glSampleCoveragex_2(int $value, bool $invert): void {
    }
    public function glScalef_3(num $x, num $y, num $z): void {
        return;
    }
    public function glScalex_3(int $x, int $y, int $z): void {
        return;
    }
    public function glScissor_4(int $x, int $y, int $width, int $height): void {
        return;
    }
    public function glShadeModel_1(int $mode): void {
        return;
    }
    public function glStencilFunc_3(int $func, int $ref, int $mask): void {
        return;
    }
    public function glStencilMask_1(int $mask): void {
        return;
    }
    public function glStencilOp_3(int $fail, int $zfail, int $zpass): void {
        return;
    }
    public function glTexCoordPointer_4(int $size, int $type, int $stride, dynamic $pointer): void {
        return;
    }
    public function glTexEnvf_3(int $target, int $pname, num $param): void {
        return;
    }
    public function glTexEnvfv_4(int $target, int $pname, dynamic $params, int $offset): void {
        return;
    }
    public function glTexEnvfv_3(int $target, int $pname, dynamic $params): void {
        return;
    }
    public function glTexEnvx_3(int $target, int $pname, int $param): void {
    }
    public function glTexEnvxv_4(int $target, int $pname, dynamic $params, int $offset): void {
    }
    public function glTexEnvxv_3(int $target, int $pname, dynamic $params): void {
    }
    public function glTexImage2D_9(int $target, int $level, int $internalformat, int $width, int $height, int $border, int $format, int $type, dynamic $pixels): void {
        return;
    }
    public function glTexParameterf_3(int $target, int $pname, num $param): void {
        return;
    }
    public function glTexParameterx_3(int $target, int $pname, int $param): void {
    }
    public function glTexSubImage2D_9(int $target, int $level, int $xoffset, int $yoffset, int $width, int $height, int $format, int $type, dynamic $pixels): void {
        return;
    }
    public function glTranslatef_3(num $x, num $y, num $z): void {
        return;
    }
    public function glTranslatex_3(int $x, int $y, int $z): void {
    }
    public function glVertexPointer_4(int $size, int $type, int $stride, dynamic $pointer): void {
        return;
    }
    public function glViewport_4(int $x, int $y, int $width, int $height): void {
        return;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullGL10(): void {
    \org\allbinary\device\NullGL10::jclinit();
}

