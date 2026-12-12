package func.areavote
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class AreaVotePriness
   {
      
      private var m_mcItem:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtDes:F_label;
      
      private var m_btnGet:F_button;
      
      public function AreaVotePriness(param1:MovieClip)
      {
         super();
         m_mcItem = param1;
         initItem();
      }
      
      private function initItem() : void
      {
         m_mcItem.stop();
         m_mcItem.gotoAndStop(GameData.me.country);
         if(GameData.me.country == 0)
         {
            m_mcItem.gotoAndStop(4);
         }
         m_txtName = new F_label(m_mcItem["fla_txtName"]);
         m_txtName.text = GameData.me.name;
         m_txtDes = new F_label(m_mcItem["fla_txtDes"]);
         m_txtDes.text = "";
         m_btnGet = new F_button(m_mcItem["fla_btnGet"]);
         m_btnGet.addEventListener("click",onClick);
         showOrHide();
      }
      
      public function showOrHide() : void
      {
         m_mcItem.visible = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         m_mcItem.visible = false;
      }
   }
}

