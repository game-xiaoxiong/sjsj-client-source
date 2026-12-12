package func.orbmentTask
{
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.passData.ComPassData;
   import event.GameEvent;
   import func.newOrbment.NewOrbmentControl;
   import net.protocol.orbment.Send;
   import ui.commonComponent.CommonSubUI;
   import ui.loading.FightLoadingControl;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   
   public class OrbmentTaskModule
   {
      
      private static var g_instance:OrbmentTaskModule;
      
      private var m_panel:OrbmentTaskPanel;
      
      private var m_oneCountryPanel:OrbmentTaskOneCountry;
      
      private var m_currentSelectedCountry:int;
      
      private var m_currentSelectedIndex:int;
      
      private var m_rewardStateArr:Array;
      
      private var m_isOpen:Boolean;
      
      private var m_isFightLoading:Boolean;
      
      private var m_needUpdateUI:Array = [];
      
      public function OrbmentTaskModule()
      {
         super();
         if(g_instance)
         {
            throw new Error("OrbmentModel是单例");
         }
         initData();
      }
      
      public static function getInstance() : OrbmentTaskModule
      {
         if(g_instance == null)
         {
            g_instance = new OrbmentTaskModule();
         }
         return g_instance;
      }
      
      public function get oneCountryPanel() : OrbmentTaskOneCountry
      {
         return m_oneCountryPanel;
      }
      
      public function hideOneCountryPanel() : void
      {
         if(m_oneCountryPanel)
         {
            m_oneCountryPanel.hide();
         }
      }
      
      private function initData() : void
      {
         m_panel = new OrbmentTaskPanel();
         m_oneCountryPanel = new OrbmentTaskOneCountry();
         m_currentSelectedCountry = 0;
         m_rewardStateArr = [];
         m_isOpen = false;
      }
      
      public function onSwitchMap(param1:GameEvent) : void
      {
         if(this.m_isOpen)
         {
            this.refresh();
         }
      }
      
      public function openPanel() : void
      {
         this.m_isOpen = true;
         this.refresh();
      }
      
      public function closePanel() : void
      {
         this.m_isOpen = false;
         this.m_currentSelectedCountry = 0;
         this.refresh();
      }
      
      public function getCurrentTask() : OneOrbmentTask
      {
         return OrbmentTaskConfig.getInstance().getOneOrbmentTask(this.m_currentSelectedCountry);
      }
      
      public function get currentSelectedCountry() : int
      {
         return this.m_currentSelectedCountry;
      }
      
      public function getHasPassByCountryAndIndex(param1:int, param2:int) : Boolean
      {
         var _loc4_:OneOrbmentTask = OrbmentTaskConfig.getInstance().getOneOrbmentTask(param1);
         var _loc3_:int = _loc4_.getPassByIndex(param2);
         var _loc5_:ComPassData = GameData.g_comPassList.getComPass(_loc3_);
         if(_loc5_)
         {
            return true;
         }
         return false;
      }
      
      public function getCanEnterPassByCountryAndIndex(param1:int, param2:int) : Boolean
      {
         var _loc4_:OneOrbmentTask = OrbmentTaskConfig.getInstance().getOneOrbmentTask(param1);
         var _loc3_:int = _loc4_.getPassByIndex(param2);
         var _loc5_:ComPassData = GameData.g_comPassList.getComPass(_loc3_);
         if(_loc5_ && _loc5_.finishCount >= _loc5_.passData.cycleCount)
         {
            return false;
         }
         return true;
      }
      
      public function getRewardStateByCountry(param1:int) : int
      {
         if(this.m_rewardStateArr[param1] == 0)
         {
            return 0;
         }
         if(this.getHasPassByCountryAndIndex(param1,4))
         {
            return 1;
         }
         return 2;
      }
      
      public function requestGetReward(param1:int) : void
      {
         Send.requestGetOrbmentTaskReward(param1);
      }
      
      public function openOneCountry(param1:int) : void
      {
         if(GameData.me.level < 15)
         {
            HintTextControl.getInstance().showMsgById(2801);
            return;
         }
         this.m_currentSelectedCountry = param1;
         justOpenCountryPanel();
      }
      
      public function backToFirst() : void
      {
         m_oneCountryPanel.hide();
      }
      
      public function requestEnterPass(param1:int) : void
      {
         var _loc2_:PromptOrbmentTaskEnterPass = null;
         if(this.getCanEnterPassByCountryAndIndex(this.m_currentSelectedCountry,param1))
         {
            _loc2_ = new PromptOrbmentTaskEnterPass(this.m_currentSelectedCountry,param1);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("你今天进入这个副本太多次");
         }
      }
      
      public function confirmEnterPass(param1:int, param2:int) : void
      {
         if(param2 >= 1 && param2 <= 4)
         {
            FightLoadingControl.getInstance().type = 1;
            this.m_isFightLoading = true;
            m_currentSelectedCountry = param1;
            m_currentSelectedIndex = param2;
            FightLoadingControl.getInstance().start(fightLoadingComplete);
         }
      }
      
      private function fightLoadingComplete() : void
      {
         m_isFightLoading = false;
         var _loc1_:OneOrbmentTask = OrbmentTaskConfig.getInstance().getOneOrbmentTask(this.m_currentSelectedCountry);
         if(_loc1_)
         {
            NewStoryModule.getInstance().startStory(_loc1_.getPassByIndex(this.m_currentSelectedIndex));
         }
         Send.requestEnterOrbmentTaskPass(this.m_currentSelectedCountry,m_currentSelectedIndex);
      }
      
      public function justOpenCountryPanel() : void
      {
         m_oneCountryPanel.show();
         m_oneCountryPanel.readyToUpdateWhenMainData();
      }
      
      public function pushNeedUpdateUI(param1:CommonSubUI) : void
      {
         if(param1)
         {
            m_needUpdateUI.push(param1);
         }
      }
      
      public function refresh() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_needUpdateUI.length)
         {
            (m_needUpdateUI[_loc3_] as CommonSubUI).readyToUpdate();
            _loc3_++;
         }
         _loc2_ = 1;
         while(_loc2_ <= 8)
         {
            if(this.m_rewardStateArr[_loc2_] == 0)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         if(_loc1_ >= 4)
         {
            NewOrbmentControl.getInstance().isOrbmentTaskOpen = false;
         }
         else
         {
            NewOrbmentControl.getInstance().isOrbmentTaskOpen = true;
         }
         if(m_isOpen && staticCFG.currentFightArea == 0)
         {
            if(!this.m_panel.isPopUp)
            {
               this.m_panel.show();
            }
            this.m_panel.readyToUpdateWhenMainData();
         }
         else
         {
            this.m_panel.hide();
         }
      }
      
      public function getRewardState(param1:int, param2:int, param3:Boolean = true) : void
      {
         this.m_rewardStateArr[param1] = param2;
         if(param3)
         {
            this.refresh();
         }
      }
   }
}

