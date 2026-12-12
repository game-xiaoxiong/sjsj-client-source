package func.yunTai
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   import utils.LinkUtils;
   
   public class YTTaskItem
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
      
      public function YTTaskItem(param1:MovieClip, param2:int)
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
         while(_loc1_ < 1)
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
         YunTaiControl.getInstance().closePanel();
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         YunTaiSend.requestTaskReward(int(m_data["SN"]));
      }
      
      public function update() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:PropBaseData = null;
         var _loc5_:int = 0;
         m_content.visible = false;
         m_mcProgress.gotoAndStop(1);
         m_mcFinish.visible = false;
         m_btnGo.visible = true;
         m_btnGet.visible = false;
         var _loc4_:Array = YunTaiControl.getInstance().m_taskRewardList;
         if(_loc4_ != null)
         {
            if(_loc4_[m_index - 1])
            {
               m_data = YunTaiControl.getInstance().getTask(_loc4_[m_index - 1][0]);
               _loc1_ = CommonUtils.readRewardArrFromXML(m_data["RewardList"]);
               _loc2_ = 0;
               while(_loc2_ < 1)
               {
                  _loc3_ = _loc1_[_loc2_];
                  m_gridVec[_loc2_].addOrUpdateIcon(_loc3_);
                  _loc2_++;
               }
               m_txtDesc.text = m_data["Desc"];
               m_txtPro.text = _loc4_[m_index - 1][1] + "/" + m_data["Progress"];
               m_btnGet.visible = _loc4_[m_index - 1][2] == 0 && _loc4_[m_index - 1][1] >= m_data["Progress"];
               m_mcFinish.visible = _loc4_[m_index - 1][2] == 1;
               m_btnGo.visible = _loc4_[m_index - 1][1] < int(m_data["Progress"]);
               _loc5_ = _loc4_[m_index - 1][1] / int(m_data["Progress"]) * 100;
               m_mcProgress.gotoAndStop(_loc5_);
               m_content.visible = true;
            }
         }
      }
   }
}

