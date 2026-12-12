package func.WeekRecharge
{
   import cfg.Global;
   import common.php_interface.PayJs;
   import control.TimeManage;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.DateManage;
   
   public class WeekRechargePanel extends F_window
   {
      
      private static const ITEM_NUM:int = 4;
      
      private var m_txtDescribe:F_label;
      
      private var m_mcMonth:MovieClip;
      
      private var m_btnGetGift:F_button;
      
      private var m_btnGoRecharge:F_button;
      
      private var m_items:Vector.<F_absGrid>;
      
      private var m_movieClips:Vector.<MovieClip>;
      
      private var m_timeDay:F_label;
      
      private var m_timeHour:F_label;
      
      private var m_timeSeconds:F_label;
      
      private var m_timer:Timer;
      
      private var _nowTime:int;
      
      private var _patch:int;
      
      public function WeekRechargePanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["WeekRecharge"];
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_WeekRecharge_Mc") as MovieClip;
         m_btnGetGift = new F_button(m_mainView["fla_btnGetGift"] as SimpleButton);
         m_btnGetGift.enabled = false;
         m_btnGoRecharge = new F_button(m_mainView["fla_btnGoRecharge"] as SimpleButton);
         m_btnGoRecharge.addEventListener("click",onGoRecharge);
         m_txtDescribe = new F_label(m_mainView["fla_txtDescribe"] as TextField);
         m_txtDescribe.bold = true;
         m_items = new Vector.<F_absGrid>();
         m_movieClips = new Vector.<MovieClip>();
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = m_mainView["fla_mcIcon" + _loc2_] as MovieClip;
            m_items.push(new F_absGrid(_loc2_,_loc1_["fla_mcIcon"] as MovieClip));
            m_movieClips.push(_loc1_);
            this.pushMovingObject(_loc1_["fla_mcEffect"] as MovieClip);
            _loc2_++;
         }
         m_timeDay = new F_label(m_mainView["fla_timeDay"] as TextField);
         m_timeHour = new F_label(m_mainView["fla_timeHour"] as TextField);
         m_timeSeconds = new F_label(m_mainView["fla_timeSeconds"] as TextField);
         updateActivity();
         addAllEventListener();
         super.createChildren();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateActivity();
         addAllEventListener();
      }
      
      override public function hide() : void
      {
         super.hide();
         removeAllEventListener();
         TimeManage.getInstance().remove(updateRefreshTime);
      }
      
      private function addAllEventListener() : void
      {
         m_btnGetGift.addEventListener("click",onGetGift);
         m_btnGoRecharge.addEventListener("click",onGoRecharge);
      }
      
      private function removeAllEventListener() : void
      {
         m_btnGetGift.removeEventListener("click",onGetGift);
         m_btnGoRecharge.removeEventListener("click",onGoRecharge);
      }
      
      private function onGetGift(param1:MouseEvent) : void
      {
         WeekRechargeSend.sendWeekChargeGift(WeekRrchareControl.getInstance().charge_show_tpye);
      }
      
      private function onGoRecharge(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      public function updateActivity() : void
      {
         var _loc4_:int = 0;
         _loc4_ = 0;
         var _loc2_:F_absGrid = null;
         var _loc5_:PropBaseData = null;
         var _loc3_:int = WeekRrchareControl.getInstance().charge_show_tpye;
         var _loc1_:Array = WeekRrchareControl.getInstance().getRewardDataByIndex(_loc3_);
         if(!_loc1_)
         {
            _loc4_ = 0;
            while(_loc4_ < 4)
            {
               m_movieClips[_loc4_].visible = false;
               _loc4_++;
            }
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc2_ = m_items[_loc4_] as F_absGrid;
            _loc5_ = GameData.g_propList.getProp(_loc1_.rewardArray[_loc4_][0]);
            if(_loc5_)
            {
               _loc5_.curHeapNum = _loc1_.rewardArray[_loc4_][1];
            }
            _loc2_.addOrUpdateIcon(_loc5_);
            _loc4_++;
         }
         updateStatus();
         TimeManage.getInstance().add(1000,updateRefreshTime);
      }
      
      private function updateRefreshTime() : void
      {
         var _loc1_:int = WeekRrchareControl.getInstance().limitTime;
         var _loc6_:int = DateManage.getInstance().getTime().getTime() / 1000;
         var _loc5_:int = _loc1_ - _loc6_;
         var _loc2_:int = _loc5_ / 3600;
         _loc5_ -= _loc2_ * 3600;
         var _loc4_:int = _loc5_ / 60;
         var _loc3_:int = _loc5_ -= _loc4_ * 60;
         m_timeDay.text = getTimeFormat(_loc2_);
         m_timeHour.text = getTimeFormat(_loc4_);
         m_timeSeconds.text = getTimeFormat(_loc3_);
      }
      
      private function getTimeFormat(param1:int) : String
      {
         if(param1 > 9)
         {
            return "" + param1;
         }
         return "0" + param1;
      }
      
      public function updateStatus() : void
      {
         if(!m_mainView)
         {
            return;
         }
         switch(WeekRrchareControl.getInstance().status)
         {
            case 0:
               m_btnGetGift.visible = false;
               m_btnGoRecharge.visible = true;
               break;
            case 1:
               m_btnGetGift.enabled = true;
               m_btnGetGift.visible = true;
               m_btnGoRecharge.visible = false;
               break;
            case 2:
               m_btnGetGift.enabled = false;
               m_btnGetGift.visible = true;
               m_btnGoRecharge.visible = false;
         }
      }
   }
}

