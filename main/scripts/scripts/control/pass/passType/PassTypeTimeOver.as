package control.pass.passType
{
   import control.DelayManage;
   import control.TimeManage;
   import control.map.MapControl;
   import control.pass.PassControl;
   import control.sceneAnimation.SceneAnimationControl;
   import data.map.MapData;
   import data.passData.PassData;
   import ui.prompt.PromptControl;
   
   public class PassTypeTimeOver extends AbsPassType
   {
      
      private var m_timeShow:SpecialShowTimeOver = new SpecialShowTimeOver();
      
      public function PassTypeTimeOver(param1:PassData)
      {
         super(param1);
      }
      
      override public function initType() : void
      {
         this.addSpecialEventListener(5,onTimeOver);
         m_timeShow.show();
         TimeManage.getInstance().add(1000,onTimeRefresh);
      }
      
      public function onTimeRefresh() : void
      {
         var _loc1_:int = PassControl.getInstance().follow.getRestTime();
         if(this.m_timeShow)
         {
            this.m_timeShow.currentTime = _loc1_;
         }
         this.m_timeShow.setVisble(true);
         var _loc2_:MapData = MapControl.getInstance().mapData;
         if(_loc2_.name == "绝境求生")
         {
            this.m_timeShow.setVisble(false);
         }
      }
      
      private function onTimeOver(param1:Array) : void
      {
         var _loc4_:int = int(param1[0]);
         var _loc3_:int = int(param1[1]);
         var _loc2_:int = int(param1[2]);
         if(_loc2_ != -1)
         {
            if(_loc2_ == 1)
            {
               PromptControl.getInstance().autoDestroyText("时间到，你赢了");
            }
            else if(_loc2_ == 0)
            {
               PromptControl.getInstance().autoDestroyText("通关失败，请小武将重新来过");
               DelayManage.getInstance().doDelay(1000,SceneAnimationControl.getInstance().addFailSlowDown);
               this.delayLeavePass();
            }
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         TimeManage.getInstance().remove(onTimeRefresh);
         if(m_timeShow)
         {
            this.m_timeShow.hide();
            this.m_timeShow = null;
         }
      }
   }
}

