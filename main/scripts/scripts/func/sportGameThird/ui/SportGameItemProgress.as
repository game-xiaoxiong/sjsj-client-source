package func.sportGameThird.ui
{
   import flash.display.DisplayObjectContainer;
   import func.sportGameThird.data.SportGameProgressConfigData;
   import func.sportGameThird.data.SportGameProgressConfigDataItem;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class SportGameItemProgress extends CommonSubUI
   {
      
      public function SportGameItemProgress(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc1_:SportGameProgressConfigDataItem = SportGameProgressConfigData.getInstance().getItem(m_uiIndex);
      }
   }
}

