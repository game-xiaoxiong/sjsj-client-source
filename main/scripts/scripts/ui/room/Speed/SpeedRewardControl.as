package ui.room.Speed
{
   import cfg.Global;
   import net.protocol.speedCompete.Send;
   
   public class SpeedRewardControl
   {
      
      private static var m_instance:SpeedRewardControl;
      
      private var m_reward:Array;
      
      private var m_rewardName:Array;
      
      private var m_speedRewardPanel:SpeedRewardPanel;
      
      private var m_speedMyRewardPanel:SpeedMyRewardPanel;
      
      public function SpeedRewardControl()
      {
         super();
         this.initData();
      }
      
      public static function getInstance() : SpeedRewardControl
      {
         if(m_instance == null)
         {
            m_instance = new SpeedRewardControl();
         }
         return m_instance;
      }
      
      public function openSpeedRewardPanel() : void
      {
         if(m_speedRewardPanel == null)
         {
            m_speedRewardPanel = new SpeedRewardPanel();
         }
         if(!m_speedRewardPanel.isPopUp)
         {
            m_speedRewardPanel.show();
            m_speedRewardPanel.move(160,0);
         }
      }
      
      public function closeSpeedRewardPanel() : void
      {
         if(m_speedRewardPanel != null && Boolean(m_speedRewardPanel.isPopUp))
         {
            m_speedRewardPanel.show();
         }
      }
      
      public function openMySpeedRewardPanel() : void
      {
         if(m_speedMyRewardPanel == null)
         {
            m_speedMyRewardPanel = new SpeedMyRewardPanel();
         }
         if(!m_speedMyRewardPanel.isPopUp)
         {
            m_speedMyRewardPanel.show();
            m_speedMyRewardPanel.move(400,200);
         }
      }
      
      public function closeMySpeedRewardPanel() : void
      {
         if(m_speedMyRewardPanel != null && Boolean(m_speedMyRewardPanel.isPopUp))
         {
            m_speedMyRewardPanel.show();
         }
      }
      
      public function refresh() : void
      {
         if(this.m_speedMyRewardPanel)
         {
            this.m_speedMyRewardPanel.refresh();
         }
      }
      
      public function getrewardArrByType(param1:int) : Array
      {
         return this.m_reward[param1];
      }
      
      private function initData() : void
      {
         m_reward = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propSpeedReward");
         readXMLObj(0,_loc1_);
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propTopsSpeedReward");
         readXMLObj(1,_loc1_);
      }
      
      private function readXMLObj(param1:int, param2:Object) : void
      {
         var _loc6_:Object = null;
         var _loc8_:Array = null;
         var _loc3_:SpeedRewardItemData = null;
         var _loc9_:Array = null;
         var _loc7_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         for each(_loc6_ in param2)
         {
            if(_loc6_ && !(_loc6_ is String))
            {
               _loc8_ = m_reward[param1];
               if(_loc8_ == null)
               {
                  _loc8_ = [];
               }
               _loc3_ = new SpeedRewardItemData();
               _loc3_.id = int(_loc6_.Id);
               _loc3_.name = String(_loc6_.name);
               _loc3_.des = String(_loc6_.Des);
               _loc9_ = _loc6_["reward"].split(";");
               _loc7_ = int(_loc9_.length);
               _loc5_ = 0;
               while(_loc5_ < _loc7_)
               {
                  _loc4_ = _loc9_[_loc5_].split(",");
                  _loc4_[0] = int(_loc4_[0]);
                  _loc4_[1] = int(_loc4_[1]);
                  _loc3_.reward.push(_loc4_);
                  _loc5_++;
               }
               _loc8_.push(_loc3_);
               m_reward[param1] = _loc8_;
            }
         }
      }
      
      public function onSendMsgToGetList(param1:int) : void
      {
         Send.requestTopsSpeedBoardList(param1);
         Send.requestTopsSpeedRewardInfo(param1);
         if(!SpeedRankDataControl.getInstance().hasGetTopsSpeedHistory(param1))
         {
            Send.requestTopsSpeedHistoryList(param1);
         }
      }
   }
}

