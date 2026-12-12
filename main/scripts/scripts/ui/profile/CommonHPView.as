package ui.profile
{
   import control.tip.ITipable;
   import control.tip.TipControl;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import ui.base.UIFactory;
   import utils.TextFieldUtil;
   
   public class CommonHPView extends Sprite implements ITipable
   {
      
      private var m_roleId:int;
      
      private var m_HPBarVec:Vector.<HpProgressBar>;
      
      private var m_nowHP:Number;
      
      private var m_dstHP:int;
      
      private var m_maxHP:Number;
      
      private var m_maxBar:int;
      
      private var m_lineCount:int;
      
      private var m_curLine:int;
      
      private var m_txtCount:TextField;
      
      private var m_isflipping:Boolean;
      
      private var m_backgroud:Bitmap;
      
      private var m_defaultLineCount:int = 3;
      
      public function CommonHPView()
      {
         super();
         init();
      }
      
      public function set defaultLineCount(param1:int) : void
      {
         m_defaultLineCount = param1;
      }
      
      private function init() : void
      {
         m_HPBarVec = new Vector.<HpProgressBar>();
         addEventListener("mouseOver",mouseOverHandler);
         addEventListener("mouseOut",mouseOutHandler);
      }
      
      public function destroy() : void
      {
         for each(var _loc1_:HpProgressBar in m_HPBarVec)
         {
            _loc1_.removeEventListener("complete",onBarComplete);
            _loc1_.destroy();
         }
         m_HPBarVec = null;
         removeEventListener("mouseOver",mouseOverHandler);
         removeEventListener("mouseOut",mouseOutHandler);
      }
      
      private function mouseOverHandler(param1:MouseEvent) : void
      {
         TipControl.getInstance().showTip(this);
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         TipControl.getInstance().hideTip();
      }
      
      public function set background(param1:String) : void
      {
         if(m_backgroud)
         {
            this.removeChild(m_backgroud);
         }
         m_backgroud = UIFactory.getBitmap(param1);
         if(m_backgroud)
         {
            this.addChildAt(m_backgroud,0);
         }
      }
      
      public function setText(param1:uint, param2:int, param3:int = 0, param4:int = 0) : void
      {
         var _loc5_:TextFormat = null;
         if(m_txtCount)
         {
            this.removeChild(m_txtCount);
         }
         m_txtCount = TextFieldUtil.getCenterTextField(param1,param2);
         if(m_txtCount)
         {
            _loc5_ = m_txtCount.defaultTextFormat;
            _loc5_.font = "Arial";
            _loc5_.bold = true;
            _loc5_.italic = true;
            m_txtCount.defaultTextFormat = _loc5_;
            m_txtCount.filters = [new GlowFilter(0,1,6,6,10,1)];
            addChild(m_txtCount);
            m_txtCount.x = param3;
            m_txtCount.y = param4;
         }
      }
      
      public function pushHpBar(param1:String, param2:int = 0, param3:int = 0) : void
      {
         var _loc5_:HpProgressBar = new HpProgressBar();
         var _loc4_:Bitmap = UIFactory.getBitmap(param1);
         _loc5_.setBar(_loc4_);
         if(m_backgroud)
         {
            _loc5_.x = (m_backgroud.width - _loc5_.width) / 2 + param2;
            _loc5_.y = (m_backgroud.height - _loc5_.height) / 2 + param3;
         }
         else
         {
            _loc5_.x = param2 - _loc5_.width / 2;
            _loc5_.y = param3 - _loc5_.height / 2;
         }
         _loc5_.mouseEnabled = false;
         _loc5_.mouseChildren = false;
         _loc5_.addEventListener("complete",onBarComplete);
         addChildAt(_loc5_,1);
         m_HPBarVec.push(_loc5_);
      }
      
      private function onBarComplete(param1:Event) : void
      {
         m_isflipping = false;
         if(m_curLine > m_lineCount)
         {
            m_curLine = m_curLine - 1;
            updateCurHpBar();
         }
      }
      
      public function setHP(param1:int, param2:Number, param3:Number, param4:int = 0) : void
      {
         if(m_roleId == param1 && m_nowHP == param2)
         {
            return;
         }
         m_nowHP = Math.floor(param2);
         m_maxHP = Math.floor(param3);
         if(param4 == 0)
         {
            if(param3 > m_defaultLineCount * 10000)
            {
               param4 = 10000;
            }
            else
            {
               param4 = Math.ceil(param3 / m_defaultLineCount);
            }
         }
         m_maxBar = param4;
         m_lineCount = Math.ceil(param2 / param4);
         if(m_lineCount == 0)
         {
            m_lineCount = 1;
         }
         m_curLine = m_lineCount;
         if(m_roleId != param1)
         {
            m_roleId = param1;
            m_curLine = m_lineCount;
            updateCurHpBar(true);
         }
         else if(!m_isflipping)
         {
            updateCurHpBar();
         }
      }
      
      private function updateCurHpBar(param1:Boolean = false) : void
      {
         var _loc4_:int = 0;
         var _loc3_:HpProgressBar = null;
         if(m_txtCount)
         {
            if(m_curLine > m_HPBarVec.length)
            {
               m_txtCount.text = "x" + m_curLine;
            }
            else
            {
               m_txtCount.text = "";
            }
         }
         var _loc2_:int = (m_curLine + m_HPBarVec.length - 1) % m_HPBarVec.length;
         var _loc5_:int = (m_curLine + m_HPBarVec.length - 2) % m_HPBarVec.length;
         _loc4_ = 0;
         while(_loc4_ < m_HPBarVec.length)
         {
            _loc3_ = m_HPBarVec[_loc4_];
            _loc3_.maxValue = m_maxBar;
            if(_loc4_ == _loc2_)
            {
               if(m_txtCount)
               {
                  setChildIndex(_loc3_,numChildren - 2);
               }
               else
               {
                  setChildIndex(_loc3_,numChildren - 1);
               }
               if(m_curLine != m_lineCount)
               {
                  _loc3_.minusHp = 0;
               }
               else if(param1)
               {
                  _loc3_.setNowHp(m_nowHP - (m_curLine - 1) * m_maxBar);
               }
               else
               {
                  _loc3_.minusHp = m_nowHP - (m_curLine - 1) * m_maxBar;
               }
            }
            else if(_loc4_ == _loc5_)
            {
               if(m_txtCount)
               {
                  setChildIndex(_loc3_,numChildren - 3);
               }
               else
               {
                  setChildIndex(_loc3_,numChildren - 2);
               }
               if(m_curLine == 1)
               {
                  _loc3_.setNowHp(0);
               }
               else
               {
                  _loc3_.setNowHp(m_maxBar);
               }
            }
            else
            {
               _loc3_.setNowHp(0);
            }
            _loc4_++;
         }
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function get tipWidth() : int
      {
         return 0;
      }
      
      public function get textXY() : Point
      {
         return new Point(10,2);
      }
      
      public function get tipContent() : String
      {
         return "HP: " + m_nowHP + " / " + m_maxHP;
      }
      
      public function get tipImgs() : Array
      {
         return null;
      }
      
      public function get target() : DisplayObject
      {
         return this;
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
      
      public function get tipType() : int
      {
         return 0;
      }
   }
}

