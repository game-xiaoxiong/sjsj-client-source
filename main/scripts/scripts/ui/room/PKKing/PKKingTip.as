package ui.room.PKKing
{
   import control.TimeManage;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import utils.DateManage;
   
   public class PKKingTip
   {
      
      private var m_view:MovieClip;
      
      private var m_btn:SimpleButton;
      
      public function PKKingTip(param1:MovieClip, param2:SimpleButton)
      {
         super();
         m_view = param1;
         m_btn = param2;
         m_view.visible = false;
         initListerner();
      }
      
      protected function initListerner() : void
      {
         TimeManage.getInstance().add(1000,onRefresh);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         m_view.visible = false;
      }
      
      private function onRefresh() : void
      {
         var _loc1_:Number = Number(DateManage.getInstance().getTime().getTime());
         var _loc2_:int = _loc1_ / 1000;
         if(_loc2_ > PKKingData.startTime1 && _loc2_ < PKKingData.endTime1)
         {
            m_view.visible = true;
            m_btn.addEventListener("click",onClick);
            TimeManage.getInstance().remove(onRefresh);
         }
         if(_loc2_ > PKKingData.startTime2 && _loc2_ < PKKingData.endTime2)
         {
            m_view.visible = true;
            m_btn.addEventListener("click",onClick);
            TimeManage.getInstance().remove(onRefresh);
         }
      }
   }
}

