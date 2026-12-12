package ui.godSelected.panel.search
{
   import cfg.Global;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import module.StaticModule;
   import ui.base.BitmapNumber;
   import uiComponent.button.F_button;
   
   public class WeaponGhostPower
   {
      
      private var m_mcView:MovieClip;
      
      private var m_btnQuickUse:F_button;
      
      private var m_mcCurExp:MovieClip;
      
      private var m_myExp:BitmapNumber;
      
      public function WeaponGhostPower(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         m_btnQuickUse = new F_button(m_mcView["fla_btnQuickUse"] as SimpleButton);
         m_mcCurExp = m_mcView["fla_mcCurExp"] as MovieClip;
         m_myExp = new BitmapNumber("SJ_SoulPalace_ExpNumber",23);
         m_myExp.x = m_mcCurExp.x + 55;
         m_myExp.y = m_mcCurExp.y + 5;
         this.m_mcView.addChild(m_myExp);
      }
      
      public function removeInit() : void
      {
         m_btnQuickUse.removeEventListener("click",onQuickUseEnergy);
         m_mcCurExp.stop();
         Global.g_LocalEvents.removeEventListener("NOW_EXP_CHANGED",onExpChanged);
      }
      
      public function addInit() : void
      {
         Global.g_LocalEvents.addEventListener("NOW_EXP_CHANGED",onExpChanged);
         m_btnQuickUse.addEventListener("click",onQuickUseEnergy);
         m_mcCurExp.play();
      }
      
      public function updatePower() : void
      {
         if(m_myExp)
         {
            m_myExp.number = GameData.me.nowExp;
         }
      }
      
      private function onQuickUseEnergy(param1:MouseEvent) : void
      {
         StaticModule.energyUseModule.openPanel();
      }
      
      private function onExpChanged(param1:LocalEvent) : void
      {
         updatePower();
      }
   }
}

