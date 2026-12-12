package func.clientClue
{
   import control.TimeManage;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import wx.core.UIComponent;
   
   public class FindSisterTimeBoard extends CommonSubUI
   {
      
      private var m_txtObj:F_label;
      
      private var m_txtTickCount:F_label;
      
      private var m_gameData:FindSisterData;
      
      public function FindSisterTimeBoard(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_gameData = ClientClueControl.getInstance().gameData;
         m_txtObj = new F_label(m_content["fla_txtObj"]);
         m_txtTickCount = new F_label(m_content["fla_txtTickCount"]);
         m_txtObj.bold = true;
         m_txtTickCount.bold = true;
      }
      
      public function start(param1:int, param2:int = 30) : void
      {
         m_gameData.time = param2 * 60;
         var _loc3_:FindSisterConfigDataItem = FindSisterConfigData.getInstance().getItem(param1);
         updateTickCount();
         TimeManage.getInstance().add(17,updateTickCount);
         m_txtObj.text = _loc3_.tip;
      }
      
      private function updateTickCount() : void
      {
         m_txtTickCount.text = CommonUtils.getChangeTimeFormat(m_gameData.time,1,2);
         m_gameData.time--;
         if(m_gameData.time <= 0)
         {
            TimeManage.getInstance().remove(updateTickCount);
            dispatchEvent(new Event("close"));
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
      }
      
      public function stop() : void
      {
         TimeManage.getInstance().remove(updateTickCount);
      }
   }
}

