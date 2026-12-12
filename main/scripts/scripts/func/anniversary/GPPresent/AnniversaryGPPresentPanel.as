package func.anniversary.GPPresent
{
   import control.gp.GPControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.anniversary.AnniversaryModule;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   
   public class AnniversaryGPPresentPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_mcGetGP7:MovieClip;
      
      private var m_mcGetGP30:MovieClip;
      
      private var m_mcGPBar:MovieClip;
      
      private var m_btnOpenGP:SimpleButton;
      
      private var m_btnGetReward:F_button;
      
      private var m_hasGetReward:MovieClip;
      
      private var m_preState:int;
      
      public function AnniversaryGPPresentPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_mcGetGP7 = m_content["fla_mcGetGP7"] as MovieClip;
         m_mcGetGP7.gotoAndStop(1);
         m_mcGetGP30 = m_content["fla_mcGetGP30"] as MovieClip;
         m_mcGetGP30.gotoAndStop(1);
         m_mcGPBar = m_content["fla_mcGPBar"] as MovieClip;
         m_mcGPBar.stop();
         m_btnOpenGP = m_content["fla_btnOpenGP"] as SimpleButton;
         m_btnGetReward = new F_button(m_content["fla_btnGetReward"] as SimpleButton);
         m_hasGetReward = m_content["fla_mcAlreadyGet"] as MovieClip;
         m_btnGetReward.addEventListener("click",onGetReward);
         this.m_btnOpenGP.addEventListener("click",onOpenGP);
      }
      
      private function onOpenGP(param1:MouseEvent) : void
      {
         GPControl.getInstance().openQuickPayPanel();
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         if(GameData.me.vipStatus == 1)
         {
            AnniversaryModule.getInstance().requestGPGiftReward();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("你还不是GP，马上成为GP，领取GP回礼");
            GPControl.getInstance().openQuickPayPanel();
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function refresh(param1:int = 0) : void
      {
         if(param1 != 0 && param1 != 4)
         {
            return;
         }
         var _loc2_:AnniversaryGPData = AnniversaryModule.getInstance().gpData;
         if(_loc2_.hasGetReward)
         {
            m_hasGetReward.visible = true;
            this.m_btnGetReward.visible = false;
         }
         else
         {
            m_hasGetReward.visible = false;
            this.m_btnGetReward.visible = true;
         }
         if(_loc2_.restDay >= 30)
         {
            m_mcGPBar.gotoAndStop(1);
            m_mcGetGP7.visible = false;
            m_mcGetGP30.visible = false;
         }
         else if(_loc2_.restDay >= 23)
         {
            m_mcGPBar.gotoAndStop(2);
            m_mcGetGP7.visible = true;
            m_mcGetGP30.visible = false;
         }
         else
         {
            m_mcGPBar.gotoAndStop(3);
            m_mcGetGP7.visible = true;
            m_mcGetGP30.visible = true;
         }
      }
   }
}

