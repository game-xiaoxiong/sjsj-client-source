package ui.vip
{
   import cfg.Global;
   import data.GameData;
   import data.vip.VipEvent;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.GPTimeOver.GPTimeOverControl;
   import ui.base.UIFactory;
   import uiComponent.text.F_playerName;
   import uiComponent.window.F_window;
   
   public class GPTimeOverView extends F_window
   {
      
      public var showResearch:Boolean;
      
      private var m_gpPrivilege:GPPrivilege;
      
      private var m_btnRenew:SimpleButton;
      
      private var m_Close:SimpleButton;
      
      private var m_playerName:F_playerName;
      
      public function GPTimeOverView()
      {
         super();
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_GPTimeOver") as MovieClip;
         m_btnRenew = m_mainView["fla_btnRenew"] as SimpleButton;
         m_btnRenew.addEventListener("click",onRenew);
         m_Close = m_mainView["fla_btnClose"] as SimpleButton;
         m_Close.addEventListener("click",onShowResearch);
         m_playerName = new F_playerName(m_mainView["fla_textPlayerName"] as TextField);
         m_playerName.update(GameData.me);
         m_gpPrivilege = new GPPrivilege(m_mainView["fla_mcPrivilege"] as MovieClip);
         var _loc1_:Bitmap = UIFactory.getBitmap("SJ_GPAdv_TimeOut");
         _loc1_.x = -18;
         _loc1_.y = 24;
         m_mainView.addChild(_loc1_);
      }
      
      private function onShowResearch(param1:MouseEvent) : void
      {
         if(showResearch)
         {
            GPTimeOverControl.getInstance().openResearchPanel();
         }
      }
      
      private function onRenew(param1:MouseEvent) : void
      {
         hide();
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
   }
}

