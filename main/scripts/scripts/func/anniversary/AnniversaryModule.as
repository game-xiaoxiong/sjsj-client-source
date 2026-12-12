package func.anniversary
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import data.taskData.TaskDataUtil;
   import func.anniversary.GPPresent.AnniversaryGPData;
   import func.anniversary.blessingWall.AnniversaryBlessingData;
   import func.anniversary.blessingWall.AnniversaryChooseBlessingPanel;
   import func.anniversary.blessingWall.AnniversaryVoteData;
   import func.anniversary.handBookTask.AnniversaryHandBookControl;
   import func.blessingWall.OneBlessingData;
   import net.protocol.anniversary.Send;
   import ui.PopUpControl;
   import ui.newReward.RewardControl;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class AnniversaryModule
   {
      
      private static const REQUEST_VOTE_COOLDOWN:int = 300;
      
      private static const BLESS_COOLDOWN:int = 10;
      
      public static const REFRESH_ALL:int = 0;
      
      public static const REFRESH_BLESSING_HALL:int = 1;
      
      public static const REFRESH_HAND_BOOK:int = 2;
      
      public static const REFRESH_PUZZLE:int = 3;
      
      public static const REFRESH_GP_PRESENT:int = 4;
      
      public static const REFRESH_CHOOSE_BLESSING:int = 5;
      
      private static var m_instance:AnniversaryModule;
      
      private var m_panel:AnniversaryPanel;
      
      private var m_chooseBlessingPanel:AnniversaryChooseBlessingPanel;
      
      private var m_blessingData:AnniversaryBlessingData;
      
      private var m_gpData:AnniversaryGPData;
      
      private var m_requestVoteTimeStamp:int;
      
      private var m_monthDescribeArr:Array;
      
      private var m_blessingWallArr:Array;
      
      private var m_blessCD:int;
      
      private var m_blessingRewardArr:Array;
      
      public function AnniversaryModule()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         m_blessingData = new AnniversaryBlessingData();
         m_gpData = new AnniversaryGPData();
         initMonthDescribe();
         initBlessingRewardArr();
         initBlessingWallArr();
      }
      
      public static function getInstance() : AnniversaryModule
      {
         if(!m_instance)
         {
            m_instance = new AnniversaryModule();
         }
         return m_instance;
      }
      
      public function openChooseBlessPanel() : void
      {
         if(!m_chooseBlessingPanel)
         {
            m_chooseBlessingPanel = new AnniversaryChooseBlessingPanel();
         }
         m_chooseBlessingPanel.show();
      }
      
      private function initMonthDescribe() : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         if(m_monthDescribeArr)
         {
            return;
         }
         m_monthDescribeArr = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAnniversaryMonth");
         _loc2_ = 1;
         while(_loc2_ <= 12)
         {
            if(_loc1_[_loc2_])
            {
               _loc3_ = TaskDataUtil.convertTextColor(_loc1_[_loc2_].UpdateDescribe);
               while(_loc3_.indexOf("\\n") != -1)
               {
                  _loc3_ = _loc3_.replace("\\n","<br>");
               }
               trace("text:",_loc3_);
               m_monthDescribeArr[_loc2_] = _loc3_;
            }
            _loc2_++;
         }
      }
      
      private function initBlessingRewardArr() : void
      {
         var _loc2_:int = 0;
         if(m_blessingRewardArr)
         {
            return;
         }
         m_blessingRewardArr = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propBlessingReward");
         _loc2_ = 1;
         while(_loc2_ <= 14)
         {
            if(_loc1_[_loc2_])
            {
               m_blessingRewardArr[_loc2_] = CommonUtils.readRewardArrFromXML(_loc1_[_loc2_].RewardList);
            }
            _loc2_++;
         }
      }
      
      public function getRewardByDay(param1:int) : PropBaseData
      {
         if(this.m_blessingRewardArr && this.m_blessingRewardArr[param1])
         {
            return this.m_blessingRewardArr[param1][0];
         }
         return null;
      }
      
      public function getMonthDescribe(param1:int) : String
      {
         return this.m_monthDescribeArr[param1];
      }
      
      private function initBlessingWallArr() : void
      {
         var _loc2_:int = 0;
         if(!m_blessingWallArr)
         {
            m_blessingWallArr = [];
         }
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propAnniversaryBlessingWall");
         _loc2_ = 1;
         while(_loc2_ <= 24)
         {
            if(_loc1_[_loc2_])
            {
               m_blessingWallArr[_loc2_] = _loc1_[_loc2_].BlessingWord;
            }
            _loc2_++;
         }
      }
      
      public function getBlessing(param1:int) : String
      {
         return this.m_blessingWallArr[param1];
      }
      
      public function get blessingData() : AnniversaryBlessingData
      {
         return this.m_blessingData;
      }
      
      public function get gpData() : AnniversaryGPData
      {
         return this.m_gpData;
      }
      
      public function receiveGPInfo(param1:int, param2:int, param3:Boolean) : void
      {
         this.m_gpData.hasGetReward = param3;
         this.m_gpData.hasGPDays = param2;
         this.m_gpData.restDay = param1;
         this.refresh(4);
      }
      
      public function receiveBlessingData(param1:Array, param2:Array, param3:Array, param4:Array, param5:int, param6:int) : void
      {
         this.m_blessingData.voteTime = param1;
         this.m_blessingData.blessingReward = param2;
         this.m_blessingData.blessingTimeStamp = param5;
         this.m_blessingData.blessingCount = param6;
         this.refresh();
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new AnniversaryPanel();
         }
         this.requestAnniversaryVoteInfo();
         m_panel.show();
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
         AnniversaryHandBookControl.getInstance().closePuzzleRewardPanel();
      }
      
      public function openToPage(param1:int) : void
      {
         if(!m_panel)
         {
            m_panel = new AnniversaryPanel();
         }
         m_panel.setPage(param1);
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         else
         {
            PopUpControl.switchWindowToTop(m_panel);
         }
      }
      
      private function refresh(param1:int = 0) : void
      {
         if(this.m_panel && this.m_panel.isPopUp)
         {
            this.m_panel.refresh(param1);
         }
         if(this.m_chooseBlessingPanel && this.m_chooseBlessingPanel.isPopUp)
         {
            if(param1 == 0 || param1 == 5)
            {
               this.m_chooseBlessingPanel.refresh();
            }
         }
      }
      
      public function requestVote(param1:int, param2:int) : void
      {
         Send.requestVote(param1,param2 + 1);
      }
      
      public function receiveVoteSuccess(param1:int, param2:int) : void
      {
         var _loc3_:AnniversaryVoteData = this.m_blessingData.voteDataArr[param1] as AnniversaryVoteData;
         if(!_loc3_)
         {
            _loc3_ = new AnniversaryVoteData();
            this.m_blessingData.voteDataArr[param1] = _loc3_;
         }
         var _loc4_:Array = _loc3_.voteArr;
         _loc4_[param2] = int(_loc4_[param2]) + 1;
         _loc3_.voteArr = _loc4_;
         this.refresh(1);
      }
      
      public function requestAnniversaryAllInfo() : void
      {
         Send.requestGetAnniversaryData();
      }
      
      public function requestGPGiftInfo() : void
      {
         Send.requestGPGiftInfo();
      }
      
      public function requestGPGiftReward() : void
      {
         Send.requestGPGiftReward();
      }
      
      public function requestAnniversaryVoteInfo() : void
      {
         if(m_requestVoteTimeStamp + 300 > DateManage.getInstance().getTime().time / 1000 && m_requestVoteTimeStamp < DateManage.getInstance().getTime().time / 1000)
         {
            return;
         }
         Send.requestAnniversaryVoteInfo();
         m_requestVoteTimeStamp = DateManage.getInstance().getTime().time / 1000;
      }
      
      public function receiveVoteData(param1:Array) : void
      {
         this.m_blessingData.voteDataArr = param1;
         this.refresh(1);
      }
      
      public function addBlessingWord(param1:OneBlessingData) : void
      {
         this.m_blessingData.addWord(param1);
      }
      
      public function requestBlessingArr() : void
      {
         Send.requestBlessingArr();
      }
      
      public function requestBlessingReward(param1:int) : void
      {
         Send.requestBlessing(param1);
      }
      
      public function requestCommitBless(param1:int) : void
      {
         if(m_blessCD < DateManage.getInstance().getTime().time / 1000 && m_blessCD + 10 > DateManage.getInstance().getTime().time / 1000)
         {
            PromptControl.getInstance().autoDestroyText("祝福之后先休息十秒再进行祝福吧");
            return;
         }
         Send.requestCommitBless(param1);
         m_blessCD = DateManage.getInstance().getTime().time / 1000;
      }
      
      public function receiveBlessingRewardSuccess(param1:int) : void
      {
         var _loc2_:PropBaseData = this.getRewardByDay(param1);
         if(_loc2_)
         {
            RewardControl.getInstance().showRewardHint(_loc2_,"");
         }
      }
      
      public function receivePuzzleRewardReturn(param1:int) : void
      {
         if(param1 != 0)
         {
            this.refresh(3);
         }
      }
   }
}

