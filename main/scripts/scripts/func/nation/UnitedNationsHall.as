package func.nation
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.nation.hall.OneUnitedNationsRankRewardItem;
   import func.nation.hall.UnitedNationsRankRewardInfo;
   import net.protocol.nation.Send;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class UnitedNationsHall
   {
      
      private static const REWARD_COUNT:int = 6;
      
      private var m_content:MovieClip;
      
      private var m_mcIconHolder:MovieClip;
      
      private var m_btnGetReward:F_button;
      
      private var m_mcAlreadyGet:MovieClip;
      
      private var m_rankVec:Vector.<OneUnitedNationsRankRewardItem>;
      
      private var m_btnShowRank:F_button;
      
      private var m_btnGO:F_button;
      
      private var m_btnGoldRank:F_button;
      
      private var m_textMyHonor:F_label;
      
      private var m_textTitle:F_label;
      
      private var m_mcLastReward:MovieClip;
      
      private var m_textLastDescribe:F_label;
      
      private var m_textHonorDescribe:F_label;
      
      private var m_textRestDonate:F_label;
      
      private var m_textRestTask:F_label;
      
      private var m_textLastWeekDescribe:F_label;
      
      private var m_textTodayContribute:F_label;
      
      private var m_hasRefreshReward:Boolean = false;
      
      private var m_lastRewardId:int;
      
      public function UnitedNationsHall(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      public function get lastRewardId() : int
      {
         return m_lastRewardId;
      }
      
      public function set lastRewardId(param1:int) : void
      {
         m_lastRewardId = param1;
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_mcIconHolder = m_content["fla_mcIconHolder"] as MovieClip;
         m_rankVec = new Vector.<OneUnitedNationsRankRewardItem>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_rankVec.push(new OneUnitedNationsRankRewardItem(m_content["fla_mcRank" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            _loc1_++;
         }
         m_btnShowRank = new F_button(m_content["fla_btnShowRank"] as SimpleButton);
         m_btnGO = new F_button(m_content["fla_btnGO"] as SimpleButton);
         m_btnGoldRank = new F_button(m_content["fla_btnGoldRank"] as SimpleButton);
         m_textMyHonor = new F_label(m_content["fla_textMyHonor"] as TextField);
         m_mcLastReward = m_content["fla_mcLastReward"];
         m_textTitle = new F_label(m_mcLastReward["fla_textTitle"] as TextField);
         m_btnGetReward = new F_button(m_mcLastReward["fla_btnGetReward"] as SimpleButton);
         m_mcAlreadyGet = m_mcLastReward["fla_mcAlreadyGet"] as MovieClip;
         m_textLastWeekDescribe = new F_label(m_mcLastReward["fla_textLastWeekDescribe"] as TextField);
         m_textLastDescribe = new F_label(m_content["fla_textLastDescribe"] as TextField);
         m_textHonorDescribe = new F_label(m_content["fla_textHonorDescribe"] as TextField);
         m_textRestDonate = new F_label(m_content["fla_textRestDonate"] as TextField);
         m_textRestTask = new F_label(m_content["fla_textRestTask"] as TextField);
         m_textTodayContribute = new F_label(m_content["fla_textTodayContribute"] as TextField);
         m_btnShowRank.addEventListener("click",onShowRank);
         m_btnGO.addEventListener("click",onGoToTask);
         m_btnGoldRank.addEventListener("click",onShowGoldRank);
         m_btnGetReward.addEventListener("click",onGetReward);
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         trace("申请获取");
         Send.requestGetWeekReward(this.m_lastRewardId);
      }
      
      private function onShowRank(param1:MouseEvent) : void
      {
         UnitedNationsModule.getInstance().openNormalRankPanel();
      }
      
      private function onGoToTask(param1:MouseEvent) : void
      {
         UnitedNationsModule.getInstance().switchTab(2,2);
      }
      
      private function onShowGoldRank(param1:MouseEvent) : void
      {
         UnitedNationsModule.getInstance().openGoldenRankPanel();
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
      
      public function refresh(param1:int) : void
      {
         if(param1 == 1 || param1 == 0)
         {
            this.refreshReward();
            this.refreshInfo();
         }
      }
      
      private function refreshReward() : void
      {
         var _loc1_:int = 0;
         if(!m_hasRefreshReward)
         {
            m_hasRefreshReward = true;
            _loc1_ = 0;
            while(_loc1_ < 6)
            {
               this.m_rankVec[_loc1_].refresh();
               _loc1_++;
            }
         }
      }
      
      private function refreshInfo() : void
      {
         this.refreshLastWeek();
         this.refreshCurrentInfo();
         this.refreshContributeInfo();
      }
      
      private function refreshLastWeek() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:UnitedNationsRankRewardInfo = null;
         var _loc8_:Boolean = false;
         var _loc6_:int = int(UnitedNationsModule.getInstance().priData[8]);
         var _loc4_:int = int(UnitedNationsModule.getInstance().priData[12]);
         if(!UnitedNationsModule.getInstance().getGoldenRankInfoByIndex(1))
         {
            this.m_btnGoldRank.visible = false;
         }
         else
         {
            this.m_btnGoldRank.visible = true;
         }
         if(_loc6_ < 0 || _loc4_ <= 0)
         {
            this.m_mcLastReward.visible = false;
            this.m_textLastDescribe.visible = true;
         }
         else if(_loc6_ == 0)
         {
            this.m_mcLastReward.visible = false;
            this.m_textLastDescribe.visible = true;
         }
         else
         {
            this.m_mcLastReward.visible = true;
            this.m_textLastDescribe.visible = false;
            _loc3_ = int(UnitedNationsModule.getInstance().priData[1]);
            _loc1_ = UnitedNationsXMLData.getInstance().getAddedGloryByWeekCountry(7,_loc3_);
            if(_loc6_ >= _loc1_)
            {
               if(_loc6_ == _loc4_)
               {
                  _loc7_ = 100;
               }
               else
               {
                  _loc7_ = 99;
               }
            }
            else
            {
               _loc7_ = 100 * _loc6_ / _loc1_;
            }
            if(_loc7_ > 100)
            {
               _loc7_ = 100;
            }
            this.m_textLastWeekDescribe.text = "上周国家贡献超越了" + _loc7_ + "%玩家，国家奖予你";
            _loc5_ = 0;
            while(_loc5_ < 6)
            {
               _loc2_ = UnitedNationsXMLData.getInstance().getRankRewardById(_loc5_ + 1);
               if(_loc2_.lowLimit <= _loc7_)
               {
                  m_lastRewardId = _loc5_ + 1;
                  this.m_textTitle.text = _loc2_.describe;
                  break;
               }
               _loc5_++;
            }
            _loc8_ = UnitedNationsModule.getInstance().hasGetWeekReward;
            if(_loc8_)
            {
               this.m_btnGetReward.visible = false;
               m_mcAlreadyGet.visible = true;
            }
            else
            {
               this.m_btnGetReward.visible = true;
               m_mcAlreadyGet.visible = false;
            }
         }
      }
      
      private function refreshCurrentInfo() : void
      {
         var _loc6_:int = 0;
         var _loc3_:int = int(UnitedNationsModule.getInstance().priData[1]);
         var _loc1_:int = int(UnitedNationsModule.getInstance().priData[7]);
         this.m_textMyHonor.text = _loc1_.toString();
         var _loc2_:int = int(UnitedNationsModule.getInstance().priData[11]);
         var _loc4_:int = int(DateManage.getInstance().getCheckedTime().dayUTC);
         if(_loc4_ == 0)
         {
            _loc4_ = 7;
         }
         var _loc5_:int = UnitedNationsXMLData.getInstance().getAddedGloryByWeekCountry(_loc4_,_loc3_);
         if(_loc2_ >= _loc5_)
         {
            if(_loc1_ >= _loc5_)
            {
               if(_loc1_ == _loc2_)
               {
                  _loc6_ = 100;
               }
               else
               {
                  _loc6_ = 99;
               }
            }
            else
            {
               _loc6_ = _loc1_ * 100 / _loc5_;
            }
         }
         else
         {
            _loc6_ = _loc1_ * 100 / _loc2_;
         }
         if(_loc6_ > 100)
         {
            _loc6_ = 100;
         }
         if(_loc2_ > 0)
         {
            this.m_textHonorDescribe.text = "您现在的贡献超越了" + _loc6_ + "%的玩家。";
         }
         else
         {
            this.m_textHonorDescribe.text = "";
         }
      }
      
      private function refreshContributeInfo() : void
      {
         var _loc4_:int = UnitedNationsModule.getInstance().restDonateCount;
         var _loc2_:int = UnitedNationsModule.getInstance().totalDonateCount;
         var _loc1_:int = UnitedNationsModule.getInstance().restContributeCount;
         var _loc3_:int = UnitedNationsModule.getInstance().totalContributeCount;
         this.m_textRestDonate.text = _loc2_ - _loc4_ + "/" + _loc2_;
         this.m_textRestTask.text = _loc3_ - _loc1_ + "/" + _loc3_;
         this.m_btnGO.visible = true;
         this.m_textTodayContribute.visible = false;
      }
   }
}

