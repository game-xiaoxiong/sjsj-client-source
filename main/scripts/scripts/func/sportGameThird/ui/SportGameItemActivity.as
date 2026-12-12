package func.sportGameThird.ui
{
   import control.TimeManage;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportActivityData;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class SportGameItemActivity extends CommonSubUI
   {
      
      private var m_data:SportActivityData;
      
      public function SportGameItemActivity(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         var _loc1_:MovieClip = m_content as MovieClip;
         _loc1_["fla_mcClickContent"].buttonMode = true;
         _loc1_["fla_mcClickContent"].addEventListener("click",onMouseClick);
         TimeManage.getInstance().add(10000,updateTimeStatus);
      }
      
      private function updateTimeStatus() : void
      {
         readyToUpdate();
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         SportGameThirdControl.getInstance().openPanel(5);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc1_:MovieClip = m_content as MovieClip;
         m_data = SportGameThirdControl.getInstance().dataActivity;
         if(m_data.checkActivityOpen())
         {
            _loc1_.gotoAndStop(2);
         }
         else
         {
            _loc1_.gotoAndStop(1);
         }
      }
   }
}

