// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement;

class Advertisement extends \java\lang\Object_ implements \org\allbinary\business\advertisement\AdvertisementInterface {
    public dynamic $artist = null;
    public dynamic $artistLink = null;
    public dynamic $title = null;
    public dynamic $dateAdded = null;
    public dynamic $directory = null;
    public dynamic $framedLink = null;
    public int $rank = 0;
    public dynamic $listPrice = null;
    public dynamic $ourPrice = null;
    public dynamic $image = null;
    public dynamic $product = null;
    public dynamic $thumbnail = null;
    public dynamic $displayInBrowserContraintsInterface = null;
    public static bool $jci_Advertisement = false;

    public static function jclinit(): void {
        if (self::$jci_Advertisement) {
            return;
        }
        self::$jci_Advertisement = true;
    }

    public function initFields_Advertisement(): this {
        return $this;
    }
    public function jinit_Advertisement_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Advertisement();
        $this->displayInBrowserContraintsInterface = null;
        return $this;
    }
    public function getArtist_0(): dynamic {
        return $this->artist;
    }
    public function setArtist_1(dynamic $artist): void {
        $this->artist = $artist;
    }
    public function getArtistLink_0(): dynamic {
        return $this->artistLink;
    }
    public function setArtistLink_1(dynamic $artistLink): void {
        $this->artistLink = $artistLink;
    }
    public function getTitle_0(): dynamic {
        return $this->title;
    }
    public function setTitle_1(dynamic $title): void {
        $this->title = $title;
    }
    public function getDateAdded_0(): dynamic {
        return $this->dateAdded;
    }
    public function setDateAdded_1(dynamic $dateAdded): void {
        $this->dateAdded = $dateAdded;
    }
    public function getDirectory_0(): dynamic {
        return $this->directory;
    }
    public function setDirectory_1(dynamic $directory): void {
        $this->directory = $directory;
    }
    public function getFramedLink_0(): dynamic {
        return $this->framedLink;
    }
    public function setFramedLink_1(dynamic $framedLink): void {
        $this->framedLink = $framedLink;
    }
    public function getListPrice_0(): dynamic {
        return $this->listPrice;
    }
    public function setListPrice_1(dynamic $listPrice): void {
        $this->listPrice = $listPrice;
    }
    public function getOurPrice_0(): dynamic {
        return $this->ourPrice;
    }
    public function setOurPrice_1(dynamic $ourPrice): void {
        $this->ourPrice = $ourPrice;
    }
    public function getRank_0(): int {
        return $this->rank;
    }
    public function setRank_1(int $rank): void {
        $this->rank = $rank;
    }
    public function getImage_0(): dynamic {
        return $this->image;
    }
    public function setImage_1(dynamic $image): void {
        $this->image = $image;
    }
    public function getProduct_0(): dynamic {
        return $this->product;
    }
    public function setProduct_1(dynamic $product): void {
        $this->product = $product;
    }
    public function getThumbnail_0(): dynamic {
        return $this->thumbnail;
    }
    public function setThumbnail_1(dynamic $thumbnail): void {
        $this->thumbnail = $thumbnail;
    }
    public function getDisplayInBrowserContraintsInterface_0(): dynamic {
        return $this->displayInBrowserContraintsInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_Advertisement(): void {
    \org\allbinary\business\advertisement\Advertisement::jclinit();
}

