package func.ThirteenHours.TimeTravelCorridor
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import utils.ColorTool;
   
   public class PointItem
   {
      
      private var m_content:MovieClip;
      
      private var m_row:int;
      
      private var m_col:int;
      
      private var m_mcType:MovieClip;
      
      private var m_mcJianTou:MovieClip;
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      private var m_data:Array;
      
      private var m_curPointType:int;
      
      private var m_state:int;
      
      public function PointItem(param1:MovieClip, param2:int, param3:int)
      {
         super();
         m_content = param1;
         m_row = param2;
         m_col = param3;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcType = m_content["fla_mcPointType"];
         m_mcType.gotoAndStop(9);
         m_mcJianTou = m_content["fla_mcJianTou"];
         m_mcJianTou.visible = false;
         m_mcType.addEventListener("click",onClick);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         TimeTravelCorridorSend.requestEnterPoint(m_row,m_col);
      }
      
      public function update() : void
      {
         var _loc1_:Array = TimeTravelCorridorControl.getInstance().m_eventList;
         if(_loc1_.length > 0)
         {
            m_data = _loc1_[m_row - 1];
            m_curPointType = m_data[m_col - 1][0];
            m_state = m_data[m_col - 1][1];
            m_mcType.gotoAndStop(m_curPointType);
         }
         m_mcJianTou.visible = TimeTravelCorridorControl.getInstance().m_curLine == m_row && TimeTravelCorridorControl.getInstance().m_curPosition == m_col;
         if(TimeTravelCorridorControl.getInstance().m_curPosition >= m_col)
         {
            m_mcType.filters = null;
         }
         else
         {
            m_mcType.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_content.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_content.filters = null;
      }
   }
}

