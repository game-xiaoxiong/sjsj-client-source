package ui.messageWindow.chat
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.barracks.data.GodCampMemberData;
   import ui.options.OptionsControl;
   import uiComponent.text.F_label;
   
   public class MemItemBarracksMessage
   {
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtLine:F_label;
      
      private var m_backGround:MovieClip;
      
      private var m_data:GodCampMemberData;
      
      public function MemItemBarracksMessage(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_content.buttonMode = true;
         m_txtName = new F_label(m_content["fla_txtName"] as TextField);
         m_txtLine = new F_label(m_content["fla_txtLine"] as TextField);
         m_backGround = m_content["fla_mcBackGround"] as MovieClip;
      }
      
      public function resetData(param1:GodCampMemberData = null) : void
      {
         m_data = param1;
         if(param1 == null)
         {
            m_content.visible = false;
            return;
         }
         m_content.visible = true;
         m_backGround.visible = false;
         m_txtName.text = param1.playerData.name;
         var _loc2_:int = param1.lineStatus;
         if(_loc2_ > 0)
         {
            m_txtLine.text = _loc2_ + "线";
         }
         else
         {
            m_txtLine.text = "离线";
         }
      }
      
      public function addEventListener() : void
      {
         m_content.addEventListener("click",onClick);
         m_content.addEventListener("mouseOver",onOver);
         m_content.addEventListener("mouseOut",onOut);
      }
      
      public function removeEventListener() : void
      {
         m_content.removeEventListener("click",onClick);
         m_content.removeEventListener("mouseOver",onOver);
         m_content.removeEventListener("mouseOut",onOut);
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         m_backGround.visible = true;
      }
      
      private function onOut(param1:MouseEvent) : void
      {
         m_backGround.visible = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         OptionsControl.getInstance().showList(4,m_data.playerData);
      }
   }
}

