package func.awakeWeaponSystem.ui
{
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class JumpPoint extends CommonSubUI
   {
      
      private var m_txtJumpName:F_label;
      
      private var m_btnGo:SimpleButton;
      
      private var m_passId:int;
      
      private var m_advData:AdventureData;
      
      public function JumpPoint(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_txtJumpName = new F_label(m_content["fla_txtJumpName"]);
         m_btnGo = m_content["fla_btnGo"];
         m_btnGo.addEventListener("click",onGoNow);
      }
      
      private function onGoNow(param1:MouseEvent) : void
      {
         if(m_advData)
         {
            RoomControl.getInstance().requestLeaveRoom_ForAwake(openToPass);
         }
         else
         {
            PromptControl.getInstance().debugText("m_advData为空",1);
         }
      }
      
      private function openToPass() : void
      {
         AdventureMapContorl.getInstance().openToPass(m_advData.passId);
         m_parentPanel.hide();
         SoulControl.getInstance().closePanel();
      }
      
      public function update(param1:int = -1) : void
      {
         m_advData = AdventureModel.getInstance().getDataById(param1);
         if(m_advData)
         {
            m_txtJumpName.text = "【副本】-" + m_advData.title;
         }
         else
         {
            m_txtJumpName.text = "";
         }
      }
   }
}

