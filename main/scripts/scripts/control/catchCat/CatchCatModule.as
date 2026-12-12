package control.catchCat
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.HintTextControl;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import func.specialReward.SpecialRewardControl;
   import module.ModuleWithProgressBar;
   import net.protocol.catchCat.Send;
   import ui.catchCat.CatchCatPanel;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class CatchCatModule extends ModuleWithProgressBar
   {
      
      public static const STATE_CLOSE:int = 0;
      
      public static const STATE_OPEN_NOTKNOW:int = 1;
      
      public static const STATE_OPEN_KNOW:int = 2;
      
      public static const STATE_NOTGET:int = 3;
      
      public static const STATE_GET:int = 4;
      
      public static const STATE_OUTTIME:int = 5;
      
      public static const STATE_BUY:int = 6;
      
      public static const MONTH_NOTGET:int = 0;
      
      public static const MONTH_GET:int = 1;
      
      private static var g_instance:CatchCatModule;
      
      private var m_totalScore:int;
      
      private var m_catchCatPanel:CatchCatPanel;
      
      private var m_startId:int = 1;
      
      private var m_currentShowIndex:int = -1;
      
      private var m_movieClipArr:Dictionary;
      
      private var m_enable:Boolean = true;
      
      private var m_mainButton:SimpleButton;
      
      private var m_reopenPanel:CatchCatReopenPanel;
      
      private var m_sendQuestionPanel:CatchCatSendQuestionPanel;
      
      private var m_newCount:int = 0;
      
      public function CatchCatModule()
      {
         super();
         this.m_barType = 2;
         m_movieClipArr = new Dictionary();
         Global.g_LocalEvents.addEventListener("CATCH_CAT_SUGGEST_REFRESH",onSuggestRefresh);
      }
      
      public static function getInstance() : CatchCatModule
      {
         if(!g_instance)
         {
            g_instance = new CatchCatModule();
         }
         return g_instance;
      }
      
      public function receiveStateList() : void
      {
         this.refresh();
      }
      
      public function receiveTotalScore(param1:int, param2:int) : void
      {
         var _loc5_:CatchCatMonthRewardData = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         this.m_totalScore = param1;
         _loc4_ = 0;
         while(_loc4_ < 5)
         {
            _loc3_ = param2 % 10;
            param2 /= 10;
            _loc5_ = DataCatchCatControl.getInstance().getRewardByIndex(_loc4_);
            if(_loc5_)
            {
               _loc5_.state = _loc3_;
            }
            _loc4_++;
         }
         this.refresh();
      }
      
      public function get startId() : int
      {
         return this.m_startId;
      }
      
      public function set startId(param1:int) : void
      {
         this.m_startId = param1;
         if(this.m_startId == 0)
         {
            m_enable = false;
            this.refresh();
         }
      }
      
      private function onMainButtonClick(param1:MouseEvent) : void
      {
         this.openPanel();
      }
      
      public function receiveMonthReward(param1:int) : void
      {
         var _loc2_:CatchCatMonthRewardData = null;
         var _loc3_:int = param1 - 1;
         _loc2_ = DataCatchCatControl.getInstance().getRewardByIndex(_loc3_);
         if(_loc2_)
         {
            _loc2_.state = 1;
            HintTextControl.getInstance().showMsgByIdArg(2204,["获得物品 " + _loc2_.rewardString + "，"],this.openPanel);
         }
      }
      
      public function receiveChangeState(param1:int, param2:int, param3:Boolean = true) : void
      {
         var _loc4_:CatchCatData = DataCatchCatControl.getInstance().getCatchCatData(param1);
         if(!_loc4_)
         {
            PromptControl.getInstance().debugText("有一个躲猫猫Data不存在",1);
            return;
         }
         var _loc5_:int = _loc4_.state;
         _loc4_.state = param2;
         if(param2 == 1 && _loc5_ != 1)
         {
            this.m_newCount++;
            SpecialRewardControl.getInstance().updateCount(7,this.m_newCount);
         }
         else if(_loc5_ == 1 && param2 != 1)
         {
            this.m_newCount--;
            SpecialRewardControl.getInstance().updateCount(7,this.m_newCount);
         }
         if(param3)
         {
            this.refresh();
            if(_loc4_.state == 3)
            {
               this.showRemindPanel();
            }
            if(_loc5_ != 4 && _loc4_.state == 4)
            {
               this.showRewardPanel(_loc4_);
            }
         }
      }
      
      private function showRewardPanel(param1:CatchCatData) : void
      {
         var _loc3_:String = null;
         var _loc4_:PropBaseData = null;
         _loc3_ = null;
         var _loc2_:int = 0;
         _loc3_ = "你获得了";
         _loc2_ = 0;
         while(_loc2_ < param1.reward.length)
         {
            _loc4_ = GameData.g_propList.getProp(param1.reward[_loc2_][0]);
            _loc3_ += _loc4_.name + "X" + param1.reward[_loc2_][1] + ",";
            _loc2_++;
         }
         HintTextControl.getInstance().showMsgByIdArg(2202,[_loc3_]);
      }
      
      private function showRemindPanel() : void
      {
         if(staticCFG.currentFightArea == 0)
         {
            HintTextControl.getInstance().showMsgById(2201,this.openPanel);
         }
         else
         {
            Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         }
      }
      
      private function onSwitchMap(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == 0)
         {
            this.showRemindPanel();
            Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         }
      }
      
      private function refresh() : void
      {
         var _loc2_:Array = null;
         var _loc4_:MovieClip = null;
         var _loc1_:CatchCatData = null;
         var _loc3_:int = 0;
         if(!m_enable)
         {
            for each(_loc2_ in this.m_movieClipArr)
            {
               for each(_loc4_ in _loc2_)
               {
                  _loc4_.visible = false;
               }
            }
            return;
         }
         if(m_catchCatPanel && m_catchCatPanel.isPopUp)
         {
            m_catchCatPanel.refresh();
         }
         for each(_loc2_ in this.m_movieClipArr)
         {
            for each(_loc4_ in _loc2_)
            {
               _loc4_.visible = false;
            }
         }
         _loc3_ = 0;
         while(_loc3_ < 7)
         {
            _loc1_ = this.getCatchCatDataByIndex(_loc3_);
            if(_loc1_)
            {
               if(_loc1_.type == 2 && (_loc1_.state == 2 || _loc1_.state == 6))
               {
                  if(m_movieClipArr[_loc1_.info])
                  {
                     _loc2_ = m_movieClipArr[_loc1_.info];
                     for each(_loc4_ in _loc2_)
                     {
                        _loc4_.visible = true;
                     }
                  }
               }
            }
            _loc3_++;
         }
      }
      
      private function startLoad() : void
      {
         this.loadSwf("CatchCat",true);
      }
      
      override public function openPanel() : void
      {
         if(!this.m_enable)
         {
            PromptControl.getInstance().debugText("没有躲猫猫信息，不能打开面板！");
            return;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.CatchCat]));
         if(!this.m_isComplete)
         {
            super.openPanel();
            if(!this.m_isLoading)
            {
               this.startLoad();
            }
         }
         else
         {
            this.m_catchCatPanel.show();
            this.refresh();
         }
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         if(!this.m_catchCatPanel)
         {
            this.m_catchCatPanel = new CatchCatPanel();
         }
         if(m_isOpen)
         {
            this.m_catchCatPanel.show();
            this.refresh();
         }
      }
      
      public function getCatchCatDataByIndex(param1:int) : CatchCatData
      {
         var _loc2_:int = m_startId + param1;
         return DataCatchCatControl.getInstance().getCatchCatData(_loc2_);
      }
      
      public function showCatInfoByIndex(param1:int) : void
      {
         m_currentShowIndex = param1;
         this.refresh();
      }
      
      public function get currentShowIndex() : int
      {
         return this.m_currentShowIndex;
      }
      
      public function reset() : void
      {
         m_currentShowIndex = -1;
      }
      
      public function pushMovieClip(param1:*, param2:MovieClip) : void
      {
         if(!param2)
         {
            PromptControl.getInstance().debugText("躲猫猫第 " + param1 + " 个找物品mc不存在",1);
            return;
         }
         if(m_movieClipArr[param1])
         {
            (m_movieClipArr[param1] as Array).push(param2);
         }
         else
         {
            m_movieClipArr[param1] = [param2];
         }
         param2.buttonMode = true;
         param2.mouseChildren = false;
         param2.addEventListener("click",onClickItem);
         this.refresh();
      }
      
      private function onClickItem(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc5_:MovieClip = null;
         var _loc2_:CatchCatData = null;
         var _loc3_:int = 0;
         for(_loc4_ in this.m_movieClipArr)
         {
            for each(_loc5_ in this.m_movieClipArr[_loc4_])
            {
               if(_loc5_ == param1.target)
               {
                  _loc3_ = 0;
                  while(_loc3_ < 7)
                  {
                     _loc2_ = this.getCatchCatDataByIndex(_loc3_);
                     if(_loc2_.type == 2 && (_loc2_.state == 2 || _loc2_.state == 6))
                     {
                        if(_loc2_.info == int(_loc4_))
                        {
                           Send.sendCollectItem(_loc2_.id);
                        }
                     }
                     _loc3_++;
                  }
                  return;
               }
            }
         }
      }
      
      public function showReopenPanel(param1:int) : void
      {
         if(!this.m_reopenPanel)
         {
            this.m_reopenPanel = new CatchCatReopenPanel();
         }
         this.m_reopenPanel.setIndex(param1);
         this.m_reopenPanel.show();
         this.m_reopenPanel.x = 380;
         this.m_reopenPanel.y = 170;
      }
      
      public function showSendQuestionPanel() : void
      {
         var _loc2_:int = int(GameData.me.lastCatchCatSuggestTime);
         var _loc1_:Date = new Date();
         _loc1_.setTime(_loc2_ * 1000);
         if(DateManage.getInstance().getTime().month == _loc1_.month && DateManage.getInstance().getTime().date == _loc1_.date)
         {
            PromptControl.getInstance().autoDestroyText("你今天已经提交过题目了，明天再提交吧。");
            return;
         }
         if(!this.m_sendQuestionPanel)
         {
            this.m_sendQuestionPanel = new CatchCatSendQuestionPanel();
         }
         this.m_sendQuestionPanel.show();
         this.m_sendQuestionPanel.x = 380;
         this.m_sendQuestionPanel.y = 20;
      }
      
      public function getMonthRewardByIndex(param1:int) : CatchCatMonthRewardData
      {
         return DataCatchCatControl.getInstance().getRewardByIndex(param1);
      }
      
      public function get totalScore() : int
      {
         return this.m_totalScore;
      }
      
      public function onSuggestRefresh(param1:LocalEvent) : void
      {
         if(m_catchCatPanel && m_catchCatPanel.isPopUp)
         {
            m_catchCatPanel.refresh();
         }
      }
   }
}

