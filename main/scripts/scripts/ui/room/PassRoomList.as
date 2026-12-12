package ui.room
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import event.GameEvent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.Timer;
   import func.hell.hellMap.HellMapControl;
   import newFunc.beastWordMap.BeastWorldControl;
   import ui.adventure.AdventureList;
   import ui.adventure.AdventureMapContorl;
   import ui.adventureBattle.AdventureBattleControl;
   import uiComponent.button.F_button;
   import uiComponent.tip.F_itemTip;
   import utils.DateManage;
   import utils.DisplayTool;
   
   public class PassRoomList extends RoomListPanel
   {
      
      private var m_adventureList:AdventureList;
      
      private var m_timeLimitAdventrueTimer:Timer;
      
      private var m_mcQuickEnterNotEnable:F_itemTip;
      
      private var m_mcTeamModeNotEnable:F_itemTip;
      
      private var m_mcBackGround:MovieClip;
      
      private var m_mcNormalBase:MovieClip;
      
      private var m_mcDescImage:MovieClip;
      
      private var m_mcBeastShow:MovieClip;
      
      private var m_mcBeastBGShow:MovieClip;
      
      private var m_mask:Sprite;
      
      public function PassRoomList(param1:MovieClip)
      {
         this.m_roomItemType = 1;
         super(param1,"Fla_PassRoomList_Mc",["Shipping_PassGroup","PassLoading_Res","CompeteAnimation"]);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         isExclusive = false;
         this.exclusiveType = 0;
         this.hasMask = true;
         moveable = false;
      }
      
      public function showMask() : void
      {
         if(!m_mask)
         {
            m_mask = DisplayTool.getMaskWithRect();
         }
         this.addChildAt(m_mask,0);
      }
      
      public function hideMask() : void
      {
         if(m_mask && this.contains(m_mask))
         {
            this.removeChild(m_mask);
            m_mask = null;
         }
      }
      
      override public function show() : void
      {
         switch(AdventureMapContorl.ADVENTURE_MAP_TYPE)
         {
            case 0:
               AdventureMapContorl.getInstance().openPanel();
               AdventureMapContorl.getInstance().showMask(true);
               break;
            case 1:
               showMask();
               break;
            case 2:
               AdventureBattleControl.getInstance().openPanel();
               AdventureBattleControl.getInstance().showMask(true);
               break;
            case 3:
               HellMapControl.getInstance().openMapPanel();
               AdventureMapContorl.getInstance().showMask(true);
               break;
            case 4:
            case 5:
               AdventureMapContorl.getInstance().showMask(true);
               break;
            case 6:
               AdventureMapContorl.getInstance().closePanel();
               if(!staticCFG.isCommonArea())
               {
                  BeastWorldControl.getInstance().openPanel();
                  AdventureMapContorl.getInstance().showMask(true);
               }
         }
         if(!AdventureMapContorl.showBg)
         {
            AdventureMapContorl.getInstance().closePanel();
            Global.g_LocalEvents.dispatchEvent(new GameEvent("OPEN_ACTIVITY"));
         }
         super.show();
      }
      
      override public function hide() : void
      {
         super.hide();
         AdventureMapContorl.getInstance().showMask(false);
         hideMask();
         if(AdventureMapContorl.getInstance().isRequestMatch)
         {
            RoomControl.getInstance().onCancleMatch();
         }
      }
      
      override protected function initName() : void
      {
         m_btnClose = new F_button(m_mainView["fla_btnClose"]);
         this.m_pageSize = 6;
         super.initName();
         m_mcQuickEnterNotEnable = new F_itemTip(m_mainView["fla_mcQuickEnterNotEnable"]);
         m_mcTeamModeNotEnable = new F_itemTip(m_mainView["fla_mcTeamModeNotEnable"]);
         m_mcBackGround = m_mainView["fla_mcBackGround"] as MovieClip;
         m_mcNormalBase = m_mainView["fla_mcNormalBase"] as MovieClip;
         m_mainView["fla_mcDreamBattle"].visible = false;
         m_mcDescImage = m_mainView["fla_mcDescImage"] as MovieClip;
         m_mcBeastShow = m_mainView["fla_mcBeastShow"] as MovieClip;
         m_mcBeastBGShow = m_mainView["fla_mcBeastBGShow"] as MovieClip;
         m_adventureList = new AdventureList(m_mainView);
         pushMovingObject(m_mainView["fla_mcCurExp"]);
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         var _loc2_:int = param1.panelType;
         if(_loc2_ == 1)
         {
            return true;
         }
         return false;
      }
      
      override protected function onQuickEnterRoom(param1:MouseEvent, param2:Boolean = true) : void
      {
         var evt:MouseEvent = param1;
         var _check:Boolean = param2;
         var _callBack:* = function():void
         {
            onQuickEnterRoom(evt,false);
         };
         if(!_check || isEnoughExpendItem(_callBack) == true)
         {
            super.onQuickEnterRoom(evt);
         }
      }
      
      override public function onRoomClick(param1:RoomEvent, param2:Boolean = true) : void
      {
         var evt:RoomEvent = param1;
         var _check:Boolean = param2;
         var _callBack:* = function():void
         {
            onRoomClick(evt,false);
         };
         if(!_check || isEnoughExpendItem(_callBack) == true)
         {
            super.onRoomClick(evt);
         }
      }
      
      override public function onCreatRoom(param1:MouseEvent, param2:Boolean = true) : void
      {
         var evt:MouseEvent = param1;
         var _check:Boolean = param2;
         var _callBack:* = function():void
         {
            onCreatRoom(evt,false);
         };
         if(!_check || isEnoughExpendItem(_callBack) == true)
         {
            super.onCreatRoom(evt);
         }
      }
      
      private function isEnoughExpendItem(param1:Function = null) : Boolean
      {
         var _loc3_:PromptMsgBuyFoodAndWood = null;
         if(AdventureModel.getInstance().curTarget.vit > GameData.me.nowVit)
         {
            HintTextControl.getInstance().showMsgById(1606);
            return false;
         }
         var _loc2_:int = 0;
         if(_loc2_ != 0)
         {
            _loc3_ = new PromptMsgBuyFoodAndWood(AdventureModel.getInstance().curTarget,param1);
            PromptWindowControl.getInstance().prompt(_loc3_);
            return false;
         }
         return true;
      }
      
      private function showBuyWoodAndFoodPanel() : void
      {
      }
      
      override protected function initWhenShow() : void
      {
         if(!this.m_loadCompleted)
         {
            return;
         }
         if(m_adventureList)
         {
            m_adventureList.openInit();
            BeastWorldControl.getInstance();
         }
         if(m_hasInitWhenShow)
         {
            return;
         }
         super.initWhenShow();
      }
      
      override protected function resetData() : void
      {
         var _loc1_:int = 0;
         var _loc2_:AdventureData = null;
         if(this.m_loadCompleted || !this.isPopUp)
         {
            super.resetData();
            _loc1_ = RoomControl.getInstance().checkCurrentType();
            if(_loc1_ == 2)
            {
               _loc2_ = AdventureModel.getInstance().curTarget;
               if(_loc2_ && _loc2_.iAdvenMatch != 1)
               {
                  this.showNormal();
               }
               else
               {
                  this.onlyShowCreat();
               }
            }
            else
            {
               this.onlyShowCreat();
            }
            checkTimeLimit();
            showLeftPanel();
         }
      }
      
      private function showLeftPanel() : void
      {
         switch(AdventureMapContorl.ADVENTURE_MAP_TYPE - 5)
         {
            case 0:
               m_mcNormalBase.visible = false;
               m_mcDescImage.visible = false;
               break;
            case 1:
               m_mcNormalBase.visible = true;
               m_mcDescImage.visible = true;
               m_mcBeastShow.gotoAndStop(2);
               m_mcBeastBGShow.gotoAndStop(2);
               break;
            default:
               m_mcNormalBase.visible = true;
               m_mcDescImage.visible = true;
               m_mcBeastShow.gotoAndStop(1);
               m_mcBeastBGShow.gotoAndStop(1);
         }
      }
      
      private function checkTimeLimit() : void
      {
         var _loc1_:AdventureData = null;
         if(RoomControl.getInstance().checkTime(RoomControl.getInstance().stateData.roomType))
         {
            _loc1_ = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
            if(_loc1_ && _loc1_.enabled)
            {
               this.hideUnEable();
            }
            else
            {
               this.showUnEnable();
            }
         }
         else
         {
            this.showUnEnable();
         }
      }
      
      private function showUnEnable() : void
      {
         var _loc8_:String = null;
         var _loc6_:Array = null;
         var _loc1_:Date = null;
         var _loc4_:int = 0;
         var _loc5_:AdventureData = null;
         var _loc7_:String = null;
         var _loc2_:int = RoomControl.getInstance().checkCurrentType();
         if(_loc2_ == 2)
         {
            this.m_mcQuickEnterNotEnable.visible = true;
            this.m_mcTeamModeNotEnable.visible = true;
         }
         this.m_btnCreatRoom.visible = false;
         this.m_btnQuickEnter.visible = false;
         var _loc3_:AdventureData = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
         if(_loc3_)
         {
            if(_loc3_.timeOver)
            {
               _loc8_ = "副本已过期";
            }
            else if(_loc3_.enabled)
            {
               _loc8_ = "开启时间：";
               _loc1_ = DateManage.getInstance().getCheckedTime();
               _loc4_ = 0;
               for each(_loc6_ in _loc3_.timeList)
               {
                  if(_loc3_.groupId == 1954 || _loc3_.groupId == 20007)
                  {
                     if(_loc4_ == 0)
                     {
                        _loc8_ = "每天   ";
                     }
                     else if(_loc4_ == 1)
                     {
                        _loc8_ += "周六日 ";
                     }
                  }
                  _loc8_ = _loc8_ + _loc6_[0] + ":" + (_loc6_[1] > 9 ? _loc6_[1] : "0" + _loc6_[1]) + "-" + _loc6_[2] + ":" + (_loc6_[3] > 9 ? _loc6_[3] : "0" + _loc6_[3]);
                  _loc8_ = _loc8_ + "  ";
                  _loc4_++;
               }
            }
            else
            {
               _loc5_ = _loc3_.getLimitAdventure();
               _loc7_ = "无";
               if(_loc5_ != null)
               {
                  _loc7_ = "通关副本：Lv" + _loc5_.Level.toString();
                  if(_loc5_.id % 10 == 1)
                  {
                     _loc7_ += "剧情，";
                  }
                  else
                  {
                     _loc7_ += "挑战，";
                  }
                  _loc7_ += _loc5_.title;
               }
               _loc8_ = _loc7_;
            }
            if(_loc3_.iAdvenMatch == 1)
            {
               this.m_mcQuickEnterNotEnable.visible = false;
            }
         }
         m_mcQuickEnterNotEnable.tipContent = _loc8_;
         m_mcTeamModeNotEnable.tipContent = _loc8_;
      }
      
      private function hideUnEable() : void
      {
         this.m_mcQuickEnterNotEnable.visible = false;
         this.m_mcTeamModeNotEnable.visible = false;
      }
      
      override public function onlyShowCreat() : void
      {
         super.onlyShowCreat();
         m_btnSearchRoom.visible = false;
         m_mcBackGround.visible = false;
         m_mcQuickEnterNotEnable.visible = false;
         m_mcTeamModeNotEnable.visible = false;
      }
      
      override public function showNormal() : void
      {
         super.showNormal();
         m_btnSearchRoom.visible = false;
         m_mcBackGround.visible = true;
         m_mcQuickEnterNotEnable.visible = true;
         m_mcTeamModeNotEnable.visible = true;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(m_adventureList)
         {
            m_adventureList.destroy();
         }
      }
      
      public function onCancelMatch() : void
      {
         if(m_adventureList)
         {
            m_adventureList.onCancelMatch();
         }
      }
      
      public function updateWeaponPassInfo() : void
      {
         if(m_adventureList)
         {
            m_adventureList.updateWeaponPassInfo();
         }
      }
   }
}

