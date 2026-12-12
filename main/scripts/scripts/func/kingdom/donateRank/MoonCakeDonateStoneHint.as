package func.kingdom.donateRank
{
   import cfg.Global;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.kingdom.KingdomSend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class MoonCakeDonateStoneHint extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_playerName:F_label;
      
      private var m_btnOK:F_button;
      
      private var m_btnCancel:F_button;
      
      private var m_playerData:PlayerData;
      
      public function MoonCakeDonateStoneHint()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Kingdom_Donate_Hint_Mc") as MovieClip;
         m_playerName = new F_label(m_content["fla_txtName"] as TextField);
         m_btnOK = new F_button(m_content["fla_btnOK"] as SimpleButton);
         m_btnCancel = new F_button(m_content["fla_btnCancel"] as SimpleButton);
         m_btnOK.addEventListener("click",onOK);
         m_btnCancel.addEventListener("click",onCancel);
         this.addChild(m_content);
         this.x = (1000 - m_content.width) / 2;
         this.y = (560 - m_content.height) / 2;
      }
      
      private function onOK(param1:MouseEvent) : void
      {
         if(m_playerData)
         {
            KingdomSend.requestDonateMoonCakeStone(m_playerData.id);
         }
         this.hide();
      }
      
      private function onCancel(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      public function donateOnePlayer(param1:PlayerData) : void
      {
         m_playerData = param1;
         if(m_playerData)
         {
            m_playerName.text = m_playerData.name;
            this.show();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("玩家不存在");
         }
      }
   }
}

