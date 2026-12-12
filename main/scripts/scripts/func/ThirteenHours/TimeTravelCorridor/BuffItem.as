package func.ThirteenHours.TimeTravelCorridor
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   
   public class BuffItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcType:MovieClip;
      
      private var m_txtDesc:TextField;
      
      private var m_mcQuality1:MovieClip;
      
      private var m_mcQuality2:MovieClip;
      
      private var ATTR:Array = ["攻击","暴击","回蓝","防御","速度","减CD"];
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      public function BuffItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcType = m_content["fla_mcBuffType"];
         m_mcType.gotoAndStop(m_index);
         m_txtDesc = m_content["fla_txtDesc"];
         m_mcQuality1 = m_content["fla_mcBuffQuality0"];
         m_mcQuality1.gotoAndStop(1);
         m_mcQuality2 = m_content["fla_mcBuffQuality1"];
         m_mcQuality2.gotoAndStop(1);
         m_mcQuality2.visible = false;
         m_content.addEventListener("click",onClick);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         TimeTravelCorridorControl.getInstance().setBuffIndex(m_index);
      }
      
      public function update(param1:int) : void
      {
         m_mcQuality1.gotoAndStop(1);
         m_mcQuality2.gotoAndStop(1);
         var _loc2_:Array = TimeTravelCorridorControl.getInstance().getAttrInfoByBuffId(param1);
         m_mcType.gotoAndStop(_loc2_[0]);
         m_mcQuality1.visible = _loc2_[1] == 0;
         m_mcQuality2.visible = _loc2_[1] == 1;
         m_txtDesc.text = ATTR[int(_loc2_[0] - 1)] + "+" + _loc2_[2];
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_content.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_content.filters = null;
      }
      
      public function clearSelectEff() : void
      {
         if(m_index != TimeTravelCorridorControl.getInstance().m_buffIndex)
         {
            m_mcQuality1.gotoAndStop(1);
            m_mcQuality2.gotoAndStop(1);
         }
         else
         {
            m_mcQuality1.gotoAndStop(2);
            m_mcQuality2.gotoAndStop(2);
         }
      }
   }
}

