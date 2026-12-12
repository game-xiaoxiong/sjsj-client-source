package func.fireWork
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class OnlineRewardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcHad:MovieClip;
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      private var m_gridReward:F_absGrid;
      
      private var m_txtNum:TextField;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_data:Object;
      
      private var rewardIdList:Array;
      
      private var m_list:Array;
      
      public function OnlineRewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_data = FireWorkControl.getInstance().getRewardDataById(1);
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_gridReward = new F_absGrid(0,m_content["fla_mcIcon"]);
         m_txtNum = m_content["fla_txtNum"];
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
         rewardIdList = CommonUtils.readRewardArrFromXML(m_data["OnlineReward" + m_index]);
         var _loc1_:PropBaseData = rewardIdList[0];
         m_gridReward.addOrUpdateIcon(_loc1_);
         m_txtNum.text = "X" + _loc1_.curHeapNum;
         m_txtNum.mouseEnabled = false;
         m_content.buttonMode = true;
         m_content.addEventListener("click",onGetGridReward);
      }
      
      public function update() : void
      {
         m_list = FireWorkControl.getInstance().m_onlineRewardList;
         if(m_list.length > 0)
         {
            m_mcHad.visible = m_list[m_index - 1] == 1;
         }
         var _loc4_:String = m_data["OnlineTime"];
         var _loc1_:Array = _loc4_.split(",");
         var _loc3_:int = int(_loc1_[m_index - 1]) * 60;
         var _loc2_:int = FireWorkControl.getInstance().m_onlineTime + FireWorkControl.getInstance().m_deltaTime / 1000;
         if(_loc2_ >= _loc3_)
         {
            m_content.filters = null;
            m_mcRedPoint.visible = m_list[m_index - 1] != 1;
         }
         else
         {
            m_content.filters = ColorTool.FILTER_GREY_COLOR;
            m_mcRedPoint.visible = false;
         }
      }
      
      private function onGetGridReward(param1:MouseEvent) : void
      {
         FireWorkSend.requestOnlineReward(m_index);
      }
   }
}

