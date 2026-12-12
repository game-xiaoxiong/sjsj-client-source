package func.ThirteenHours
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class ProgressItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_btnGet:SimpleButton;
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      private var _proState:int = 0;
      
      public function ProgressItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_grid1 = new F_absGrid(0,m_content["fla_grid1"]);
         m_grid2 = new F_absGrid(0,m_content["fla_grid2"]);
         m_btnGet = m_content["fla_btnGet"] as SimpleButton;
         m_btnGet.addEventListener("click",click);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
      }
      
      private function click(param1:MouseEvent) : void
      {
         AutumnHarvestFruitSend.requestAutumnHarvestFruitReward(_proState);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_content.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_content.filters = null;
      }
      
      public function setVisible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         if(m_index == 0)
         {
            _proState = 50;
         }
         else
         {
            _proState = 100;
         }
         var _loc4_:Object = ThirteenHoursControl.getInstance().getAutumnHarvestFruitDataById(1);
         var _loc1_:Array = [];
         if(m_index == 0)
         {
            _loc1_ = CommonUtils.readRewardArrFromXML(_loc4_["ProgressReward1"]);
         }
         else
         {
            _loc1_ = CommonUtils.readRewardArrFromXML(_loc4_["ProgressReward2"]);
         }
         var _loc2_:PropBaseData = _loc1_[0];
         var _loc3_:PropBaseData = _loc1_[1];
         m_grid1.addOrUpdateIcon(_loc2_);
         m_grid2.addOrUpdateIcon(_loc3_);
         var _loc6_:Array = ThirteenHoursControl.getInstance().m_clockList;
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            if(_loc6_[_loc5_][0] == _proState)
            {
               m_btnGet.visible = _loc6_[_loc5_][1] == 0;
            }
            _loc5_++;
         }
         if(ThirteenHoursControl.getInstance().m_progressClock >= int(_proState * 10))
         {
            m_btnGet.filters = null;
         }
         else
         {
            m_btnGet.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
   }
}

