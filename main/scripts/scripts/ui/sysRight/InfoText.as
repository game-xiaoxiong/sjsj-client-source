package ui.sysRight
{
   import animation.ITween;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import utils.ColorTool;
   
   public final class InfoText extends Sprite implements ITween
   {
      
      private const STAY_TIME:int = 8000;
      
      private const FADE_TIME:int = 2000;
      
      private const ORG_ALPHA:Number = 1;
      
      private const TO_ALPHA:Number = 0;
      
      private var m_currentTime:int = 0;
      
      private var m_complete:Boolean = true;
      
      private var m_text:TextField;
      
      public function InfoText()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         mouseEnabled = false;
         mouseChildren = false;
         var _loc1_:TextFormat = new TextFormat("宋体",13,16777215,false);
         _loc1_.align = "right";
         this.m_text = new TextField();
         this.m_text.defaultTextFormat = _loc1_;
         this.m_text.type = "dynamic";
         this.m_text.selectable = false;
         this.m_text.mouseEnabled = false;
         this.m_text.tabEnabled = false;
         this.m_text.wordWrap = false;
         this.m_text.height = 20;
         this.m_text.autoSize = "left";
         this.m_text.filters = ColorTool.BLACK_BORDER;
         addChild(this.m_text);
      }
      
      public function set text(param1:String) : void
      {
         this.m_text.htmlText = param1;
         this.m_currentTime = 0;
         this.m_complete = false;
         alpha = 1;
         visible = true;
      }
      
      public function get complete() : Boolean
      {
         return this.m_complete;
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_complete)
         {
            return;
         }
         this.m_currentTime += param1;
         if(this.m_currentTime < 8000)
         {
            return;
         }
         var _loc2_:Number = (this.m_currentTime - 8000) * (1 - 0) / 2000;
         _loc2_ = 1 - _loc2_;
         if(_loc2_ > 1)
         {
            _loc2_ = 1;
         }
         else if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         alpha = _loc2_;
         if(this.m_currentTime - 8000 >= 2000)
         {
            alpha = 0;
            this.m_complete = true;
            visible = false;
         }
      }
      
      public function destroy() : void
      {
         this.m_currentTime = 0;
         this.m_complete = false;
         this.m_text = null;
      }
   }
}

