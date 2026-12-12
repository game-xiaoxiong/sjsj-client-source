package ui.newTower.ui
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import ui.newTower.NewTowerControl;
   import wx.core.UIComponent;
   
   public class NewTowerAvatarUI extends CommonSubUI
   {
      
      private var m_mcHead:MovieClip;
      
      private var m_mcFight:MovieClip;
      
      public function NewTowerAvatarUI(param1:MovieClip, param2:UIComponent, param3:int = 0)
      {
         super(param1,param2,param3);
         m_mcHead = m_content["fla_mcHead"];
         m_mcFight = m_content["fla_mcFight"];
         m_mcFight.visible = true;
         m_mcFight.gotoAndPlay(1);
         pushMovingObject(m_mcFight);
         m_mcHead.gotoAndStop(GameData.me.sex + 1);
      }
      
      public function showFight() : void
      {
         m_mcFight.visible = true;
         m_mcFight.gotoAndPlay(1);
         m_mcFight.addEventListener("click",onFightClick);
         m_mcFight.buttonMode = true;
      }
      
      protected function onFightClick(param1:MouseEvent) : void
      {
         NewTowerControl.getInstance().beforeEnterPass();
      }
      
      public function hideFight() : void
      {
         m_mcFight.visible = false;
         m_mcFight.stop();
         m_mcFight.removeEventListener("click",onFightClick);
      }
   }
}

