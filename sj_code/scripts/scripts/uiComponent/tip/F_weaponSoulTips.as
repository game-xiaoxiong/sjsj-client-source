package uiComponent.tip
{
   import control.tip.ITipable;
   import control.tip.TipControl;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import uiComponent.F_displayPlugin;
   
   public class F_weaponSoulTips extends F_displayPlugin implements ITipable
   {
      
      protected var m_item:DisplayObject;
      
      protected var m_showPoint:Point;
      
      protected var m_tipText:String;
      
      protected var m_tipWidth:int;
      
      protected var m_kOtherWeapon:weaponSoulTipsData;
      
      protected var m_imgArr:Array;
      
      public function F_weaponSoulTips(param1:DisplayObject)
      {
         super(param1);
         this.m_tipWidth = 150;
         this.m_item = param1;
         this.initListerner();
         this.m_kOtherWeapon = null;
      }
      
      protected function initListerner() : void
      {
         if(this.m_item is TextField)
         {
            (this.m_item as TextField).mouseEnabled = true;
         }
         this.m_item.addEventListener(MouseEvent.MOUSE_OVER,this.mouseOverHandler);
         this.m_item.addEventListener(MouseEvent.MOUSE_OUT,this.mouseOutHandler);
      }
      
      protected function mouseOverHandler(param1:MouseEvent) : void
      {
         if(Boolean(this.m_tipText) && this.m_tipText.length > 0)
         {
            TipControl.getInstance().showDoubleTip(this,this.m_kOtherWeapon);
         }
      }
      
      protected function mouseOutHandler(param1:MouseEvent) : void
      {
         TipControl.getInstance().hideTip();
      }
      
      public function get tipWidth() : int
      {
         return this.m_tipWidth;
      }
      
      public function set tipWidth(param1:int) : void
      {
         this.m_tipWidth = param1;
      }
      
      public function get textXY() : Point
      {
         return this.m_showPoint;
      }
      
      public function setTipXY(param1:int, param2:int) : void
      {
         if(!this.m_showPoint)
         {
            this.m_showPoint = new Point();
         }
         this.m_showPoint.x = param1;
         this.m_showPoint.y = param2;
      }
      
      public function get tipContent() : String
      {
         return this.m_tipText;
      }
      
      public function set tipContent(param1:String) : void
      {
         this.m_tipText = param1;
      }
      
      public function set compareContent(param1:String) : void
      {
         if(!this.m_kOtherWeapon)
         {
            this.m_kOtherWeapon = new weaponSoulTipsData();
         }
         this.m_kOtherWeapon.tipContent = param1;
      }
      
      public function pushTipImg(param1:DisplayObject) : void
      {
         if(!this.m_imgArr)
         {
            this.m_imgArr = new Array();
         }
         this.m_imgArr.push(param1);
      }
      
      public function clearTipImg() : void
      {
         this.m_imgArr = [];
      }
      
      public function get tipImgs() : Array
      {
         var _loc2_:* = undefined;
         var _loc1_:Array = new Array();
         for each(_loc2_ in this.m_imgArr)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function get target() : DisplayObject
      {
         return this.m_item;
      }
      
      public function get direction() : int
      {
         return 0;
      }
      
      public function get delay() : int
      {
         return 300;
      }
      
      public function get isDynamic() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function get tipType() : int
      {
         return 0;
      }
   }
}

