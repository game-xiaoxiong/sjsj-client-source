package ui.newReward
{
   import cfg.Global;
   import control.KeyControl;
   import control.load.ResetBitmap;
   import control.pass.PassControl;
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.passData.PassData;
   import event.LocalEvent;
   import event.ParameterEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.adventure.AdventureMapContorl;
   import ui.base.BitmapNumber;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class RewardPanel extends UIComponent
   {
      
      private static const X_OFFSET:int = 112;
      
      private static const X_MIDDLE:int = 444;
      
      private static const Y_START:int = 181;
      
      private static const STATE_CLOSE:int = 0;
      
      private static const STATE_APPEARING:int = 1;
      
      private static const STATE_CARDAPPEARING:int = 2;
      
      private static const STATE_TEXTAPPEARING:int = 3;
      
      private static const STATE_ALL_SHOW:int = 4;
      
      private static const STATE_SHUFFLING:int = 5;
      
      private var m_content:MovieClip;
      
      private var m_textReselectCount:F_label;
      
      private var m_mcReselectDescribe:MovieClip;
      
      private var m_textConfirmCountDown:F_label;
      
      private var m_btnReselect:F_button;
      
      private var m_btnConfirm:F_button;
      
      private var m_containerText:MovieClip;
      
      private var m_textTimes:F_label;
      
      private var m_mcBackGround:MovieClip;
      
      private var m_state:int = 0;
      
      private var m_itemNumber:int = 0;
      
      private var m_rewardItemVec:Array;
      
      private var m_mcCountDown:MovieClip;
      
      private var m_mcCountNumHolder:MovieClip;
      
      private var m_countDownNum:BitmapNumber;
      
      private var m_step:int;
      
      private var m_select:int;
      
      private var m_confSel:int;
      
      private var m_bitmapHint:ResetBitmap;
      
      private var m_showType:int = 0;
      
      public function RewardPanel()
      {
         super();
         this.hasMask = true;
         this.closeByEsc = false;
         init();
         initName();
         initEventListener();
      }
      
      private function init() : void
      {
         this.m_rewardItemVec = [];
         this.m_rewardItemVec.fixed = false;
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("SJ_PassReward_RewordBox") as MovieClip;
         m_textReselectCount = new F_label(m_content["fla_textReselectCount"] as TextField);
         m_mcReselectDescribe = m_content["fla_mcReselectDescribe"] as MovieClip;
         m_textConfirmCountDown = new F_label(m_content["fla_textConfirmCountDown"] as TextField);
         m_btnReselect = new F_button(m_content["fla_btnReselect"] as SimpleButton);
         m_btnConfirm = new F_button(m_content["fla_btnConfirm"] as SimpleButton);
         m_containerText = m_content["fla_containerText"] as MovieClip;
         m_textTimes = new F_label(m_content["fla_containerText"]["fla_textTimes"] as TextField);
         m_mcBackGround = m_content["fla_mcBackGround"] as MovieClip;
         m_mcBackGround.gotoAndStop(1);
         m_mcCountDown = m_content["fla_mcCountDown"] as MovieClip;
         m_mcCountNumHolder = m_content["fla_mcCountDown"]["fla_mcCountNumHolder"] as MovieClip;
         m_countDownNum = new BitmapNumber("Fla_CountDownNum_Png",49);
         this.m_mcCountNumHolder.addChild(m_countDownNum);
         m_bitmapHint = new ResetBitmap();
         m_bitmapHint.x = 700;
         m_bitmapHint.y = 64;
         m_content.addChild(m_bitmapHint);
         this.addChild(this.m_content);
         this.m_content.addEventListener("STOP",onAnimationStop);
      }
      
      private function initEventListener() : void
      {
         this.m_btnConfirm.addEventListener("click",onConfirm);
         this.m_btnReselect.addEventListener("click",onReselect);
         Global.g_LocalEvents.addEventListener("REWARD_CLICK_ITEM",onClickItem);
      }
      
      public function onConfirm(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event("CLICK_CONFIRM"));
      }
      
      private function onReselect(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event("CLICK_RESELECT"));
      }
      
      private function onClickItem(param1:LocalEvent) : void
      {
         m_step = 3;
         this.dispatchEvent(new ParameterEvent("CLICK_ITEM",param1.Parameter));
      }
      
      public function onKeyDown(param1:int) : void
      {
         if(m_step == 1)
         {
            switch(param1 - 65)
            {
               case 0:
                  m_rewardItemVec[m_select - 1].showBackSide();
                  m_select = m_select - 1;
                  break;
               case 3:
                  m_rewardItemVec[m_select - 1].showBackSide();
                  m_select = m_select + 1;
                  break;
               case 9:
                  m_step = 3;
                  this.dispatchEvent(new ParameterEvent("CLICK_ITEM",[m_select]));
                  return;
            }
            if(m_select < 1)
            {
               m_select = m_itemNumber;
            }
            else if(m_select > m_itemNumber)
            {
               m_select = 1;
            }
            m_rewardItemVec[m_select - 1].showBackSideSelected();
         }
         else if(m_step == 2)
         {
            if(m_btnConfirm.visible == false)
            {
               return;
            }
            switch(param1 - 65)
            {
               case 0:
               case 3:
                  if(m_confSel == 1)
                  {
                     m_confSel = 0;
                     m_btnConfirm.keepOneState();
                     m_btnReselect.keepOneState(1);
                  }
                  else
                  {
                     m_confSel = 1;
                     m_btnConfirm.keepOneState(1);
                     m_btnReselect.keepOneState();
                  }
                  break;
               case 9:
                  if(m_confSel == 1)
                  {
                     this.dispatchEvent(new Event("CLICK_CONFIRM"));
                     break;
                  }
                  this.dispatchEvent(new Event("CLICK_RESELECT"));
            }
         }
      }
      
      public function resetStep(param1:int = 0) : void
      {
         m_step = param1;
      }
      
      private function resetRewardItemStyle() : void
      {
      }
      
      public function set itemNumber(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         if(this.m_itemNumber == param1)
         {
            return;
         }
         if(this.isPopUp)
         {
            throw new Error("奖励界面不能在出现之后改变物品数量！");
         }
         this.m_itemNumber = param1;
         while(m_rewardItemVec.length > param1)
         {
            _loc4_ = m_rewardItemVec.pop();
            this.removeChild(_loc4_ as DisplayObject);
         }
         m_rewardItemVec.length = param1;
         m_showType = 0;
         var _loc2_:AdventureData = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
         if(_loc2_ && _loc2_.ilimitBeast != 0)
         {
            m_showType = 6;
         }
         _loc3_ = 0;
         while(_loc3_ < param1)
         {
            if(!m_rewardItemVec[_loc3_])
            {
               switch(m_showType - 6)
               {
                  case 0:
                     m_rewardItemVec[_loc3_] = new RewardItem1(_loc3_ + 1);
                     break;
                  default:
                     m_rewardItemVec[_loc3_] = new RewardItem(_loc3_ + 1);
               }
               this.addChild(m_rewardItemVec[_loc3_]);
            }
            m_rewardItemVec[_loc3_].x = 444 + (1 - param1 + 2 * _loc3_) * 112 / 2;
            m_rewardItemVec[_loc3_].y = 181;
            m_rewardItemVec[_loc3_].showBackSide();
            _loc3_++;
         }
      }
      
      private function panelAppear() : void
      {
         var _loc1_:int = 0;
         switch(m_showType - 6)
         {
            case 0:
               m_mcBackGround.gotoAndStop(2);
               break;
            default:
               m_mcBackGround.gotoAndStop(1);
         }
         _loc1_ = 0;
         while(_loc1_ < m_rewardItemVec.length)
         {
            m_rewardItemVec[_loc1_].visible = false;
            m_rewardItemVec[_loc1_].mouseEnabled = false;
            _loc1_++;
         }
         m_state = 1;
         this.m_content.gotoAndPlay("panelAppear");
         this.allEnable(false);
      }
      
      private function cardAppear() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = false;
         _loc2_ = 0;
         while(_loc2_ < m_rewardItemVec.length)
         {
            m_rewardItemVec[_loc2_].visible = false;
            _loc2_++;
         }
         RewardItemAnimation.flyInAnimation(this.m_rewardItemVec);
         Global.g_LocalEvents.addEventListener("REWARD_FLYIN_ANIMATION_OVER",onAnimationStop);
         this.m_state = 2;
         if(m_rewardItemVec.length == 0)
         {
            this.onAnimationStop(null);
         }
      }
      
      private function textAppear() : void
      {
         this.m_content.gotoAndPlay("textAppear");
         this.m_state = 3;
      }
      
      private function onAnimationStop(param1:Event) : void
      {
         switch(this.m_state - 1)
         {
            case 0:
               this.cardAppear();
               break;
            case 1:
               this.textAppear();
               break;
            case 2:
               m_step = 1;
               m_rewardItemVec[m_select - 1].showBackSideSelected();
               this.allEnable(true);
               break;
            case 4:
               m_step = 1;
               m_rewardItemVec[m_select - 1].showBackSideSelected();
               this.allEnable(true);
         }
      }
      
      public function shuffle() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = false;
         _loc2_ = 0;
         while(_loc2_ < m_rewardItemVec.length)
         {
            m_rewardItemVec[_loc2_].showBackSide();
            m_rewardItemVec[_loc2_].mouseEnabled = false;
            _loc2_++;
         }
         this.m_state = 5;
         RewardItemAnimation.shuffleAnimation(this.m_rewardItemVec);
         Global.g_LocalEvents.addEventListener("REWARD_SHUFFLE_ANIMATION_OVER",onAnimationStop);
      }
      
      private function allEnable(param1:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         this.m_btnConfirm.enabled = param1;
         this.m_btnReselect.enabled = param1;
         _loc4_ = 0;
         while(_loc4_ < m_rewardItemVec.length)
         {
            m_rewardItemVec[_loc4_].mouseEnabled = param1;
            _loc4_++;
         }
         if(param1)
         {
            RewardControl.getInstance().refreshData();
            _loc5_ = RewardControl.getInstance().toBeFlipArr;
            for each(var _loc2_:RewardItemData in _loc5_)
            {
               this.flipItem(_loc2_._index,_loc2_._doubleReward == 1);
            }
            RewardControl.getInstance().clearToBeFlipArr();
            this.m_state = 4;
         }
      }
      
      public function setData(param1:RewardData) : void
      {
         this.itemNumber = param1.itemNum;
         this.setItemData(param1.itemVec);
         this.resetHint();
      }
      
      private function setItemData(param1:Vector.<RewardItemData>) : void
      {
         var _loc2_:RewardItemData = null;
         var _loc3_:int = 0;
         for each(_loc2_ in param1)
         {
            _loc3_ = _loc2_._index - 1;
            this.m_rewardItemVec[_loc3_].setRewardItemData(_loc2_);
         }
      }
      
      private function resetHint() : void
      {
         var _loc2_:PassData = PassControl.getInstance().cachePassData;
         if(!_loc2_)
         {
            m_bitmapHint.bitmapData = null;
            return;
         }
         var _loc3_:String = AdventureMapContorl.getInstance().getActivityTimeDesc(_loc2_.id);
         var _loc1_:AdventureData = AdventureModel.getInstance().getDataById(_loc2_.id);
         if(_loc3_.length > 0 && _loc1_.iTimeLimitType != 1)
         {
            m_bitmapHint.getBitmapDataByStr("Adventure_DoubleReward_Describe");
         }
         else
         {
            m_bitmapHint.bitmapData = null;
         }
      }
      
      override public function show() : void
      {
         super.show();
         this.panelAppear();
         KeyControl.addKeyDownListener(onKeyDown);
         Global.g_LocalEvents.addEventListener("REWARD_FLIP_ITEM",onFlipEnd);
         m_step = 0;
         m_select = 1;
         m_confSel = 1;
      }
      
      public function flipItem(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:int = param1 - 1;
         this.m_rewardItemVec[_loc3_].flip();
         this.m_rewardItemVec[_loc3_].showHint(param2);
      }
      
      public function reset() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_rewardItemVec.length)
         {
            m_rewardItemVec[_loc1_].showBackSide();
            _loc1_++;
         }
      }
      
      public function isItemFlip(param1:int) : Boolean
      {
         var _loc2_:int = param1 - 1;
         if(param1 > this.m_itemNumber)
         {
            return false;
         }
         return this.m_rewardItemVec[_loc2_] != null && this.m_rewardItemVec[_loc2_].isFlip();
      }
      
      public function hideReselect() : void
      {
         this.m_btnReselect.visible = false;
         this.m_textReselectCount.visible = false;
         m_mcReselectDescribe.visible = false;
      }
      
      public function hideConfirm() : void
      {
         this.m_btnConfirm.visible = false;
         m_textConfirmCountDown.visible = false;
      }
      
      public function hideCountDown() : void
      {
         this.m_mcCountDown.visible = false;
      }
      
      public function showReselect() : void
      {
         this.m_btnReselect.visible = true;
         m_btnReselect.keepOneState();
         this.m_textReselectCount.visible = true;
         m_mcReselectDescribe.visible = true;
      }
      
      public function showConfirm() : void
      {
         this.m_btnConfirm.visible = true;
         m_confSel = 1;
         m_btnConfirm.keepOneState(1);
         m_textConfirmCountDown.visible = true;
      }
      
      public function set confirmEnabled(param1:Boolean) : void
      {
         this.m_btnConfirm.enabled = param1;
      }
      
      public function showCountDown() : void
      {
         this.m_mcCountDown.visible = true;
      }
      
      public function setSelectCount(param1:int) : void
      {
         this.m_textTimes.text = param1.toString();
      }
      
      public function set countDown(param1:int) : void
      {
         m_countDownNum.number = param1;
         m_countDownNum.x = -this.m_countDownNum.width;
      }
      
      public function set confirmCountDown(param1:int) : void
      {
         this.m_textConfirmCountDown.text = param1.toString();
      }
      
      public function set reselectCount(param1:int) : void
      {
         this.m_textReselectCount.text = param1.toString();
      }
      
      private function onFlipEnd(param1:Event) : void
      {
         if(m_step == 1 || m_step == 3)
         {
            this.m_step = 2;
         }
      }
      
      override public function hide() : void
      {
         var _loc1_:int = 0;
         super.hide();
         this.m_state = 0;
         KeyControl.removeKeyDownListener(onKeyDown);
         Global.g_LocalEvents.removeEventListener("REWARD_FLIP_ITEM",onFlipEnd);
         if(m_rewardItemVec && m_rewardItemVec.length > 0)
         {
            _loc1_ = 0;
            while(_loc1_ < m_rewardItemVec.length)
            {
               m_rewardItemVec[_loc1_].showHint(false);
               this.removeChild(m_rewardItemVec[_loc1_]);
               m_rewardItemVec[_loc1_].destroy();
               _loc1_++;
            }
            m_rewardItemVec = [];
            this.itemNumber = 0;
         }
      }
      
      public function get appearOver() : Boolean
      {
         switch(this.m_state)
         {
            case 0:
               return false;
            case 1:
               return false;
            case 2:
               return false;
            case 3:
               return false;
            case 5:
               return false;
            default:
               return true;
         }
      }
   }
}

