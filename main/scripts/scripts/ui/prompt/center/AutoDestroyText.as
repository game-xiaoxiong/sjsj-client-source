package ui.prompt.center
{
   import animation.ITween;
   import cfg.Global;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public final class AutoDestroyText extends Sprite implements ITween
   {
      
      private const STAY_TIME:int = 4000;
      
      private const FADE_TIME:int = 2000;
      
      private const ORG_ALPHA:Number = 1;
      
      private const TO_ALPHA:Number = 0;
      
      private const GLOWFILTER:Array = [new GlowFilter(13434624,1,1,1,2),new GlowFilter(0,1,3,3,3)];
      
      private var m_currentTime:int = 0;
      
      private var m_complete:Boolean = true;
      
      private var m_text:TextField;
      
      private var m_backGround:DisplayObject;
      
      public var tipsText:String;
      
      public function AutoDestroyText()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         mouseEnabled = false;
         mouseChildren = false;
         var _loc1_:TextFormat = new TextFormat("宋体",16,10092543,false);
         _loc1_.align = "center";
         this.m_text = new TextField();
         this.m_text.defaultTextFormat = _loc1_;
         this.m_text.type = "dynamic";
         this.m_text.selectable = false;
         this.m_text.mouseEnabled = false;
         this.m_text.tabEnabled = false;
         this.m_text.wordWrap = false;
         this.m_text.width = 620;
         this.m_text.height = 22;
         this.m_text.filters = GLOWFILTER;
         alpha = 0;
         addChild(this.m_text);
      }
      
      private function initBackGround() : void
      {
         if(!m_backGround)
         {
            m_backGround = Global.g_ResourcesManager.getResForDisObj("SJ_Prompt_AutoDestroyText_Frame");
         }
         if(m_backGround)
         {
            m_backGround.x = (620 - m_text.textWidth - 100) / 2;
            m_backGround.y = -2;
            m_backGround.width = m_text.textWidth + 100;
            m_backGround.height = 25;
            (m_backGround as Sprite).mouseEnabled = false;
            (m_backGround as Sprite).mouseChildren = false;
            addChildAt(m_backGround,0);
         }
      }
      
      public function set text(param1:String) : void
      {
         this.m_text.htmlText = param1;
         this.m_currentTime = 0;
         this.m_complete = false;
         alpha = 1;
         visible = true;
         tipsText = param1;
         initBackGround();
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
         if(this.m_currentTime < 4000)
         {
            return;
         }
         var _loc2_:Number = (this.m_currentTime - 4000) * (1 - 0) / 2000;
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
         if(this.m_currentTime - 4000 >= 2000)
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

