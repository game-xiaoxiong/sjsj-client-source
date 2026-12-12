package func.barracks.ui
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.window.F_window;
   import utils.DisplayTool;
   
   public class BarracksCommanderView extends BarracksBasePanel
   {
      
      private var m_btnInvite:SimpleButton;
      
      private var m_btnRecruit:SimpleButton;
      
      private var m_mcRecruit:SimpleButton;
      
      private var m_guideCMD:F_window;
      
      private var m_Reward:BarracksCommanderReward;
      
      public function BarracksCommanderView()
      {
         super();
      }
      
      override public function hide() : void
      {
         super.hide();
         DisplayTool.stopMovieClip(m_mainView);
      }
      
      override public function show() : void
      {
         super.show();
         if(m_inited)
         {
            updatePanel();
         }
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Barracks_MainView_Commander") as MovieClip;
         m_Reward = new BarracksCommanderReward(m_mainView["fla_mcReward"] as MovieClip);
         m_btnInvite = m_mainView["fla_btnInvite"] as SimpleButton;
         m_btnInvite.visible = false;
         m_btnRecruit = m_mainView["fla_btnRecruit"] as SimpleButton;
         m_btnRecruit.addEventListener("click",onRecruit);
         m_mcRecruit = m_mainView["fla_picBtnRecruit"] as SimpleButton;
         m_mcRecruit.addEventListener("click",onRecruit);
         super.createChildren();
         m_memInfo.m_type = 1;
         m_inited = true;
         updatePanel();
      }
      
      private function onRecruit(param1:MouseEvent) : void
      {
      }
      
      override protected function onGuide(param1:MouseEvent) : void
      {
         if(!m_guideCMD)
         {
            m_guideCMD = new F_window(Global.g_ResourcesManager.getResForDisObj("SJ_Barracks_Guide_Commander") as MovieClip);
            m_guideCMD.hasMask = true;
         }
         m_guideCMD.show();
      }
      
      override public function updatePanel() : void
      {
         if(!m_inited)
         {
            return;
         }
         super.updatePanel();
         m_Reward.exp = m_control.campInfo[6];
         m_Reward.vit = m_control.campInfo[5] / 10;
         m_Reward.reward = m_control.campInfo[2] - m_control.campInfo[4];
      }
   }
}

