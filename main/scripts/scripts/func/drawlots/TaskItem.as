package func.drawlots
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.xiLeYuanXiao.XiLeYuanXiaoControl;
   import func.xiLeYuanXiao.XiLeYuanXiaoSend;
   import uiComponent.grid.F_absGrid;
   import utils.LinkUtils;
   import utils.StringUtil;
   
   public class TaskItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_data:Object;
      
      private var m_txtDesc:TextField;
      
      private var m_txtReward:TextField;
      
      private var m_mcHad:MovieClip;
      
      private var m_btnGo:SimpleButton;
      
      private var m_btnGet:SimpleButton;
      
      private var m_curProgress:int;
      
      private var m_rewardState:int;
      
      private var m_grid:F_absGrid;
      
      private var m_grid1:F_absGrid;
      
      public function TaskItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_data = DrawLotsControl.getInstance().getTaskDataById(m_index);
         m_txtDesc = m_content["fla_txtDesc"];
         m_txtDesc.text = "";
         m_btnGo = m_content["fla_btnGo"];
         m_btnGo.addEventListener("click",onGo);
         m_btnGet = m_content["fla_btnReward"];
         m_btnGet.addEventListener("click",onGetReward);
         m_btnGet.visible = false;
         m_mcHad = m_content["fla_mcHad"];
         m_mcHad.visible = false;
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         var _loc2_:Array = StringUtil.extractStringToArrayInArray(m_data["RewardList"]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(_loc2_[0][0]);
         _loc1_.curHeapNum = _loc2_[0][1];
         m_grid.addOrUpdateIcon(_loc1_);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = XiLeYuanXiaoControl.getInstance().m_taskList;
         if(_loc2_.length > 0)
         {
            _loc1_ = 0;
            while(_loc1_ < _loc2_.length)
            {
               if(_loc2_[_loc1_][0] == int(m_data["SN"]))
               {
                  m_curProgress = _loc2_[_loc1_][1];
                  m_rewardState = _loc2_[_loc1_][2];
               }
               _loc1_++;
            }
         }
         m_txtDesc.text = m_data["Desc"] + "(" + m_curProgress + "/" + m_data["Progress"] + ")";
         m_btnGo.visible = m_curProgress < int(m_data["Progress"]);
         m_btnGet.visible = m_rewardState == 0 && m_curProgress >= int(m_data["Progress"]);
         m_mcHad.visible = m_rewardState;
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         LinkUtils.gotoTask(m_data["goType"],m_data["GoParam"]);
         XiLeYuanXiaoControl.getInstance().closePanel();
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         XiLeYuanXiaoSend.requestGetTaskReward(m_index);
      }
   }
}

