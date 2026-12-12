package func.catchAGhost
{
   import cfg.Global;
   import control.HintTextControl;
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import func.catchAGhost.data.AreaConfigData;
   import func.catchAGhost.data.CatchAGhostData;
   import func.catchAGhost.data.ExchangeConfigData;
   import func.catchAGhost.data.ExchangeConfigDataItem;
   import func.catchAGhost.data.GhostMapConfigData;
   import func.catchAGhost.protocal.CatchGhostCallback;
   import func.catchAGhost.protocal.CatchGhostSend;
   import func.catchAGhost.ui.BombDangerPanel;
   import func.catchAGhost.ui.CatchAGhostPanel;
   import func.catchAGhost.ui.RuleDialogPanel;
   import func.rewardBubble.RewardBubbleControl;
   import net.BufferFactory;
   import net.SendData;
   import newFunc.dailyQuestioning.DailyQuestioningSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import utils.HashMap;
   
   public class CatchAGhostControl
   {
      
      public static const EXCHANGE_ITEM:int = 12172;
      
      public static const EXCHANGE_ITEM_NEW:int = 30208;
      
      private static var g_instance:CatchAGhostControl;
      
      private var m_panel:CatchAGhostPanel;
      
      private var m_funcData:CatchAGhostData;
      
      private var m_ruleDialog:RuleDialogPanel;
      
      private var m_bombDangerPanel:BombDangerPanel;
      
      private var m_isWithoutServer:Boolean;
      
      public var m_resolveBomb:int;
      
      public var m_resolveBomb2:int;
      
      public var m_floorNum:int;
      
      public var m_final:int;
      
      public var m_reward:int;
      
      public function CatchAGhostControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_panel = new CatchAGhostPanel();
         m_funcData = new CatchAGhostData();
         m_ruleDialog = new RuleDialogPanel();
         if(!m_isWithoutServer)
         {
            CatchGhostCallback.initRegesters();
            requestMainData();
            Global.g_LocalEvents.addEventListener("updatePackNum",onUpdate);
         }
      }
      
      public static function getInstance() : CatchAGhostControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new CatchAGhostControl();
         return g_instance;
      }
      
      private function onUpdate(param1:LocalEvent) : void
      {
         if(m_panel)
         {
            m_panel.readyToUpdateWhenMainData();
         }
      }
      
      public function openRuleDialog() : void
      {
         m_ruleDialog.show();
      }
      
      public function get funcData() : CatchAGhostData
      {
         return m_funcData;
      }
      
      public function updateExchangeItem() : void
      {
         m_panel.selectArea(m_funcData.curArea);
         if(m_funcData.isProtocalReady)
         {
            m_panel.updateExchangeItems();
         }
      }
      
      public function openPanel() : void
      {
         if(m_panel.isPopUp)
         {
            m_panel.hide();
            m_panel.show();
         }
         else
         {
            m_panel.show();
         }
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function openBombPanel() : void
      {
         if(!m_bombDangerPanel)
         {
            m_bombDangerPanel = new BombDangerPanel();
         }
         if(!m_bombDangerPanel.isPopUp)
         {
            m_bombDangerPanel.show();
         }
         DailyQuestioningSend.requestBeastBagData();
      }
      
      public function closeBombPanel() : void
      {
         if(m_bombDangerPanel && m_bombDangerPanel.isPopUp)
         {
            m_bombDangerPanel.hide();
         }
      }
      
      public function openMixPanel() : void
      {
         if(m_bombDangerPanel && m_bombDangerPanel.isPopUp)
         {
            m_bombDangerPanel.openMixpanel();
         }
      }
      
      public function requestgetSlake() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9162);
         SendData.sendGameData(_loc1_);
      }
      
      public function requestPassId() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9156);
         SendData.sendGameData(_loc1_);
      }
      
      public function requestRemoveBomb(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(9154);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public function requestUseRune() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9158);
         SendData.sendGameData(_loc1_);
      }
      
      public function requestgetBigReward() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(9160);
         SendData.sendGameData(_loc1_);
      }
      
      public function updateNum() : void
      {
         if(m_bombDangerPanel && m_bombDangerPanel.isPopUp)
         {
            m_bombDangerPanel.updateMixpanel();
         }
      }
      
      public function updateSimaZhaoButton() : void
      {
         if(m_bombDangerPanel && m_bombDangerPanel.isPopUp)
         {
            m_bombDangerPanel.updateSimazhaoButton();
         }
      }
      
      public function updatePage2() : void
      {
         if(m_bombDangerPanel && m_bombDangerPanel.isPopUp)
         {
            m_bombDangerPanel.updatePage2();
         }
      }
      
      public function updatePage3() : void
      {
         if(m_bombDangerPanel && m_bombDangerPanel.isPopUp)
         {
            m_bombDangerPanel.updatePage3();
         }
      }
      
      public function updatePageButton() : void
      {
         if(m_bombDangerPanel && m_bombDangerPanel.isPopUp)
         {
            m_bombDangerPanel.update();
         }
      }
      
      public function playGameWithoutServer() : void
      {
         m_isWithoutServer = true;
         m_funcData.isProtocalReady = true;
         this.openPanel();
         m_panel.readyToUpdateWhenMainData();
      }
      
      public function requestMainData() : void
      {
         CatchGhostSend.request_catch_ghost_data();
      }
      
      public function requestOpenGird(param1:int) : void
      {
         if(m_isWithoutServer)
         {
            if(m_funcData.leftStep > 0)
            {
               m_funcData.gridFlagArr.push(param1);
               this.readCurAreaData(m_funcData.curArea,m_funcData.leftStep - 1,m_funcData.curMapId,m_funcData.gridFlagArr);
               m_panel.readyToUpdateWhenMainData();
            }
         }
         else
         {
            CatchGhostSend.request_catch_ghost_catch(param1);
         }
      }
      
      public function requestExchangeReward(param1:int) : void
      {
         CatchGhostSend.request_catch_ghost_exchange(param1);
      }
      
      public function requestBuyStep() : void
      {
         if(m_funcData.leftStep <= 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("游戏已结束");
            return;
         }
         if(MoneyControl.getInstance().gold < 2)
         {
            HintTextControl.getInstance().showMsgById(903);
            return;
         }
         var _loc2_:String = "确认用2元宝增加5步吗？";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"系统提示",4,confirmToBuyStep);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function confirmToBuyStep() : void
      {
         CatchGhostSend.request_catch_ghost_buy_step();
      }
      
      public function receiveAreaData() : void
      {
         m_panel.readyToUpdateWhenMainData();
      }
      
      public function receiveMainData(param1:int, param2:HashMap, param3:HashMap, param4:int, param5:int, param6:int, param7:int, param8:int) : void
      {
         m_funcData.numSymbol = param1;
         m_funcData.ghostNumHashMap = param2;
         m_funcData.exchangeHashMap = param3;
         m_funcData.isProtocalReady = true;
         m_panel.readyToUpdateWhenMainData();
         m_resolveBomb = param4;
         m_resolveBomb2 = param5;
         m_floorNum = param6;
         m_final = param7;
         m_reward = param8;
         if(m_bombDangerPanel)
         {
            m_bombDangerPanel.readyToUpdateWhenMainData();
         }
      }
      
      public function readCurAreaData(param1:int, param2:int, param3:int, param4:Array) : void
      {
         m_funcData.curArea = param1;
         m_funcData.leftStep = param2;
         m_funcData.curMapId = param3;
         m_funcData.curMapArr = GhostMapConfigData.getInstance().getItem(param3).mapArr;
         PromptControl.getInstance().debugText(m_funcData.curMapArr);
         m_funcData.gridFlagArr = param4;
      }
      
      public function afterExchangeSuccess(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc7_:ExchangeConfigDataItem = null;
         var _loc4_:Point = null;
         var _loc5_:PropBaseData = null;
         PromptControl.getInstance().autoDestroyText("兑换成功");
         var _loc2_:int = funcData.curArea;
         var _loc6_:Array = ExchangeConfigData.getInstance().getAreaArr(1);
         _loc3_ = 0;
         while(_loc3_ < _loc6_.length)
         {
            _loc7_ = _loc6_[_loc3_] as ExchangeConfigDataItem;
            if(_loc7_.exchangeId == param1)
            {
               if(_loc7_.rewardVec[0].ItemKind1 == 15 || _loc7_.rewardVec[0].itemId == 12172)
               {
                  _loc4_ = funcData.exchangePoint;
                  _loc5_ = _loc7_.rewardVec[0];
                  RewardBubbleControl.getInstance().addBubble(_loc5_.itemId,_loc5_.curHeapNum,_loc4_);
                  return;
               }
            }
            _loc3_++;
         }
      }
      
      public function afterEnterAreaSuccess() : void
      {
      }
      
      public function needRestart() : void
      {
      }
      
      public function requestEnterArea(param1:int) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(m_isWithoutServer)
         {
            m_funcData.isInMap = true;
            this.readCurAreaData(Math.random() * 4 + 1,10,GhostMapConfigData.getInstance().getDicLength() * Math.random(),[]);
            m_panel.readyToUpdateWhenMainData();
            return;
         }
         if(m_funcData.checkEnterEnable(param1))
         {
            CatchGhostSend.request_catch_ghost_enter_area(param1);
         }
         else
         {
            _loc3_ = "传送符不足\n活动副本掉落传送符";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
            _loc2_.yesLabel = "马上就去";
            _loc2_.yesCallBack = onToAdventure;
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      public function onToAdventure() : void
      {
         this.closePanel();
         this.closeBombPanel();
         AdventureMapContorl.getInstance().openToPass(180502);
      }
      
      public function afterOpenGridSuccess(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PropBaseData = null;
         if(param1 == 0)
         {
            PromptControl.getInstance().autoDestroyText("啥都没有");
         }
         else if(param1 < 100)
         {
            PromptControl.getInstance().autoDestroyText("找到了一个材料");
         }
         else
         {
            _loc2_ = param1 - 100;
            PromptControl.getInstance().autoDestroyText("找到了一些破烂");
            _loc3_ = AreaConfigData.getInstance().getRandReward(funcData.curArea,_loc2_ - 1);
            RewardBubbleControl.getInstance().addBubble(_loc3_.itemId,_loc3_.curHeapNum,new Point(Global.g_Stage.mouseX,Global.g_Stage.mouseY));
         }
      }
      
      public function receivePresent(param1:int) : void
      {
      }
      
      public function openRewardPanel() : void
      {
         var _loc1_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc3_:int = 0;
         var _loc5_:String = "获得以下奖励";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc5_,"探索完成",3);
         _loc2_.yesLabel = "确认";
         _loc2_.noCallBack = onBackToExchange;
         _loc2_.yesCallBack = onBackToExchange;
         _loc1_ = 0;
         while(_loc1_ < m_funcData.curExistAvatarArr.length)
         {
            _loc4_ = GameData.g_propList.getProp(m_funcData.indexToAvatarIdDic[m_funcData.curExistAvatarArr[_loc1_]]);
            _loc3_ = m_funcData.getCurGhostNum(m_funcData.curExistAvatarArr[_loc1_]);
            if(_loc3_ > 0)
            {
               _loc4_.curHeapNum = _loc3_;
               _loc2_.pustProp(_loc4_);
            }
            _loc1_++;
         }
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onBackToExchange() : void
      {
         m_funcData.isInMap = false;
         m_panel.readyToUpdateWhenMainData();
      }
   }
}

