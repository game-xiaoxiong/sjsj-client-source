package func.dragonVally
{
   import cfg.Global;
   import control.catchAnything.CatchItemModule;
   import control.catchAnything.CatchItemSubUI;
   import control.data.DataBackpackControl;
   import control.gp.GPControl;
   import control.practiceTower.PracticeTowerControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.dragonGame.DragonGameController;
   import func.dragonVally.data.DragonValleyData;
   import func.dragonVally.ui.dragonCamp.DragonCampPanel;
   import func.dragonVally.ui.dragonValley.DragonValleyPanel;
   import func.dragonVally.ui.dragonValley.ExchangeItemPanel;
   import func.dragonVally.ui.dragonValley.ManWangCityCelebPanel;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.other.OtherKingdomModule;
   import func.rewardBubble.RewardBubbleControl;
   import net.protocol.DragonCity.DragonSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import utils.DateManage;
   
   public class DragonVallyModule
   {
      
      private static var g_instance:DragonVallyModule;
      
      private static const m_randArr:Array = [0,1,2,3,4];
      
      private var m_panel:DragonValleyPanel;
      
      private var m_dragonCampPanel:DragonCampPanel;
      
      private var m_funcData:DragonValleyData;
      
      private var m_canShowArr:Array = [];
      
      private var m_nanManPanel:ManWangCityCelebPanel;
      
      public var m_currentIndex:int;
      
      private var m_ExchangeItemPanel:ExchangeItemPanel;
      
      public var m_exchangeArr:Array;
      
      public var m_resArr:Array;
      
      private var g_exchangeArr:Array;
      
      private var m_iCard:int;
      
      public function DragonVallyModule()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         initParam();
         initConfig();
      }
      
      public static function getInstance() : DragonVallyModule
      {
         if(!g_instance)
         {
            g_instance = new DragonVallyModule();
         }
         return g_instance;
      }
      
      private function initParam() : void
      {
         m_panel = new DragonValleyPanel();
         m_dragonCampPanel = new DragonCampPanel();
         m_funcData = new DragonValleyData();
      }
      
      public function openPanel() : void
      {
         if(m_panel)
         {
            m_panel.show();
            m_panel.openToPage(3);
         }
         else
         {
            PromptControl.getInstance().debugText("面板未初始化");
         }
      }
      
      public function openManWangPanel() : void
      {
         if(!m_nanManPanel)
         {
            m_nanManPanel = new ManWangCityCelebPanel();
         }
         if(!m_nanManPanel.isPopUp)
         {
            m_nanManPanel.show();
         }
      }
      
      public function openPanelFromQiyuan(param1:int) : void
      {
         if(!m_nanManPanel)
         {
            m_nanManPanel = new ManWangCityCelebPanel();
         }
         if(!m_nanManPanel.isPopUp)
         {
            m_nanManPanel.show();
         }
         m_nanManPanel.upCurrent(param1);
      }
      
      public function updateManWangPanel() : void
      {
         if(!m_nanManPanel)
         {
            m_nanManPanel = new ManWangCityCelebPanel();
         }
         m_nanManPanel.upCurrent(m_currentIndex);
      }
      
      public function closeManWangPanel() : void
      {
         if(m_nanManPanel && m_nanManPanel.isPopUp)
         {
            m_nanManPanel.hide();
         }
      }
      
      public function openExchangePanel(param1:int, param2:int, param3:Array, param4:Array, param5:int, param6:int) : void
      {
         if(!m_ExchangeItemPanel)
         {
            m_ExchangeItemPanel = new ExchangeItemPanel();
         }
         m_ExchangeItemPanel.setData(param1,param2,param3,param4,param5,param6);
         if(!m_ExchangeItemPanel.isPopUp)
         {
            m_ExchangeItemPanel.show();
         }
         m_ExchangeItemPanel.refresh();
      }
      
      public function getExchangeTimes(param1:int) : int
      {
         if(m_exchangeArr)
         {
            return m_exchangeArr[param1];
         }
         return 0;
      }
      
      public function getResNum(param1:int) : int
      {
         if(!m_resArr)
         {
            return 0;
         }
         if(m_resArr[param1])
         {
            return m_resArr[param1];
         }
         return GameData.g_goodsList.getCountByItemId(param1);
      }
      
      private function initConfig() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propBarbarianCityExchange");
         g_exchangeArr = [];
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               g_exchangeArr.push(_loc2_);
            }
         }
      }
      
      public function getExchangeDataById(param1:int) : Object
      {
         var _loc3_:int = 0;
         if(!g_exchangeArr)
         {
            initConfig();
         }
         for each(var _loc2_:Object in g_exchangeArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_["ExchangeId"]);
               if(param1 == _loc3_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getExchangeDataLength() : int
      {
         if(!g_exchangeArr)
         {
            initConfig();
         }
         return g_exchangeArr.length;
      }
      
      public function markCanShow(param1:int) : void
      {
         m_canShowArr.push(param1);
      }
      
      private function randomByPidDate(param1:int) : int
      {
         var _loc2_:Number = GameData.g_id + DateManage.getInstance().getCheckedTime().dateUTC;
         return int(_loc2_ % param1);
      }
      
      public function getTodayArr() : Array
      {
         var _loc1_:Array = m_randArr.concat();
         while(_loc1_.length > 3)
         {
            _loc1_.splice(randomByPidDate(_loc1_.length),1);
         }
         return _loc1_;
      }
      
      public function checkIsSafe(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = getPassId(param1);
         if(param1 <= 5)
         {
            _loc3_ = int(GameData.g_comPassList.getPassComCount(_loc2_));
         }
         else
         {
            if(param1 == 6)
            {
               return !AdventureMapContorl.getInstance().checkActivityOpen(205324);
            }
            if(param1 == 7)
            {
               _loc3_ = PracticeTowerControl.getInstance().getWoLongTime();
            }
         }
         if(_loc3_ >= 1 && param1 != 7)
         {
            return true;
         }
         if(_loc3_ >= 2 && param1 == 7)
         {
            return true;
         }
         return false;
      }
      
      public function getPassId(param1:int) : int
      {
         switch(param1 - 1)
         {
            case 0:
               return 999941;
            case 1:
               return 999951;
            case 2:
               return 999961;
            case 3:
               return 999971;
            case 4:
               return 999981;
            default:
               return 999941;
         }
      }
      
      public function checkIsEgg(param1:int) : Boolean
      {
         return m_funcData.checkIsEgg(param1);
      }
      
      public function checkEnablePick(param1:int) : Boolean
      {
         var _loc2_:int = m_funcData.pickTimes;
         if(GPControl.getInstance().myGPData.vipStatus == 1)
         {
            return !checkIsEgg(param1) && _loc2_ < 7;
         }
         return !checkIsEgg(param1) && _loc2_ < 5;
      }
      
      public function updateCatchItem(param1:Vector.<CatchItemSubUI>) : void
      {
         var _loc2_:int = 0;
         if(param1 == null)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            param1[_loc2_].addEventListener("click",onCatchItemClick);
            param1[_loc2_].content.visible = checkCanShow(param1[_loc2_].funcIndex);
            _loc2_++;
         }
      }
      
      private function checkCanShow(param1:int) : Boolean
      {
         return !checkIsSafe(param1) && m_canShowArr.indexOf(param1) != -1;
      }
      
      protected function onCatchItemClick(param1:MouseEvent) : void
      {
         var _loc3_:CatchItemSubUI = param1.currentTarget as CatchItemSubUI;
         PromptControl.getInstance().debugText(_loc3_.index);
         var _loc2_:int = getPassId(_loc3_.funcIndex);
         RoomControl.getInstance().requestAccessToOnePass(_loc2_);
      }
      
      public function updateByData() : void
      {
         if(m_panel)
         {
            m_panel.readyToUpdateWhenMainData();
         }
         if(m_dragonCampPanel)
         {
            m_dragonCampPanel.readyToUpdateWhenMainData();
         }
         KingdomModule.getInstance().updateFriendPanel();
         OtherKingdomModule.getInstance().updateFriendPanel();
         OtherKingdomModule.getInstance().updateChildFunc();
         CatchItemModule.getInstance().updateCatchItem(1);
      }
      
      public function receiveDragonData(param1:int, param2:int, param3:Array, param4:Array, param5:Array, param6:int, param7:int) : void
      {
         m_funcData.receiveDragonData(param1,param2,param3,param4,param5,param6,param7);
         updateByData();
      }
      
      public function requestDragonData() : void
      {
         DragonSend.requestDragonData();
      }
      
      private function getLeaveTime() : int
      {
         if(GPControl.getInstance().myGPData.vipStatus == 1)
         {
            return 7 - m_funcData.pickTimes;
         }
         return 5 - m_funcData.pickTimes;
      }
      
      public function afterPickSuccess(param1:Boolean) : void
      {
         var _loc5_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         var _loc4_:PropBaseData = null;
         var _loc3_:Point = new Point(Global.g_Stage.mouseX,Global.g_Stage.mouseY);
         if(param1)
         {
            RewardBubbleControl.getInstance().addBubble(30056,2,_loc3_);
            _loc5_ = "哇，你在 " + OtherKingdomModule.getInstance().getCurShowPlayer().name + " 的城池里捡到了一对双胞胎龙蛋！\n 今天剩余捡蛋次数：" + getLeaveTime();
            _loc2_ = new PromptMsgCanCallBack(_loc5_,"恭喜",3);
            _loc2_.yesLabel = "确定";
            _loc4_ = GameData.g_propList.getProp(30056);
            _loc4_.curHeapNum = 2;
            _loc2_.pustProp(_loc4_);
         }
         else
         {
            RewardBubbleControl.getInstance().addBubble(30056,1,_loc3_);
            _loc5_ = "你在 " + OtherKingdomModule.getInstance().getCurShowPlayer().name + " 的城池里捡到了一颗龙蛋。\n 今天剩余捡蛋次数：" + getLeaveTime();
            _loc2_ = new PromptMsgCanCallBack(_loc5_,"恭喜",3);
            _loc2_.yesLabel = "确定";
            _loc4_ = GameData.g_propList.getProp(30056);
            _loc4_.curHeapNum = 1;
            _loc2_.pustProp(_loc4_);
         }
         if(!GPControl.getInstance().myGPData.vipStatus == 1)
         {
            _loc2_.tipContent = "温馨提示：开通GP每天额外多2次捡蛋机会";
         }
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function getDrawNum() : int
      {
         return m_funcData.drawNum;
      }
      
      public function openDialog(param1:int) : void
      {
         m_panel.openDialog(param1);
      }
      
      public function closeMainPanel() : void
      {
         m_panel.closeMainPanel();
      }
      
      public function getSosCount() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc2_ = 1;
         while(_loc2_ <= 7)
         {
            if(checkIsSafe(_loc2_))
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return 5 - _loc1_;
      }
      
      public function requestPickEgg(param1:int) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(KingdomDataControl.kingdom_status == 1)
         {
            _loc3_ = "你还没有收复城池，不能捡取龙蛋";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3,onGoRecover);
            _loc2_.yesLabel = "现在就去";
            _loc2_.tipContent = "收复城池后更有丰厚奖励哦";
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            DragonSend.requestPickEgg(param1);
         }
      }
      
      private function onGoRecover() : void
      {
         KingdomModule.getInstance().openPanel();
      }
      
      public function getEggCount() : int
      {
         return m_funcData.eggCount;
      }
      
      public function openWolongReward() : void
      {
         var _loc3_:String = "成功剿灭了恐龙群，获得以下奖励";
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"恭喜",3);
         _loc1_.yesLabel = "确定";
         var _loc2_:PropBaseData = GameData.g_propList.getProp(30056);
         _loc2_.curHeapNum = 3;
         _loc1_.pustProp(_loc2_);
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      public function openDragonCampPanel() : void
      {
         if(m_dragonCampPanel)
         {
            m_dragonCampPanel.show();
         }
         else
         {
            PromptControl.getInstance().debugText("面板未初始化");
         }
      }
      
      public function getHammerCount(param1:int) : int
      {
         return m_funcData.hammerCountArr[param1];
      }
      
      public function getDragonCount(param1:int) : int
      {
         return m_funcData.dragonCountArr[param1];
      }
      
      public function checkCanCrack() : Boolean
      {
         if(m_funcData.eggCount <= 0)
         {
            PromptControl.getInstance().debugText("没蛋你砸个蛋！！");
            PromptControl.getInstance().autoDestroyText("你没有恐龙蛋了");
            return false;
         }
         if(getHammerCount(0) + getHammerCount(1) <= 0)
         {
            PromptControl.getInstance().debugText("没锤子你砸个锤子啊！！");
            PromptControl.getInstance().autoDestroyText("你没有锤子了");
            return false;
         }
         return true;
      }
      
      public function readyCrack(param1:Boolean) : void
      {
         if(DragonVallyModule.getInstance().checkCanCrack())
         {
            requestCrackEgg(param1);
         }
      }
      
      private function requestCrackEgg(param1:Boolean) : void
      {
         DragonSend.requestCrackEgg(param1);
      }
      
      public function afterCrackSuccess(param1:Boolean, param2:Array, param3:int, param4:int) : void
      {
         m_dragonCampPanel.afterCrackSuccess(param1,param2,param3,param4);
      }
      
      public function requestStartTrain(param1:int, param2:int, param3:int) : void
      {
         DragonSend.requestTrain(param1,param2,param3);
         saveCardId(param1);
      }
      
      public function afterTrainSuccess(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:int = DragonVallyModule.getInstance().getLeaveEgg();
         DragonGameController.getInstance().onGetReward(_loc4_,param1,param2,m_iCard);
      }
      
      public function getLeaveEgg() : int
      {
         return 10 - m_funcData.eggByTrainNum;
      }
      
      public function getTrainStatus(param1:int) : int
      {
         var _loc2_:int = getDragonCount(param1);
         if(_loc2_ == 0)
         {
            return 1;
         }
         if(DataBackpackControl.getInstance().getEmptyStationCount() < 1)
         {
            return 2;
         }
         if(KingdomDataControl.getInstance().getRealResNumByType(34) < 100)
         {
            return 3;
         }
         return 0;
      }
      
      private function saveCardId(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               m_iCard = 12129;
               break;
            case 1:
               m_iCard = 12131;
               break;
            case 2:
               m_iCard = 12130;
               break;
            case 3:
               m_iCard = 12128;
         }
      }
      
      public function openValleyPanelPage(param1:int) : void
      {
         if(m_panel)
         {
            m_panel.openToPage(param1);
         }
      }
      
      public function updateMedalPanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.readyToUpdateWhenMainData();
         }
      }
   }
}

