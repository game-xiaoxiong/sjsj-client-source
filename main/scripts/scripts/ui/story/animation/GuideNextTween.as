package ui.story.animation
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import ui.base.UIFactory;
   import ui.setting.value.GameSetMemoryData;
   import ui.story.StoryKeyButton;
   import wx.component.Label;
   
   public final class GuideNextTween extends Sprite implements ITween
   {
      
      private var m_currBtp:Bitmap;
      
      private var m_lightBtp:Bitmap;
      
      private var m_count:int;
      
      private var m_label:Label;
      
      private var m_shiftCount:int;
      
      private var m_keyButton:StoryKeyButton;
      
      private var m_mouse:MovieClip;
      
      public function GuideNextTween()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         this.m_currBtp = UIFactory.getBitmap("SJ_VIP_NEXT");
         m_label = new Label();
         addChild(m_label);
         addChild(m_currBtp);
         var _loc1_:String = "";
         m_mouse = Global.g_ResourcesManager.getResForDisObj("SJ_New_Guide_Mouse") as MovieClip;
         if(m_mouse)
         {
            m_mouse.x = 10;
            m_mouse.y = -3;
            this.addChild(m_mouse);
            _loc1_ = "<font size=\'30\'> .  </font>";
         }
         m_label.htmlText = "<font color=\'#00ffff\'>(" + _loc1_ + "<font size=\'13\'>鼠标点击</font>或按 </font>";
         var _loc2_:String = "<font size=\'30\'>  .  </font>";
         m_keyButton = new StoryKeyButton(UIFactory.formatKeyCodeToChar(GameSetMemoryData.s_attack_keyCode));
         m_keyButton.x = m_label.textWidth + 3;
         m_label.htmlText = "<font color=\'#00ffff\'>(" + _loc1_ + "<font size=\'13\'>鼠标点击</font>或按 </font>" + _loc2_ + "<font color=\'#00ffff\'> 键)</font>";
         this.addChild(m_keyButton);
         this.m_label.y = -10;
         this.m_currBtp.x = m_label.textWidth;
         TweenControl.getInstance().addTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         m_count += param1;
         if(m_count > 100)
         {
            m_count = 0;
            if(m_shiftCount >= 5)
            {
               m_shiftCount = 0;
               m_currBtp.x -= 15;
            }
            else
            {
               m_shiftCount = m_shiftCount + 1;
               m_currBtp.x += 3;
            }
         }
      }
      
      public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
         if(parent)
         {
            parent.removeChild(this);
         }
         if(m_label)
         {
            this.removeChild(m_label);
            m_label = null;
         }
         if(m_currBtp)
         {
            this.removeChild(m_currBtp);
            m_currBtp = null;
         }
         if(m_mouse)
         {
            this.removeChild(m_mouse);
            m_mouse = null;
         }
         if(m_keyButton)
         {
            this.removeChild(m_keyButton);
            m_keyButton = null;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
   }
}

