package ui.inviteFriends
{
   import cfg.Global;
   import control.catchCat.CatchCatModule;
   import control.practiceTower.PracticeTowerControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.PKRace.PKRaceControl;
   import func.WeekRecharge.WeekRechargeCallback;
   import func.WeekRecharge.WeekRrchareControl;
   import func.kingdom.KingdomModule;
   import func.mallActivity.MallMainViewControl;
   import func.newOrbment.NewOrbmentControl;
   import func.secretShop.SecretShopControl;
   import newFunc.hellSevenGod.HellSeventGodControl;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.LinkUtils;
   import utils.StringUtil;
   
   public class MyTaskItemPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_type:int;
      
      private var m_index:int;
      
      private var m_textDesc:F_label;
      
      private var m_btnGet:F_button;
      
      private var m_btnGo:F_button;
      
      private var m_taskId:int;
      
      private var m_xml:Object;
      
      private var m_mcGeted:MovieClip;
      
      private var m_mcNoFinish:MovieClip;
      
      private var m_textNum:F_label;
      
      private var gridList:Array;
      
      public var REWARD_NUM:int = 1;
      
      public function MyTaskItemPanel(param1:MovieClip, param2:int, param3:int)
      {
         super();
         m_content = param1;
         m_type = param2;
         m_index = param3;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_textDesc = new F_label(m_content["fla_textDesc"]);
         m_btnGet = new F_button(m_content["fla_btnGet"]);
         m_btnGet.addEventListener("click",onGetClickHandler);
         m_mcGeted = m_content["fla_mcGeted"];
         m_textNum = new F_label(m_content["fla_textNum"]);
         gridList = [];
         if(m_type == 1)
         {
            m_btnGo = new F_button(m_content["fla_btnGo"]);
            m_btnGo.addEventListener("click",onGoClickHandlerNew);
            REWARD_NUM = 1;
         }
         if(m_type == 2)
         {
            m_mcNoFinish = m_content["fla_mcNoFinish"];
            REWARD_NUM = 2;
         }
         _loc1_ = 0;
         while(_loc1_ < REWARD_NUM)
         {
            gridList.push(new F_absGrid(0,m_content["fla_grid" + _loc1_]));
            _loc1_++;
         }
      }
      
      public function update(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:Array = null;
         var _loc8_:PropBaseData = null;
         _loc4_ = 0;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Vector.<PropBaseData> = undefined;
         _loc6_ = 0;
         m_taskId = 0;
         this.m_content.visible = param1 != null;
         if(m_type == 1)
         {
            if(param1)
            {
               m_xml = InviteFriendsControl.getInstance().getTaskCFG(param1[0]);
               if(m_xml)
               {
                  m_taskId = int(m_xml["SN"]);
                  _loc4_ = int(m_xml["Progress"]);
                  m_textDesc.text = m_xml["Desc"];
                  m_btnGet.visible = param1[2] == 0 && param1[1] >= _loc4_;
                  m_btnGo.visible = param1[2] == 0 && param1[1] < _loc4_;
                  m_btnGo.button.filters = null;
                  if(int(m_xml["goType"]) == 0)
                  {
                     m_btnGo.visible = false;
                  }
                  _loc3_ = StringUtil.extractStringToArray(m_xml["RewardList"],";");
                  if(param1[2] == 0 && param1[1] >= _loc4_)
                  {
                     m_btnGet.button.filters = null;
                  }
                  else
                  {
                     m_btnGet.button.filters = ColorTool.FILTER_GREY_COLOR;
                  }
                  m_mcGeted.visible = param1[2] == 1;
                  if(param1[1] >= _loc4_)
                  {
                     m_textNum.htmlText = "<font color=\'#00FF00\'>(" + param1[1] + "/" + _loc4_ + ")</font>";
                  }
                  else
                  {
                     m_textNum.text = "(" + param1[1] + "/" + _loc4_ + ")";
                  }
                  _loc6_ = 0;
                  while(_loc6_ < REWARD_NUM)
                  {
                     if(_loc3_[_loc6_])
                     {
                        _loc5_ = StringUtil.extractStringToIntArray(_loc3_[_loc6_]);
                        _loc8_ = GameData.g_propList.getProp(_loc5_[0]);
                        if(_loc8_)
                        {
                           _loc8_.curHeapNum = _loc5_[1];
                        }
                        gridList[_loc6_].addOrUpdateIcon(_loc8_);
                        gridList[_loc6_].visible = true;
                     }
                     else
                     {
                        gridList[_loc6_].visible = false;
                     }
                     _loc6_++;
                  }
               }
            }
         }
         if(m_type == 2)
         {
            m_xml = InviteFriendsControl.getInstance().getChargeCFG(m_index);
            if(m_xml)
            {
               m_taskId = int(m_xml["Id"]);
               _loc4_ = int(m_xml["Charge"]);
               _loc9_ = InviteFriendsControl.getInstance().totalCharge;
               m_textDesc.htmlText = "受邀的回归玩家累计充值<font color=\'#FF0000\'>" + _loc4_ + "</font>元宝";
               if(_loc9_ >= _loc4_)
               {
                  m_btnGet.visible = true;
                  m_mcGeted.visible = false;
                  m_mcNoFinish.visible = false;
                  m_textNum.htmlText = "<font color=\'#00FF00\'>(" + _loc9_ + "/" + _loc4_ + ")</font>";
                  if(param1)
                  {
                     _loc7_ = 0;
                     while(_loc7_ < param1.length)
                     {
                        if(m_taskId == param1[_loc7_])
                        {
                           m_btnGet.visible = false;
                           m_mcGeted.visible = true;
                        }
                        _loc7_++;
                     }
                  }
               }
               else
               {
                  m_textNum.text = "(" + _loc9_ + "/" + _loc4_ + ")";
                  m_btnGet.visible = false;
                  m_mcGeted.visible = false;
                  m_mcNoFinish.visible = true;
               }
               _loc2_ = StringUtil.readRewardVecFromXML(m_xml["ToItemList"]);
               _loc6_ = 0;
               while(_loc6_ < REWARD_NUM)
               {
                  gridList[_loc6_].addOrUpdateIcon(_loc2_[_loc6_]);
                  _loc6_++;
               }
            }
         }
      }
      
      private function onGetClickHandler(param1:MouseEvent) : void
      {
         if(m_type == 1)
         {
            InviteFriendsSend.requestTaskReward(m_taskId);
         }
         if(m_type == 2)
         {
            InviteFriendsSend.requestCharge(m_taskId);
         }
      }
      
      private function onGoClickHandlerNew(param1:MouseEvent) : void
      {
         if(!int(m_xml["isClosePanel"]))
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("NEW_CLOSE_PANEL"));
         }
         LinkUtils.gotoTask(int(m_xml["goType"]),int(m_xml["GoParam"]));
      }
      
      private function onGoClickHandler(param1:MouseEvent) : void
      {
         if(int(m_xml["goType"]) == 1)
         {
            switch(int(m_xml["GoParam"]) - 1)
            {
               case 0:
                  PKRaceControl.getInstance().openPKRacePanel();
                  break;
               case 1:
                  RoomControl.getInstance().open1V1Room();
                  break;
               case 2:
                  RoomControl.getInstance().openAllPkRoomListPanel(2,1);
                  break;
               case 3:
                  PKKingControl.getInstance().enterPKKingRoom();
                  break;
               case 4:
                  NewOrbmentControl.getInstance().openOrbmentPanel();
                  NewOrbmentControl.getInstance().setCurrentPanel(1);
                  break;
               case 5:
                  NewOrbmentControl.getInstance().openOrbmentPanel();
                  NewOrbmentControl.getInstance().setCurrentPanel(2);
                  break;
               case 6:
                  CatchCatModule.getInstance().openPanel();
                  break;
               case 7:
                  KingdomModule.getInstance().openPanel();
                  break;
               case 8:
                  MallMainViewControl.getInstance().openMallMainView();
                  break;
               case 9:
                  if(!WeekRechargeCallback.openWeekGift)
                  {
                     PromptControl.getInstance().autoDestroyText("活动在周五-周日才开启");
                     return;
                  }
                  WeekRrchareControl.getInstance().openPanel();
                  break;
               case 10:
                  SecretShopControl.getInstance().openMainPanel();
            }
            HellSeventGodControl.getInstance().closeTaskPanel();
            HellSeventGodControl.getInstance().closePanel();
         }
         else if(int(m_xml["goType"]) == 2)
         {
            HellSeventGodControl.getInstance().closeTaskPanel();
            HellSeventGodControl.getInstance().closePanel();
            switch(int(m_xml["GoParam"]))
            {
               case 730002:
                  PracticeTowerControl.getInstance().onOpenJianzhong();
                  break;
               case 700001:
                  PracticeTowerControl.getInstance().onOpenSpeed();
                  break;
               default:
                  AdventureMapContorl.getInstance().openToPass(int(m_xml["GoParam"]));
            }
         }
      }
   }
}

