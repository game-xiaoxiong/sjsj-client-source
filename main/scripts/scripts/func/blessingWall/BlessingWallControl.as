package func.blessingWall
{
   import cfg.Global;
   import control.prompt.IPromptMessage;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import func.signIn.PromptMsgBlessReward;
   import net.protocol.blessing.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class BlessingWallControl
   {
      
      private static const BLESS_COOLDOWN:int = 10;
      
      private static var m_instance:BlessingWallControl;
      
      private var m_blessingWallArr:Array;
      
      private var m_blessingData:BlessingData;
      
      private var m_announcePanel:BlessingAnnouncePanel;
      
      private var m_blessCD:int;
      
      private var m_blessingRewardArr:Array;
      
      public function BlessingWallControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         m_blessingData = new BlessingData();
         initBlessingWallArr();
         initBlessingRewardArr();
         Send.requestGetAnniversaryData();
      }
      
      public static function getInstance() : BlessingWallControl
      {
         if(!m_instance)
         {
            m_instance = new BlessingWallControl();
         }
         return m_instance;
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
         while(_loc2_ <= 14)
         {
            if(_loc1_[_loc2_])
            {
               m_blessingWallArr[_loc2_] = _loc1_[_loc2_].BlessingWord;
            }
            _loc2_++;
         }
      }
      
      public function addBlessingWord(param1:int, param2:String) : void
      {
         this.m_blessingData.addWord(new OneBlessingData(param1,param2));
      }
      
      public function getBlessingWord(param1:int) : String
      {
         return this.m_blessingWallArr[param1];
      }
      
      public function get blessingData() : BlessingData
      {
         return m_blessingData;
      }
      
      public function openAnnouncePanel() : void
      {
         if(!m_announcePanel)
         {
            m_announcePanel = new BlessingAnnouncePanel();
         }
         if(!m_announcePanel.isPopUp)
         {
            m_announcePanel.show();
         }
      }
      
      public function refreshTimes() : void
      {
         if(m_announcePanel && m_announcePanel.isPopUp)
         {
            m_announcePanel.refreshTimes();
         }
      }
      
      public function requestCommitBless(param1:int) : void
      {
         Send.requestCommitBless(param1);
         m_blessCD = DateManage.getInstance().getTime().time / 1000;
      }
      
      public function receiveCommitResult(param1:int, param2:Array = null) : void
      {
         var _loc4_:IPromptMessage = null;
         var _loc5_:PropBaseData = null;
         switch(param1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功");
               _loc4_ = new PromptMsgBlessReward();
               for(var _loc3_:String in param2)
               {
                  _loc5_ = GameData.g_propList.getProp(int(_loc3_));
                  if(_loc5_)
                  {
                     _loc4_.pustProp(_loc5_);
                  }
               }
               PromptWindowControl.getInstance().prompt(_loc4_);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已完成");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("祝福次数已满");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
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
         while(_loc2_ <= 30)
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
      
      public function receiveBlessingData(param1:Array, param2:int, param3:int) : void
      {
         this.m_blessingData.blessingReward = param1;
         this.m_blessingData.blessingTimeStamp = param2;
         this.m_blessingData.blessingCount = param3;
         this.refresh();
      }
      
      private function refresh() : void
      {
         if(!m_announcePanel)
         {
            return;
         }
         m_announcePanel.refresh();
      }
      
      public function receiveBlessingRewardSuccess(param1:int) : void
      {
         var _loc4_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc3_:PropBaseData = this.getRewardByDay(param1);
         if(_loc3_)
         {
            _loc4_ = "周年快乐！明天再来抽签求好运吧！";
            _loc2_ = new PromptMsgCanCallBack(_loc4_,"提示",1);
            _loc2_.pustProp(_loc3_);
            _loc2_.yesLabel = "明天再来";
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
   }
}

