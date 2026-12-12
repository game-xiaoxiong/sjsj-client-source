package ui.pata
{
   import cfg.Global;
   import control.mouse.icon.AbsIcon;
   import control.tip.TipControl;
   import data.GameData;
   import data.pata.PaTaData;
   import data.propData.PropFitData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.leavePassGuide.LeavePassGuideControl;
   import ui.PopUpControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class PaTaRewardView extends UIComponent
   {
      
      private var m_main:Sprite;
      
      private const DIC_TIME:Number = 1.5;
      
      private var m_fromFloor:int = 1;
      
      private var m_toFloor:int = 2;
      
      private var m_icon:AbsIcon;
      
      private var m_useTime:F_label;
      
      private var m_curFloor:F_label;
      
      private var m_giftHolder:MovieClip;
      
      private var m_powerFloor:F_label;
      
      private var m_congriation:MovieClip;
      
      private var m_okButton:F_button;
      
      private var m_floorList:Vector.<SimpleButton>;
      
      private var m_gifpoint:Point;
      
      private var POS_MAP:Array;
      
      public function PaTaRewardView()
      {
         super();
         isExclusive = true;
         exclusiveType = 1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_main = Global.g_ResourcesManager.getResForDisObj("NSJ_Pata_Reward_Main_Spr") as Sprite;
         addChild(m_main);
         m_useTime = new F_label(m_main["f_time"]);
         m_curFloor = new F_label(m_main["f_curFloor"]);
         m_powerFloor = new F_label(m_main["f_congriation"]["f_powerFloor"]);
         m_congriation = m_main["f_congriation"];
         m_giftHolder = m_main["f_gift"];
         m_okButton = new F_button(m_main["f_btnIKnow"]);
         m_floorList = new Vector.<SimpleButton>();
         POS_MAP = [];
         m_gifpoint = new Point();
         m_gifpoint.x = m_giftHolder.x;
         m_gifpoint.y = m_giftHolder.y;
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_floorList.push(m_main["f_panel"]["f_floor" + _loc1_]);
            POS_MAP.push({
               "x":m_floorList[_loc1_].x + m_main["f_panel"].x + 22,
               "y":m_floorList[_loc1_].y + m_main["f_panel"].y - 45
            });
            _loc1_++;
         }
      }
      
      override public function show() : void
      {
         super.show();
         setActualSize(1000,560);
         setTime();
         resetVisible();
         playAnimation();
      }
      
      private function resetVisible() : void
      {
         m_curFloor.visible = false;
         m_okButton.visible = false;
         m_congriation.alpha = 0;
         m_giftHolder.alpha = 0;
         m_useTime.alpha = 0;
      }
      
      public function setTime() : void
      {
         var _loc1_:int = PaTaData.totalTime / 60;
         var _loc2_:int = PaTaData.totalTime % 60;
         if(_loc1_ == 0)
         {
            m_main["f_time"].text = _loc2_ + "秒";
         }
         else
         {
            m_main["f_time"].text = _loc1_ + "分" + _loc2_ + "秒";
         }
      }
      
      public function setFromTo(param1:int, param2:int) : void
      {
         m_fromFloor = param1;
         m_toFloor = param2;
         setCurFloorBmp(param2);
      }
      
      public function setReward() : void
      {
         var _loc1_:PropFitData = GameData.g_propList.getProp(PaTaData.rewardItemID) as PropFitData;
         if(m_icon && m_icon.parent)
         {
            m_icon.parent.removeChild(m_icon);
         }
         if(!_loc1_)
         {
            return;
         }
         _loc1_.curHeapNum = PaTaData.rewardItemCount;
         if(_loc1_.itemId != 0)
         {
            m_icon = new AbsIcon(_loc1_,TipControl.getInstance());
            m_giftHolder.addChild(m_icon);
         }
      }
      
      private function playAnimation() : void
      {
         m_main.visible = true;
         TweenUtil.tweenTo(this,0.5,{"onComplete":playHead});
      }
      
      private function playHead(param1:Object) : void
      {
         m_main.visible = true;
         m_main["f_head"].visible = true;
         TweenUtil.tweenTo(m_main["f_head"],1,{
            "x":getFloorX(m_toFloor),
            "y":getFloorY(m_toFloor),
            "onComplete":showFloor
         },0.25);
      }
      
      private function showFloor(param1:Object) : void
      {
         m_main["f_curFloor"].visible = true;
         m_main["f_curFloor"].scaleX = 3;
         m_main["f_curFloor"].scaleY = 3;
         TweenUtil.tweenTo(m_main["f_curFloor"],0.18,{
            "scaleX":1,
            "scaleY":1,
            "x":811,
            "y":275,
            "onComplete":showUserTime
         },0.5);
      }
      
      private function showUserTime(param1:Object) : void
      {
         m_main["f_time"].alpha = 0;
         TweenUtil.tweenTo(m_main["f_time"],0.18,{
            "autoAlpha":1,
            "onComplete":showCongriation
         },0.18);
      }
      
      private function showCongriation(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         var _loc4_:String = null;
         PaTaData.exceedPowerFloor = -1;
         _loc3_ = 0;
         while(_loc3_ < PaTaData.heroList.length)
         {
            if(PaTaTimeView.ms_myTimeList[40 - _loc3_] && PaTaData.heroList[_loc3_]["time"] > PaTaTimeView.ms_myTimeList[40 - _loc3_] && 40 - _loc3_ <= PaTaData.finishFloor)
            {
               PaTaData.exceedPowerFloor = 40 - _loc3_;
               break;
            }
            _loc2_ = GameData.me.name;
            _loc4_ = PaTaData.heroList[_loc3_]["name"];
            if(PaTaData.heroList[_loc3_]["name"] == GameData.me.name)
            {
               break;
            }
            _loc3_++;
         }
         m_main["f_congriation"].alpha = 0;
         if(PaTaData.exceedPowerFloor != -1)
         {
            m_main["f_congriation"]["f_powerFloor"].text = PaTaData.exceedPowerFloor;
            TweenUtil.tweenTo(m_main["f_congriation"],0.18,{
               "autoAlpha":1,
               "onComplete":showReward
            },0.18);
         }
         else
         {
            showReward(null);
         }
         PaTaTimeView.ms_myTimeList = [];
      }
      
      private function showReward(param1:Object) : void
      {
         showGift1(null);
      }
      
      private function showGift1(param1:Object) : void
      {
         if(m_main["f_gift"].numChildren == 0)
         {
            showBtnIKnow(null);
         }
         m_main["f_gift"].alpha = 0;
         m_main["f_gift"].x = getFloorX(m_fromFloor);
         m_main["f_gift"].y = getFloorY(m_fromFloor);
         TweenUtil.tweenTo(m_main["f_gift"],0.33,{
            "autoAlpha":1,
            "x":getFloorX(m_toFloor),
            "y":getFloorY(m_toFloor),
            "onComplete":showGift2
         },0.18);
      }
      
      private function showGift2(param1:Object) : void
      {
         m_main["f_gift"].alpha = 0;
         TweenUtil.tweenTo(m_main["f_gift"],0.5,{
            "autoAlpha":1,
            "x":m_gifpoint.x,
            "y":m_gifpoint.y,
            "onComplete":showBtnIKnow
         },0.18);
      }
      
      private function showBtnIKnow(param1:Object) : void
      {
         m_main["f_btnIKnow"].alpha = 0;
         TweenUtil.tweenTo(m_main["f_btnIKnow"],0.18,{
            "autoAlpha":1,
            "onComplete":playOver
         });
      }
      
      private function playOver(param1:Object) : void
      {
         m_main["f_btnIKnow"].addEventListener("click",onClose);
         m_main["f_btnClose"].addEventListener("click",onClose);
      }
      
      private function onClose(param1:MouseEvent = null) : void
      {
         m_main["f_btnIKnow"].removeEventListener("click",onClose);
         m_main["f_btnClose"].removeEventListener("click",onClose);
         PopUpControl.removePopUp(this);
         LeavePassGuideControl.getInstance().showGuide();
      }
      
      private function getFloorX(param1:int) : int
      {
         return POS_MAP[int((param1 - 1) / 5)]["x"];
      }
      
      private function getFloorY(param1:int) : int
      {
         return POS_MAP[int((param1 - 1) / 5)]["y"];
      }
      
      private function setGray(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            if(_loc2_ <= (param1 - 1) / 5 || param1 == 0 && _loc2_ == 0)
            {
               SimpleButton(m_main["f_panel"]["f_floor" + _loc2_]).filters = [];
               SimpleButton(m_main["f_panel"]["f_floor" + _loc2_]).mouseEnabled = true;
            }
            else
            {
               SimpleButton(m_main["f_panel"]["f_floor" + _loc2_]).filters = ColorTool.FILTER_GREY_COLOR;
               SimpleButton(m_main["f_panel"]["f_floor" + _loc2_]).mouseEnabled = false;
            }
            _loc2_++;
         }
      }
      
      private function setCurFloorBmp(param1:int) : void
      {
         m_main["f_curFloor"].text = param1;
      }
      
      public function resetCurFloor() : void
      {
         setTime();
         var _loc1_:int = 0;
         while(_loc1_ < PaTaData.dataList.length)
         {
            if(PaTaData.dataList[_loc1_].passId == 601011)
            {
               setFromTo(1,PaTaData.finishFloor);
               setGray(PaTaData.dataList[_loc1_].maxLevel);
               return;
            }
            _loc1_++;
         }
      }
   }
}

