package newFunc.newPlayerSave2
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.newPlayerSave.NewPlayerSaveControl;
   import newFunc.newPlayerSave.NewPlayerSaveSend;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   import utils.LinkUtils;
   
   public class NPSTaskItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_txtDesc:TextField;
      
      private var m_txtPro:TextField;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcFinish:MovieClip;
      
      private var m_btnGo:SimpleButton;
      
      private var m_btnGet:SimpleButton;
      
      private var m_data:Object;
      
      public function NPSTaskItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_gridVec.push(new F_absGrid(0,m_content["fla_grid" + (_loc1_ + 1)]));
            _loc1_++;
         }
         m_txtDesc = m_content["fla_txtDesc"];
         m_mcProgress = m_content["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_txtPro = m_mcProgress["fla_mcPercentage"];
         m_mcFinish = m_content["fla_mcHad"];
         m_mcFinish.visible = false;
         m_btnGo = m_content["fla_btnGo"];
         m_btnGo.addEventListener("click",onGo);
         m_btnGet = m_content["fla_btnGetReward"];
         m_btnGet.addEventListener("click",onGet);
         m_btnGet.visible = false;
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         LinkUtils.gotoTask(int(m_data["goType"]),int(m_data["GoParam"]));
         NewPlayerSaveControl.getInstance().closePanel();
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         NewPlayerSaveSend.requestTaskReward(int(m_data["SN"]));
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Object = null;
         var _loc9_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc7_:PropBaseData = null;
         m_mcProgress.gotoAndStop(1);
         m_mcFinish.visible = false;
         m_btnGo.visible = true;
         m_btnGet.visible = false;
         var _loc6_:int = NewPlayerSaveControl.getInstance().m_currentTaskType;
         var _loc8_:Array = NewPlayerSaveControl.getInstance().taskArr;
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc8_.length)
         {
            _loc1_ = NewPlayerSaveControl.getInstance().getTaskData(_loc8_[_loc5_][0]);
            if(int(_loc1_["TaskType"]) == _loc6_)
            {
               _loc2_.push(_loc8_[_loc5_]);
            }
            _loc5_++;
         }
         if(_loc2_[m_index - 1])
         {
            m_data = NewPlayerSaveControl.getInstance().getTaskData(_loc2_[m_index - 1][0]);
            m_txtPro.text = _loc2_[m_index - 1][1] + "/" + m_data["Progress"];
            m_mcFinish.visible = _loc2_[m_index - 1][2] == 1;
            m_btnGo.visible = _loc2_[m_index - 1][1] < int(m_data["Progress"]);
            m_btnGet.visible = _loc2_[m_index - 1][2] == 0 && _loc2_[m_index - 1][1] >= int(m_data["Progress"]);
            _loc9_ = _loc2_[m_index - 1][1] / int(m_data["Progress"]) * 100;
            m_mcProgress.gotoAndStop(_loc9_);
            _loc3_ = CommonUtils.readRewardArrFromXML(m_data["RewardList"]);
            _loc4_ = 0;
            while(_loc4_ < 2)
            {
               _loc7_ = _loc3_[_loc4_];
               m_gridVec[_loc4_].addOrUpdateIcon(_loc7_);
               _loc4_++;
            }
            m_txtDesc.text = m_data["Desc"];
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

