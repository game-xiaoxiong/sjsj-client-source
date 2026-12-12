package func.halloween2013
{
   import func.explore.data.ExploreAdviseConfigData;
   import func.fashionRoom.FashionDataControl;
   import func.halloween2013.animation.FrightenAnimationPanel;
   import func.halloween2013.data.HalloweenData;
   import func.halloween2013.data.OneTroubleData;
   import func.halloween2013.ui.rank.TroubleRankPanel;
   import func.kingdom.data.KingdomDataControl;
   import net.protocol.halloween2013.HalloweenSend;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   
   public class HalloweenModule
   {
      
      private static var g_instance:HalloweenModule;
      
      private var m_funcData:HalloweenData;
      
      private var m_rankPanel:TroubleRankPanel;
      
      private var m_curOtherPid:int = -1;
      
      private var m_frightenAnimationPanel:FrightenAnimationPanel;
      
      public function HalloweenModule()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : HalloweenModule
      {
         if(!g_instance)
         {
            g_instance = new HalloweenModule();
         }
         return g_instance;
      }
      
      public function get funcData() : HalloweenData
      {
         return m_funcData;
      }
      
      public function set funcData(param1:HalloweenData) : void
      {
         m_funcData = param1;
      }
      
      private function init() : void
      {
         m_funcData = new HalloweenData();
      }
      
      public function getTroubleRankVec() : Vector.<OneTroubleData>
      {
         return m_funcData.troubleDataVec;
      }
      
      public function getTroubleRankData(param1:int) : OneTroubleData
      {
         if(param1 + 1 > m_funcData.troubleDataVec.length)
         {
            return null;
         }
         return m_funcData.troubleDataVec[param1];
      }
      
      public function checkSuitEnable() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 300436;
         while(_loc1_ <= 300454)
         {
            if(FashionDataControl.getInstance().checkSuitUpById(_loc1_))
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      public function checkCandyEnable() : Boolean
      {
         if(m_funcData.candyNum > 0)
         {
            return true;
         }
         return false;
      }
      
      public function checkPlayerScareStatus(param1:int) : Boolean
      {
         if(m_funcData.scarePidArr.indexOf(param1) == -1)
         {
            return true;
         }
         return false;
      }
      
      public function checkPackEnable() : Boolean
      {
         return CommonUtils.checkBagEnoughWithNum(1,0);
      }
      
      public function checkScareEnable() : Boolean
      {
         return checkResEnable() && checkPackEnable();
      }
      
      public function scareSomeone(param1:int, param2:int) : void
      {
         if(checkScareEnable())
         {
            PromptControl.getInstance().debugText("吓颤了神秘少女的小心肝");
            requestScare(param1,param2);
         }
      }
      
      public function checkResEnable() : Boolean
      {
         if(m_funcData.consumeResNum <= KingdomDataControl.getInstance().getResNumByType(34))
         {
            return true;
         }
         PromptControl.getInstance().debugText("客户端判断：肉块不够");
         return false;
      }
      
      public function checkIfRewarded(param1:int) : Boolean
      {
         return m_funcData.checkIfRewarded(param1);
      }
      
      public function openRankPanel() : void
      {
         if(!m_rankPanel)
         {
            m_rankPanel = new TroubleRankPanel();
            m_rankPanel.show();
         }
         else if(m_rankPanel.isPopUp == false)
         {
            m_rankPanel.show();
         }
      }
      
      public function getResConsume() : int
      {
         return m_funcData.consumeResNum;
      }
      
      public function getCurrentAdvise() : String
      {
         if(m_funcData.adviseId != 0)
         {
            return ExploreAdviseConfigData.getInstance().getAdviseDataItem(m_funcData.adviseId).adviseInfo;
         }
         return "";
      }
      
      public function checkDontCryEnable() : Boolean
      {
         return checkCandyEnable() && funcData.scareValue > 0 && funcData.heartNum < 24;
      }
      
      public function requestHalloweenData() : void
      {
         HalloweenSend.requestHalloweenData();
      }
      
      public function requestDontCry() : void
      {
         if(checkDontCryEnable())
         {
            HalloweenSend.requestDontCry();
         }
      }
      
      public function requestReward(param1:int) : void
      {
         HalloweenSend.requestGetReward(param1);
      }
      
      public function requestNewAdvise() : void
      {
         HalloweenSend.requestChangeAdv();
      }
      
      public function requestScare(param1:int, param2:int) : void
      {
         HalloweenSend.requestScare(param1,param2);
      }
      
      public function receiveScareResult(param1:Boolean, param2:int) : void
      {
         funcData.curDegree = param2;
         funcData.curIsCrit = param1;
      }
      
      public function receiveTroubleData(param1:int, param2:int, param3:int, param4:int, param5:Boolean, param6:Vector.<int>, param7:Vector.<int>, param8:int) : void
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         funcData.adviseId = param1;
         funcData.nextExploreIndex = param2 + 1;
         funcData.candyNum = param3;
         funcData.heartNum = param4;
         funcData.gotBgCard = param5;
         funcData.totalHeartNum = param8;
         _loc9_ = 0;
         while(_loc9_ < 5)
         {
            funcData.rewardItemStatus[_loc9_] = 0;
            _loc9_++;
         }
         _loc9_ = 0;
         while(_loc9_ < param6.length)
         {
            _loc10_ = param6[_loc9_];
            funcData.rewardItemStatus[_loc10_ - 1] = 1;
            _loc9_++;
         }
         funcData.scarePidArr = param7;
      }
      
      public function receiveBeScaredData(param1:int) : void
      {
         m_funcData.scareValue = param1;
      }
      
      public function showFrightenAnimation(param1:int, param2:int, param3:Function) : void
      {
         if(!m_frightenAnimationPanel)
         {
            m_frightenAnimationPanel = new FrightenAnimationPanel();
         }
         m_frightenAnimationPanel.showAnimation(param1,param2,param3);
      }
      
      public function checkNeedScare(param1:int) : Boolean
      {
         return checkPlayerScareStatus(param1);
      }
   }
}

