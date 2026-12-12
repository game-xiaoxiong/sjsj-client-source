package func.ThirteenHours
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitControl;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import uiComponent.grid.F_absGrid;
   import utils.LinkUtils;
   import utils.StringUtil;
   
   public class ChangleItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcItem:MovieClip;
      
      private var m_txtDesc:TextField;
      
      private var m_gridReward:F_absGrid;
      
      private var m_btnGetReward:SimpleButton;
      
      private var m_btnGo:SimpleButton;
      
      private var m_mcHad:MovieClip;
      
      private var m_mcLog:MovieClip;
      
      private var filter:Array = [new GlowFilter(16777215,0.4,20,20,6,1,true)];
      
      private var m_data:Object;
      
      private var m_taskId:int;
      
      public function ChangleItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcItem = m_content["fla_mcItem"];
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_txtDesc = m_mcItem["fla_txtDescribe"];
         m_gridReward = new F_absGrid(0,m_mcItem["fla_grid"]);
         m_btnGetReward = m_mcItem["fla_btnGetReward"];
         m_btnGetReward.visible = false;
         m_btnGetReward.addEventListener("click",onRewardClickHandler);
         m_btnGo = m_mcItem["fla_btnGo"];
         m_btnGo.addEventListener("click",onGoClickHandler);
         m_mcHad = m_mcItem["fla_mcHad"];
         m_mcHad.visible = false;
         if(m_index != 2)
         {
            m_mcLog = m_mcItem["fla_mcLog"];
         }
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:PropBaseData = null;
         var _loc4_:Array = ThirteenHoursControl.getInstance().m_taskList;
         var _loc1_:Array = [];
         m_btnGo.visible = true;
         m_btnGetReward.visible = false;
         m_mcHad.visible = false;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            if(_loc3_ == m_index - 1)
            {
               m_data = AutumnHarvestFruitControl.getInstance().getTaskCFG(_loc4_[_loc3_][0]);
               _loc1_ = _loc4_[_loc3_];
            }
            _loc3_++;
         }
         if(m_data)
         {
            m_txtDesc.text = m_data["Desc"];
            m_taskId = m_data["SN"];
            _loc2_ = StringUtil.extractStringToIntArray(m_data["RewardList"]);
            _loc5_ = GameData.g_propList.getProp(_loc2_[0]);
            if(_loc5_)
            {
               _loc5_.curHeapNum = _loc2_[1];
            }
            m_gridReward.addOrUpdateIcon(_loc5_);
            if(_loc1_.length > 0)
            {
               m_btnGo.visible = _loc1_[1] < int(m_data["Progress"]);
               m_btnGetReward.visible = _loc1_[1] >= int(m_data["Progress"]) && _loc1_[2] == 0;
               m_mcHad.visible = _loc1_[2] == 1;
            }
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
      
      private function onRewardClickHandler(param1:MouseEvent) : void
      {
         AutumnHarvestFruitSend.requestAutumnHarvestFruitTaskReward(m_taskId);
      }
      
      private function onGoClickHandler(param1:MouseEvent) : void
      {
         if(!int(m_data["isClosePanel"]))
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("NEW_CLOSE_PANEL"));
         }
         LinkUtils.gotoTask(int(m_data["goType"]),int(m_data["GoParam"]));
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_mcItem.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_mcItem.filters = null;
      }
   }
}

