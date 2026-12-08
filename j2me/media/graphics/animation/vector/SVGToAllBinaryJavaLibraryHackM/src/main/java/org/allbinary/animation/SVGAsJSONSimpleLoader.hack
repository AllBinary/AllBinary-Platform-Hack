// Generated Code Do Not Modify
namespace org\allbinary\animation;

class SVGAsJSONSimpleLoader extends \java\lang\Object_ {
    public dynamic $graphicsStrings = null;
    public dynamic $shapeTypeFactory = null;
    public dynamic $KEY_SVG = null;
    public dynamic $KEY_X1 = null;
    public dynamic $KEY_Y1 = null;
    public dynamic $KEY_X2 = null;
    public dynamic $KEY_Y2 = null;
    public dynamic $KEY_CX = null;
    public dynamic $KEY_CY = null;
    public dynamic $KEY_R = null;
    public dynamic $KEY_X = null;
    public dynamic $KEY_Y = null;
    public dynamic $ERROR_PARSE_SVG_JSON = null;
    public dynamic $ERROR_MISSING_KEY_PREFIX = null;
    public dynamic $ERROR_INVALID_NUMBER_PREFIX = null;
    public dynamic $ERROR_EXPECTED_OBJECT_PREFIX = null;
    public dynamic $EMPTY_POINTS = null;
    public dynamic $SHAPE_SEPARATOR = null;
    public int $CIRCLE_SEGMENTS = 0;
    public static bool $jci_SVGAsJSONSimpleLoader = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_SVGAsJSONSimpleLoader) {
            return;
        }
        self::$jci_SVGAsJSONSimpleLoader = true;
        self::$instance = (new \org\allbinary\animation\SVGAsJSONSimpleLoader())->jinit_SVGAsJSONSimpleLoader_0();
    }

    public function initFields_SVGAsJSONSimpleLoader(): this {
        $this->graphicsStrings = \org\allbinary\graphics\GraphicsStrings::getInstance_0();
        $this->shapeTypeFactory = \org\allbinary\animation\ShapeTypeFactory::getInstance_0();
        $this->KEY_SVG = 'svg';
        $this->KEY_X1 = 'x1';
        $this->KEY_Y1 = 'y1';
        $this->KEY_X2 = 'x2';
        $this->KEY_Y2 = 'y2';
        $this->KEY_CX = 'cx';
        $this->KEY_CY = 'cy';
        $this->KEY_R = 'r';
        $this->KEY_X = \org\allbinary\math\PositionStrings::getInstance_0()->X;
        $this->KEY_Y = \org\allbinary\math\PositionStrings::getInstance_0()->Y;
        $this->ERROR_PARSE_SVG_JSON = 'Unable to parse SVG JSON';
        $this->ERROR_MISSING_KEY_PREFIX = 'Missing key: ';
        $this->ERROR_INVALID_NUMBER_PREFIX = 'Invalid number for key: ';
        $this->ERROR_EXPECTED_OBJECT_PREFIX = 'Expected object for: ';
        $this->EMPTY_POINTS = \org\allbinary\logic\math\PrimitiveIntUtil::getTwoDimensionalArrayInstance_0();
        $this->SHAPE_SEPARATOR = \JR::arr(vec[1000, 1000]);
        $this->CIRCLE_SEGMENTS = 16;
        return $this;
    }

    public function jinit_SVGAsJSONSimpleLoader_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SVGAsJSONSimpleLoader();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function load_1(dynamic $svgAsJson): dynamic {
        if (($svgAsJson === null)) {
            return $this->EMPTY_POINTS;
        }
        try {
            $root = (new \org\json\me\JSONObject())->jinit_JSONObject_1($svgAsJson);
            $svgValue = $root->opt_1($this->KEY_SVG);
            $svg = (($svgValue === null) ? $root : $this->asObject_2($svgValue, $this->KEY_SVG));
            $pointVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $objectArray = $svg->keysAsArray_0();
            $size = \JR::alen($objectArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $key = $objectArray->a[$index];
                $value = $svg->opt_1($key);
                if (\JS::equals_1($this->shapeTypeFactory->KEY_LINE, $key)) {
                    $this->addShapes_3($pointVector, $value, $this->shapeTypeFactory->LINE);
                } else if ($this->shapeTypeFactory->equals_1($key)) {
                    $this->addShapes_3($pointVector, $value, $this->shapeTypeFactory->CIRCLE);
                } else if ((\JS::equals_1($this->shapeTypeFactory->KEY_RECT, $key) || \JS::equals_1($this->shapeTypeFactory->KEY_RECTANGLE, $key))) {
                    $this->addShapes_3($pointVector, $value, $this->shapeTypeFactory->RECTANGLE);
                }
            }
            return $this->toPoints_1($pointVector);
        } catch (\Throwable $jxN70158) {
            $jcN70158 = \JR::caught($jxN70158);
            if (($jcN70158 is \org\json\me\JSONException)) {
                $e = $jcN70158;
            throw \JR::t((new \java\lang\IllegalArgumentException())->jinit_IllegalArgumentException_2($this->ERROR_PARSE_SVG_JSON, $e));
            } else {
                throw $jxN70158;
            }
        }
    }
    public function addShapes_3(dynamic $pointVector, dynamic $value, dynamic $shapeType): void {
        if (($value is \org\json\me\JSONArray)) {
            $array = $value;
            $size = $array->length_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $this->addShape_3($pointVector, $array->opt_1($index), $shapeType);
            }
        } else {
            $this->addShape_3($pointVector, $value, $shapeType);
        }
    }
    public function addShape_3(dynamic $pointVector, dynamic $value, dynamic $shapeType): void {
        $shape = $this->asObject_2($value, $shapeType->getName_0());
        if ((\JR::same($shapeType, $this->shapeTypeFactory->LINE))) {
            $this->addLine_2($pointVector, $shape);
        } else if ((\JR::same($shapeType, $this->shapeTypeFactory->CIRCLE))) {
            $this->addCircle_2($pointVector, $shape);
        } else {
            $this->addRectangle_2($pointVector, $shape);
        }
    }
    public function addLine_2(dynamic $pointVector, dynamic $line): void {
        $this->addPoint_3($pointVector, $this->readInt_2($line, $this->KEY_X1), $this->readInt_2($line, $this->KEY_Y1));
        $this->addPoint_3($pointVector, $this->readInt_2($line, $this->KEY_X2), $this->readInt_2($line, $this->KEY_Y2));
        $this->addSeparator_1($pointVector);
    }
    public function addCircle_2(dynamic $pointVector, dynamic $circle): void {
        $cx = $this->readInt_2($circle, $this->KEY_CX);
        $cy = $this->readInt_2($circle, $this->KEY_CY);
        $radius = $this->readInt_2($circle, $this->KEY_R);
        $index = 0;
        for (; ($index <= $this->CIRCLE_SEGMENTS); $index = \JR::i32($index + 1)) {
            $angle = \JR::ddiv((((\java\lang\Math::$PI * 2.0) * ((float) ($index)))), ((float) ($this->CIRCLE_SEGMENTS)));
            $x = \JR::d2i(\java\lang\Math::round_1((((float) ($cx)) + ((\java\lang\Math::cos_1($angle) * ((float) ($radius)))))));
            $y = \JR::d2i(\java\lang\Math::round_1((((float) ($cy)) + ((\java\lang\Math::sin_1($angle) * ((float) ($radius)))))));
            $this->addPoint_3($pointVector, $x, $y);
        }
        $this->addSeparator_1($pointVector);
    }
    public function addRectangle_2(dynamic $pointVector, dynamic $rectangle): void {
        $x = $this->readInt_3($rectangle, $this->KEY_X, 0);
        $y = $this->readInt_3($rectangle, $this->KEY_Y, 0);
        $width = $this->readInt_2($rectangle, $this->graphicsStrings->WIDTH);
        $height = $this->readInt_2($rectangle, $this->graphicsStrings->HEIGHT);
        $this->addPoint_3($pointVector, $x, $y);
        $this->addPoint_3($pointVector, \JR::i32($x + $width), $y);
        $this->addPoint_3($pointVector, \JR::i32($x + $width), \JR::i32($y + $height));
        $this->addPoint_3($pointVector, $x, \JR::i32($y + $height));
        $this->addPoint_3($pointVector, $x, $y);
        $this->addSeparator_1($pointVector);
    }
    public function addPoint_3(dynamic $pointVector, int $x, int $y): void {
        $pointVector->add_1(\JR::arr(vec[$x, $y]));
    }
    public function addSeparator_1(dynamic $pointVector): void {
        $pointVector->add_1(\JR::arr(vec[$this->SHAPE_SEPARATOR->a[0], $this->SHAPE_SEPARATOR->a[1]]));
    }
    public function readInt_2(dynamic $anyType, dynamic $key): int {
        $value = $anyType->get_1($key);
        if (($value === null)) {
            throw \JR::t((new \java\lang\IllegalArgumentException())->jinit_IllegalArgumentException_1((\JR::s($this->ERROR_MISSING_KEY_PREFIX) . \JR::s($key))));
        }
        return $this->toInt_2($value, $key);
    }
    public function readInt_3(dynamic $anyType, dynamic $key, int $defaultValue): int {
        try {
            if ($anyType->has_1($key)) {
                $value = $anyType->get_1($key);
                return $this->toInt_2($value, $key);
            }
        } catch (\Throwable $jxN74230) {
            $jcN74230 = \JR::caught($jxN74230);
            if (($jcN74230 is \java\lang\Exception)) {
                $e = $jcN74230;
            $e->printStackTrace_0();
            } else {
                throw $jxN74230;
            }
        }
        return $defaultValue;
    }
    public function toInt_2(dynamic $value, dynamic $key): int {
        if (\JR::instanceOf($value, 'Number')) {
            return \JR::d2i(\java\lang\Math::round_1(\JN::doubleValue_0(($value))));
        }
        if (\JR::instanceOf($value, 'String')) {
            return \JR::d2i(\java\lang\Math::round_1(\java\lang\Double::parseDouble_1($value)));
        }
        throw \JR::t((new \java\lang\IllegalArgumentException())->jinit_IllegalArgumentException_1((\JR::s($this->ERROR_INVALID_NUMBER_PREFIX) . \JR::s($key))));
    }
    public function asObject_2(dynamic $value, dynamic $name): dynamic {
        if (($value is \org\json\me\JSONObject)) {
            return $value;
        }
        throw \JR::t((new \java\lang\IllegalArgumentException())->jinit_IllegalArgumentException_1((\JR::s($this->ERROR_EXPECTED_OBJECT_PREFIX) . \JR::s($name))));
    }
    public function toPoints_1(dynamic $pointVector): dynamic {
        if (($pointVector->size_0() == 0)) {
            return $this->EMPTY_POINTS;
        }
        $points = \JR::newArray2($pointVector->size_0(), 2, 0);
        $index = 0;
        for (; ($index < $pointVector->size_0()); $index = \JR::i32($index + 1)) {
            $point = $pointVector->get_1($index);
            $points->a[$index] = $point;
        }
        return $points;
    }
    public static function main_1(dynamic $args): void {
        $svgAsJson = ((((((((("{\"svg\": {\n" . "    \"rect\": {\n") . "        \"width\": 20,\n") . "        \"fill\": \"#008c00\",\n") . "        \"height\": 20\n") . "    },\n") . "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n") . "    \"width\": 20,\n") . "    \"height\": 20\n") . "}}\n");
        $points = \org\allbinary\animation\SVGAsJSONSimpleLoader::getInstance_0()->load_1($svgAsJson);
        $stringBuilder = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $size = \JR::alen($points);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $size2 = \JR::alen($points->a[$index]);
            $index2 = 0;
            for (; ($index2 < $size2); $index2 = \JR::i32($index2 + 1)) {
                $stringBuilder->appendint_1(\JR::d2i($points->a[$index]->a[$index2]));
                $stringBuilder->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->COMMA);
            }
        }
        \java\lang\System::$out->println_1($stringBuilder->toString_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_SVGAsJSONSimpleLoader(): void {
    \org\allbinary\animation\SVGAsJSONSimpleLoader::jclinit();
}

