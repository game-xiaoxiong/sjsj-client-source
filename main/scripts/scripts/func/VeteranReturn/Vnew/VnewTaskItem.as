package func.VeteranReturn.Vnew
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   import utils.LinkUtils;
   
   public class VnewTaskItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_txtDesc:TextField;
      
      private var m_txtPro:TextField;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcFinish:MovieClip;
      
      private var m_btnGo:SimpleButton;
      
      private var m_data:Object;
      
      public function VnewTaskItem(param1:MovieClip, param2:int)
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
         while(_loc1_ < 3)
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
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         LinkUtils.gotoTask(int(m_data["goType"]),int(m_data["GoParam"]));
         VeteranReturnNewControl.getInstance().closePanel();
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         m_mcProgress.gotoAndStop(1);
         var _loc5_:Array = VeteranReturnNewControl.getInstance().m_receiveDayTaskArr;
         m_data = VeteranReturnNewControl.getInstance().getTaskDataById(m_index);
         var _loc1_:Array = CommonUtils.readRewardArrFromXML(m_data["RewardList"]);
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc4_ = _loc1_[_loc2_];
            m_gridVec[_loc2_].addOrUpdateIcon(_loc4_);
            _loc2_++;
         }
         m_txtDesc.text = m_data["Desc"];
         m_mcFinish.visible = false;
         m_btnGo.visible = true;
         _loc3_ = 0;
         while(_loc3_ < _loc5_.length)
         {
            if(_loc5_[_loc3_][0] == m_index)
            {
               m_txtPro.text = _loc5_[_loc3_][1] + "/" + m_data["Progress"];
               m_mcFinish.visible = _loc5_[_loc3_][2] == 1;
               m_btnGo.visible = _loc5_[_loc3_][1] < int(m_data["Progress"]);
               _loc6_ = _loc5_[_loc3_][1] / int(m_data["Progress"]) * 100;
               m_mcProgress.gotoAndStop(_loc6_);
            }
            _loc3_++;
         }
      }
   }
}

