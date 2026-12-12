package Empowerment.base
{
   import cfg.Global;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import uiComponent.F_displayPlugin;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.text.F_label;
   
   public class MyExpBar extends F_displayPlugin
   {
      
      private var m_mainBar:MovieClip;
      
      private var m_nowExp:F_progressBar;
      
      private var m_maxExp:F_progressBar;
      
      private var m_effectExp:F_progressBar;
      
      private var m_expNum:F_label;
      
      public function MyExpBar(param1:MovieClip)
      {
         super(param1);
         this.m_mainBar = param1;
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.m_maxExp = new F_progressBar(this.m_mainBar["fla_mcMaxExp"]);
         this.m_expNum = new F_label(this.m_mainBar["fla_mcNowExp"]["fla_mcExpArrow"]["fla_textExpNum"]);
         this.m_expNum.bold = true;
         this.m_nowExp = new F_progressBar(this.m_mainBar["fla_mcNowExp"]);
         this.m_effectExp = new F_progressBar(this.m_mainBar["fla_mxExpEff"]);
         this.m_maxExp.maxValue = 80000;
         this.m_nowExp.maxValue = 80000;
         this.m_effectExp.maxValue = 80000;
      }
      
      public function openInit() : void
      {
         this.update();
         Global.g_LocalEvents.addEventListener(LocalEvent.NOW_EXP_CHANGED,this.update);
      }
      
      private function update(param1:LocalEvent = null) : void
      {
         this.m_maxExp.nowValue = GameData.me.maxExp;
         this.m_nowExp.nowValue = GameData.me.nowExp;
         this.m_effectExp.nowValue = GameData.me.nowExp;
         if(this.m_nowExp.nowValue == this.m_maxExp.nowValue)
         {
            this.m_effectExp.visible = true;
         }
         else
         {
            this.m_effectExp.visible = false;
         }
         this.m_expNum.text = GameData.me.nowExp.toString();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         Global.g_LocalEvents.removeEventListener(LocalEvent.NOW_EXP_CHANGED,this.update);
      }
   }
}

