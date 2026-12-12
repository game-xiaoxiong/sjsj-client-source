package ui.soul
{
   import cfg.Global;
   import data.GameData;
   import data.soul.SoulAbilityExtend;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.soul.Send;
   import uiComponent.button.F_button;
   import uiComponent.text.F_playerName;
   import uiComponent.window.F_window;
   
   public class SoulForceUnleashed extends F_window
   {
      
      private var m_okBtn:F_button;
      
      private var m_btnClose:SimpleButton;
      
      private var m_playerName:F_playerName;
      
      public function SoulForceUnleashed()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_barType = 2;
         hasMask = true;
         m_resourceList = ["SoulForce"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Soul_SoulForcePanel") as MovieClip;
         m_btnClose = m_mainView["fla_btnClose"] as SimpleButton;
         if(m_btnClose)
         {
            m_mainView.removeChild(m_btnClose);
            m_btnClose = null;
         }
         m_okBtn = new F_button(m_mainView["fla_btnOK"]);
         m_okBtn.addEventListener("click",onMouseClick);
         m_playerName = new F_playerName(m_mainView["fla_textPlayerName"]);
         super.createChildren();
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         m_playerName.update(GameData.me);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         hide();
         SoulForceUnleashedControl.getInstance().showMovie(SoulAbilityExtend.g_slot);
         Send.aheadExtendShoul(SoulAbilityExtend.g_slot,SoulAbilityExtend.g_rand);
      }
   }
}

