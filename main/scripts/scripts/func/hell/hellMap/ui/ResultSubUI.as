package func.hell.hellMap.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapData;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class ResultSubUI extends CommonSubUI
   {
      
      private var m_mcShouhu:MovieClip;
      
      private var m_mcFangzhu:MovieClip;
      
      private var m_funcData:HellMapData;
      
      public function ResultSubUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_funcData = HellMapControl.getInstance().funcData;
         m_mcFangzhu = m_content["fla_mcFangzhu"];
         m_mcShouhu = m_content["fla_mcShouhu"];
         (m_mcFangzhu["fla_btnFangzhu"] as SimpleButton).addEventListener("click",onChooseCampClick);
         (m_mcFangzhu["fla_btnShouhu"] as SimpleButton).addEventListener("click",onChooseCampClick);
         (m_mcShouhu["fla_btnFangzhu"] as SimpleButton).addEventListener("click",onChooseCampClick);
         (m_mcShouhu["fla_btnShouhu"] as SimpleButton).addEventListener("click",onChooseCampClick);
         m_mcFangzhu.visible = false;
         m_mcShouhu.visible = false;
      }
      
      protected function onChooseCampClick(param1:MouseEvent) : void
      {
         switch((param1.currentTarget as SimpleButton).name)
         {
            case "fla_btnFangzhu":
               HellMapControl.getInstance().requestChooseCamp(1);
               break;
            case "fla_btnShouhu":
               HellMapControl.getInstance().requestChooseCamp(2);
         }
      }
      
      public function update() : void
      {
         switch(m_funcData.recommendCamp - 1)
         {
            case 0:
               m_mcShouhu.visible = false;
               m_mcFangzhu.visible = true;
               break;
            case 1:
               m_mcShouhu.visible = true;
               m_mcFangzhu.visible = false;
         }
      }
   }
}

