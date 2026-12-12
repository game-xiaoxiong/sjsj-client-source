package func.doubleMaterial
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import newFunc.ActivitySend;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   import utils.StringUtil;
   
   public class GridItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_data:Object;
      
      private var m_evtName:String;
      
      private var m_mcHad:MovieClip;
      
      private var m_gridReward:F_absGrid;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_score:int;
      
      public function GridItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_gridReward = new F_absGrid(0,m_content["fla_grid"]);
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         m_gridReward.addEventListener("click",onGetGridReward);
         m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
      }
      
      public function setBaseData(param1:Object, param2:String) : void
      {
         m_data = param1;
         m_evtName = param2;
      }
      
      private function onGetGridReward(param1:MouseEvent) : void
      {
         var _loc2_:String = m_evtName;
         if("LABORGLORY" === _loc2_)
         {
            ActivitySend.requestDoubleMaterialReward(m_index);
         }
      }
      
      public function update(param1:Array, param2:int) : void
      {
         var _loc5_:int = 0;
         m_mcHad.visible = false;
         m_mcRedPoint.visible = false;
         m_gridReward.content.filters = ColorTool.FILTER_GREY_COLOR;
         var _loc4_:Array = CommonUtils.readRewardArrFromXML(m_data["RewardList"]);
         var _loc3_:Vector.<PropBaseData> = StringUtil.readRewardVecFromXML(m_data["RewardList"]);
         m_gridReward.addOrUpdateIcon(_loc3_[0]);
         m_score = m_data["Cnt"];
         if(param2 >= m_score)
         {
            m_mcRedPoint.visible = true;
            m_gridReward.content.filters = null;
         }
         if(param1 != null)
         {
            _loc5_ = 0;
            while(_loc5_ < param1.length)
            {
               if(param1[_loc5_] == m_data["Id"])
               {
                  m_mcHad.visible = true;
                  m_mcRedPoint.visible = false;
                  m_gridReward.content.filters = null;
               }
               _loc5_++;
            }
         }
      }
   }
}

