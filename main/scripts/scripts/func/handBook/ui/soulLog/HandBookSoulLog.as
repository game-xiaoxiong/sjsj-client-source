package func.handBook.ui.soulLog
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.handBook.HandBookModule;
   import uiComponent.tip.F_itemTip;
   
   public class HandBookSoulLog
   {
      
      private var m_content:MovieClip;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_btnHeroLog:SimpleButton;
      
      private var m_btnSect:SimpleButton;
      
      private var m_btnWindCloud:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      public function HandBookSoulLog(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_btnHelp = m_content["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = HandBookModule.getInstance().getSoulSectTips();
         m_btnHeroLog = m_content["fla_btnHeroLog"] as SimpleButton;
         m_btnSect = m_content["fla_btnSect"] as SimpleButton;
         m_btnWindCloud = m_content["fla_btnWindCloud"] as SimpleButton;
         m_btnHeroLog.addEventListener("click",heroLogClick);
         m_btnSect.addEventListener("click",sectClick);
         m_btnWindCloud.addEventListener("click",windCloudClick);
      }
      
      private function heroLogClick(param1:MouseEvent) : void
      {
         HandBookModule.getInstance().openSectInfoPanel();
      }
      
      private function sectClick(param1:MouseEvent) : void
      {
         HandBookModule.getInstance().openSectListPanel();
      }
      
      private function windCloudClick(param1:MouseEvent) : void
      {
         HandBookModule.getInstance().openWindCloudPanel();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

