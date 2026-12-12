package func.springGPReward
{
   import cfg.Global;
   import control.gp.GPControl;
   import event.GameEvent;
   import flash.display.MovieClip;
   import func.mallActivity.MallMainViewControl;
   import func.specialReward.SpecialRewardControl;
   import net.protocol.activity.CallbackReceiver;
   import net.protocol.activity.Send;
   
   public class SpringGPRewardControl
   {
      
      private static var m_instance:SpringGPRewardControl;
      
      private var m_rewardPanel:SpringGPRewardPanel;
      
      private var m_diaochanPanel:GPReward_Diaochan;
      
      private var m_data:SpringGPRewardData;
      
      private var m_notEnoughPanel:NotEnoughPanel;
      
      private var m_rewardCfg:Array;
      
      private var m_configLength:int;
      
      public function SpringGPRewardControl()
      {
         super();
         if(m_instance)
         {
            throw new Error("SpringGPRewardControl是单例");
         }
         m_data = new SpringGPRewardData();
         getCfgById(1);
         initProtocal();
      }
      
      public static function getInstance() : SpringGPRewardControl
      {
         if(!m_instance)
         {
            m_instance = new SpringGPRewardControl();
         }
         return m_instance;
      }
      
      public function get configLength() : int
      {
         getCfgById(1);
         return m_configLength;
      }
      
      public function getCfgById(param1:int) : ConfigItem
      {
         var _loc2_:Object = null;
         var _loc4_:ConfigItem = null;
         if(!m_rewardCfg)
         {
            m_rewardCfg = [];
            _loc2_ = Global.g_ResourcesManager.getResXMLObject("propGpFashion");
            for each(var _loc3_:Object in _loc2_)
            {
               if(!(_loc3_ is String))
               {
                  _loc4_ = new ConfigItem(_loc3_);
                  m_rewardCfg[_loc4_.id] = _loc4_;
                  m_configLength = m_configLength + 1;
               }
            }
         }
         return m_rewardCfg[param1];
      }
      
      private function initProtocal() : void
      {
         CallbackReceiver.initRegesters();
         Send.requestGPRewardData();
      }
      
      public function openPanel() : void
      {
         if(!m_diaochanPanel)
         {
            m_diaochanPanel = new GPReward_Diaochan();
         }
         m_diaochanPanel.show();
      }
      
      public function initPanel(param1:MovieClip) : void
      {
         if(!m_diaochanPanel)
         {
            m_diaochanPanel = new GPReward_Diaochan(param1);
         }
      }
      
      public function forceToUpdate() : void
      {
         if(m_diaochanPanel)
         {
            m_diaochanPanel.forceToUpdate();
         }
      }
      
      public function setPanelPopup(param1:Boolean) : void
      {
         if(m_diaochanPanel)
         {
            m_diaochanPanel.isPopUp = param1;
         }
      }
      
      public function refreshNextPage(param1:int) : void
      {
         this.m_data.opneNext = param1;
      }
      
      public function receiveData(param1:int, param2:int, param3:Array, param4:int) : void
      {
         var _loc6_:int = 0;
         m_data.gold = param1;
         m_data.month = param2;
         m_data.stateArr = param3;
         m_data.opneNext = param4;
         this.checkCurrentState();
         var _loc5_:int = 0;
         for each(_loc6_ in m_data.stateArr)
         {
            if(_loc6_ == 1)
            {
               _loc5_++;
            }
         }
         SpecialRewardControl.getInstance().updateCount(16,_loc5_);
         if(this.m_diaochanPanel)
         {
            this.m_diaochanPanel.readyToUpdateWhenMainData();
         }
         Global.g_LocalEvents.dispatchEvent(new GameEvent("GP_REWARD_CHANGE"));
      }
      
      public function requestReward(param1:int) : void
      {
         Send.requestGPFashionReward(param1);
      }
      
      public function openToMall() : void
      {
         MallMainViewControl.getInstance().openMallMainView();
      }
      
      public function get rewardData() : SpringGPRewardData
      {
         return this.m_data;
      }
      
      public function checkCurrentState() : void
      {
         for each(var _loc1_:ConfigItem in m_rewardCfg)
         {
            if(_loc1_)
            {
               if(m_data.stateArr[_loc1_.id] == 0)
               {
                  if(_loc1_.gold <= m_data.gold || _loc1_.gpMonth <= m_data.month)
                  {
                     if(_loc1_.page == 2 && m_data.opneNext == 1 || _loc1_.page == 1)
                     {
                        m_data.stateArr[_loc1_.id] = 1;
                     }
                  }
               }
            }
         }
         if(m_data.stateArr[1] != 2)
         {
         }
      }
      
      public function openNotEnoughPanel(param1:int) : void
      {
         if(param1 == 1)
         {
            GPControl.getInstance().openQuickPayPanel();
         }
         else
         {
            if(!m_notEnoughPanel)
            {
               m_notEnoughPanel = new NotEnoughPanel();
            }
            m_notEnoughPanel.setType(param1);
            m_notEnoughPanel.hide();
            m_notEnoughPanel.show();
         }
      }
      
      public function isAllComplete() : Boolean
      {
         var _loc1_:int = 0;
         if(!m_data.stateArr)
         {
            return false;
         }
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            if(int(m_data.stateArr[_loc1_]) != 2)
            {
               return false;
            }
            _loc1_++;
         }
         return true;
      }
   }
}

