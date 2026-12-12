package render.tip
{
   import cfg.*;
   import flash.display.*;
   import flash.geom.*;
   import flash.text.*;
   
   public class ViewTip extends Sprite
   {
      
      private var m_text:TextField;
      
      protected var m_background:DisplayObject;
      
      private var m_imgList:Array;
      
      private var m_textX:int;
      
      private var m_textY:int;
      
      private var m_width:int;
      
      protected var m_height:int;
      
      public function ViewTip()
      {
         super();
         mouseEnabled = false;
         mouseChildren = false;
         tabEnabled = false;
         tabChildren = false;
         this.m_textX = 10;
         this.m_textY = 10;
         this.m_width = 0;
         this.m_height = 0;
         this.init();
      }
      
      protected function init() : void
      {
         this.m_background = GlobalResource.getDisplayObject(GlobalResource.TOOLTIP);
         this.m_background.x = 0;
         this.m_background.y = 0;
         addChild(this.m_background);
         var _loc1_:TextFormat = new TextFormat("宋体",12,16777215,false);
         _loc1_.leading = 2;
         this.m_text = new TextField();
         this.m_text.defaultTextFormat = _loc1_;
         this.m_text.autoSize = TextFieldAutoSize.LEFT;
         this.m_text.multiline = true;
         this.m_text.selectable = false;
         this.m_text.mouseEnabled = false;
         this.m_text.x = this.m_textX;
         this.m_text.y = this.m_textY;
         addChild(this.m_text);
      }
      
      public function setToolTyle(param1:String) : void
      {
         if(Boolean(this.m_background) && contains(this.m_background))
         {
            removeChild(this.m_background);
         }
         this.m_background = Global.g_ResourcesManager.namespace1::getResForDisObj(param1);
         addChildAt(this.m_background,0);
      }
      
      protected function renderBackground() : void
      {
         if(this.m_width == 0)
         {
            this.m_width = this.m_text.width + this.m_textX * 2;
         }
         if(this.m_height == 0)
         {
            this.m_height = this.m_text.textHeight + this.m_text.y * 2;
         }
         this.m_background.width = this.m_width;
         this.m_background.height = this.m_height;
      }
      
      public function setStyleSheet(param1:StyleSheet) : void
      {
         this.m_text.styleSheet = param1;
      }
      
      public function set tipWidth(param1:int) : void
      {
         this.m_width = param1;
         if(param1 == 0)
         {
            this.m_text.wordWrap = false;
         }
         else
         {
            this.m_text.wordWrap = true;
            this.m_text.width = this.m_width - this.m_textX * 2;
         }
      }
      
      public function setTextXY(param1:Point) : void
      {
         if(Boolean(param1))
         {
            this.m_textX = param1.x;
            this.m_textY = param1.y;
         }
         else
         {
            this.m_textX = 10;
            this.m_textY = 10;
         }
         this.m_text.x = this.m_textX;
         this.m_text.y = this.m_textY;
      }
      
      public function set tipContent(param1:String) : void
      {
         if(!param1)
         {
            param1 = "";
         }
         this.clear();
         this.m_text.htmlText = param1;
         this.renderBackground();
      }
      
      public function set tipImgs(param1:Array) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:Point = null;
         this.clearTipImgs();
         this.m_imgList = param1;
         if(!this.m_imgList)
         {
            return;
         }
         for each(_loc2_ in this.m_imgList)
         {
            if(_loc2_.x == 0 && _loc2_.y == 0)
            {
               _loc3_ = this.getPointByChar(_loc2_.name);
               _loc2_.x = _loc3_.x;
               _loc2_.y = _loc3_.y;
            }
            addChild(_loc2_);
         }
      }
      
      public function set tipImgs2(param1:Array) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:Point = null;
         var _loc5_:Bitmap = null;
         this.clearTipImgs();
         this.m_imgList = param1;
         if(!this.m_imgList)
         {
            return;
         }
         var _loc4_:int = 0;
         for each(_loc2_ in this.m_imgList)
         {
            if(_loc2_.x == 0 && _loc2_.y == 0)
            {
               _loc3_ = this.getPointByChar(_loc2_.name);
               _loc2_.x = _loc3_.x;
               _loc2_.y = _loc3_.y;
            }
            addChild(_loc2_);
            _loc4_++;
         }
         if(this.m_imgList.length == 2)
         {
            _loc5_ = this.m_imgList[0];
            _loc5_.x = this.m_width - 10 - 36 * 2;
            _loc5_.y = 10;
            _loc5_ = this.m_imgList[1];
            _loc5_.x = this.m_width - 36 - 10;
            _loc5_.y = 10;
         }
      }
      
      private function getPointByChar(param1:String) : Point
      {
         var _loc2_:Point = new Point(0,0);
         var _loc3_:int = this.m_text.text.indexOf(param1);
         if(_loc3_ == -1)
         {
            return _loc2_;
         }
         var _loc4_:Rectangle = this.m_text.getCharBoundaries(_loc3_);
         if(Boolean(_loc4_))
         {
            _loc2_.x = _loc4_.x + this.m_textX;
            _loc2_.y = _loc4_.y + this.m_textY;
         }
         return _loc2_;
      }
      
      private function clearTipImgs() : void
      {
         var _loc1_:DisplayObject = null;
         if(!this.m_imgList)
         {
            return;
         }
         for each(_loc1_ in this.m_imgList)
         {
            removeChild(_loc1_);
         }
         this.m_imgList.length = 0;
      }
      
      public function clear() : void
      {
         this.clearTipImgs();
         this.m_text.htmlText = "";
         this.m_textX = 10;
         this.m_textY = 10;
         this.m_width = 0;
         this.m_height = 0;
      }
      
      public function destroy() : void
      {
         this.clear();
         this.m_text = null;
         this.m_background = null;
         this.m_imgList = null;
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
