package newFunc.qiHunPass
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.qiHunPass.data.QiHunPassSend;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   
   public class QiHunPassRewardItem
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
      
      private var m_list:Array;
      
      public function QiHunPassRewardItem(param1:MovieClip, param2:int)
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
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_gridVec.push(new F_absGrid(0,m_content["fla_grid" + _loc1_]));
            _loc1_++;
         }
         m_txtDesc = m_content["fla_txtDesc"];
         m_mcProgress = m_content["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_txtPro = m_mcProgress["fla_mcPercentage"];
         m_mcFinish = m_content["fla_mcHad"];
         m_mcFinish.visible = false;
         m_btnGet = m_content["fla_btnGetReward"];
         m_btnGet.visible = false;
         m_btnGet.addEventListener("click",onGet);
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         if(m_data)
         {
            QiHunPassSend.requestGetChallengRewardData(int(m_data["SN"]));
         }
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_gridVec[_loc2_].render(param1);
            _loc2_++;
         }
      }
      
      public function update(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc6_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         m_data = param1;
         m_list = QiHunPassControl.getInstance().m_taskRewardList;
         if(m_data)
         {
            m_txtDesc.text = m_data["Desc"];
            _loc3_ = 0;
            _loc8_ = 0;
            _loc2_ = CommonUtils.readRewardArrFromXML(String(m_data["RewardList"]));
            _loc4_ = 0;
            while(_loc4_ < m_gridVec.length)
            {
               _loc6_ = _loc2_[_loc4_];
               m_gridVec[_loc4_].addOrUpdateIcon(_loc6_);
               _loc4_++;
            }
            if(m_list)
            {
               _loc5_ = 0;
               while(_loc5_ < m_list.length)
               {
                  if(m_list[_loc5_][0] == int(m_data["SN"]))
                  {
                     _loc3_ = int(m_list[_loc5_][1]);
                     _loc8_ = int(m_list[_loc5_][2]);
                  }
                  _loc5_++;
               }
            }
            _loc7_ = _loc3_ / int(m_data["Progress"]) * 100;
            m_mcProgress.gotoAndStop(_loc7_);
            m_mcFinish.visible = _loc8_ == 1;
            m_btnGet.visible = _loc8_ == 0 && _loc3_ >= int(m_data["Progress"]);
            m_txtPro.text = _loc3_ + "/" + m_data["Progress"];
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

