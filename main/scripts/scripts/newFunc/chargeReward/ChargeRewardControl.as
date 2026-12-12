package newFunc.chargeReward
{
   import cfg.Global;
   import func.specialReward.SpecialRewardControl;
   import ui.topButton.TopButtonControl;
   
   public class ChargeRewardControl
   {
      
      private static var m_instance:ChargeRewardControl;
      
      private var m_panel:ChargeRewardPanel;
      
      private var effect:Boolean = true;
      
      private var _rewardCount:int = 0;
      
      private var _count:int = 0;
      
      private var _countAll:int = 0;
      
      public var replayType:int = 0;
      
      public var m_chargeGold:int;
      
      public var m_rewardList:Array;
      
      private var rewardCFGList:Object;
      
      public function ChargeRewardControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         this.initCFG();
      }
      
      public static function getInstance() : ChargeRewardControl
      {
         if(!m_instance)
         {
            m_instance = new ChargeRewardControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new ChargeRewardPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         effect = false;
         ChargeRewardSend.requestAllData();
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function updateRedPoint() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         _rewardCount = 0;
         _count = 0;
         _countAll = 0;
         _loc2_ = 1;
         while(_loc2_ <= 12)
         {
            _loc1_ = this.getChargeById(_loc2_);
            if(m_chargeGold != 0 && _loc1_ != 0)
            {
               if(m_chargeGold >= _loc1_)
               {
                  _count += 1;
               }
            }
            _loc2_++;
         }
         _loc3_ = 0;
         while(_loc3_ < m_rewardList.length)
         {
            this.getChargeByRewardId(m_rewardList[_loc3_]);
            _loc3_++;
         }
         _countAll = _count - _rewardCount;
         SpecialRewardControl.getInstance().updateCount(112,_countAll);
         TopButtonControl.getInstance().showChargeRewardRoundEffect(effect);
      }
      
      private function initCFG() : void
      {
         rewardCFGList = Global.g_ResourcesManager.getResXMLObject("propChargeReward");
      }
      
      public function getRewardCFG(param1:*) : Object
      {
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for each(_loc4_ in rewardCFGList)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               _loc2_ = int(_loc4_["Page"]);
               _loc3_ = int(_loc4_["Id"]);
               if(_loc2_ == replayType + 1 && _loc3_ == param1 + 6 * replayType)
               {
                  return _loc4_;
               }
            }
         }
         return null;
      }
      
      private function getChargeById(param1:int) : int
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         for each(_loc3_ in rewardCFGList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_["Page"]);
               _loc5_ = int(_loc3_["Id"]);
               _loc4_ = int(_loc3_["Charge"]);
               if(_loc2_ == replayType + 1 && _loc5_ == param1)
               {
                  return _loc4_;
               }
            }
         }
         return 0;
      }
      
      private function getChargeByRewardId(param1:int) : int
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         for each(_loc3_ in rewardCFGList)
         {
            if(_loc3_ && !(_loc3_ is String))
            {
               _loc2_ = int(_loc3_["Page"]);
               _loc4_ = int(_loc3_["Id"]);
               if(_loc2_ == replayType + 1 && _loc4_ == param1)
               {
                  _rewardCount += 1;
               }
            }
         }
         return undefined;
      }
   }
}

