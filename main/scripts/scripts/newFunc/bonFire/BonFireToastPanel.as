package newFunc.bonFire
{
   import cfg.Global;
   import control.data.DataBackpackControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   
   public class BonFireToastPanel extends CommonWindow
   {
      
      private static const MAX_PROGRESS_VALUE:int = 10000;
      
      private static const COST_ITEM:Array = [22001,22002,22003,22004];
      
      private static const PROGRESS_VALUE:Array = [2,6,30,100];
      
      private var m_txtTime:F_label;
      
      private var m_txtProgress:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_mcTime:MovieClip;
      
      private var m_mcAvatar:MovieClip;
      
      private var m_itemVec:Vector.<F_absGrid>;
      
      private var m_bar:MovieClip;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_toastItem:int;
      
      private var m_alert:Boolean;
      
      public function BonFireToastPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = 415;
         m_mainView.y = 125;
         m_txtTime = new F_label(m_mainView["fla_txtTime"]);
         m_txtProgress = new F_label(m_mainView["fla_txtProgress"]);
         m_txtDesc = new F_label(m_mainView["fla_txtMyProgress"]);
         m_mcTime = m_mainView["fla_mcTime"];
         m_itemVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            _loc2_ = new F_absGrid(_loc1_,m_mainView["fla_mcItem" + _loc1_]);
            _loc2_.content.addEventListener("click",onGridClick);
            _loc2_.buttonMode = true;
            m_itemVec.push(_loc2_);
            _loc1_++;
         }
         m_bar = m_mainView["fla_mcBar"];
         m_bar.gotoAndStop(0);
         m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         m_tip = new F_itemTip(m_btnHelp);
         m_tip.tipWidth = 320;
         m_tip.tipContent = "1、财神每天中午12点，晚上19点会来到桃源村烤火，停留600秒\n2、玩家可以向财神敬酒，600秒后，财神离开\n3、财神喝酒后，离开会留下礼物，礼物存在6分钟（过期礼物会消失），参与敬酒的玩家可领取\n4、财神礼物可出银两";
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemUpdate);
      }
      
      public function onItemUpdate(param1:LocalEvent) : void
      {
         this.refreshCostItemCount();
      }
      
      protected function onGridClick(param1:MouseEvent) : void
      {
         var _loc5_:String = null;
         var _loc6_:PromptMsgCanCallBack = null;
         var _loc2_:MallData = null;
         var _loc3_:String = param1.currentTarget.name;
         var _loc4_:int = int(_loc3_.charAt(_loc3_.length - 1));
         m_toastItem = COST_ITEM[_loc4_];
         var _loc8_:PropBaseData = GameData.g_propList.getProp(COST_ITEM[_loc4_]);
         var _loc7_:int = DataBackpackControl.getInstance().getCountBySubType(COST_ITEM[_loc4_]);
         if(_loc7_ > 0)
         {
            if(!this.m_alert)
            {
               _loc5_ = "消耗道具进行敬酒，是否确认敬酒吗？";
               _loc6_ = new PromptMsgCanCallBack(_loc5_,"提示",4);
               _loc6_.yesLabel = "确定";
               _loc6_.yesCallBack = doToast;
               _loc6_.noLabel = "取消";
               _loc6_.checkLabel = "本次登录不再提示";
               _loc6_.checkBoxCallBack = onCheckBoxCallBack;
               PromptWindowControl.getInstance().prompt(_loc6_);
            }
            else
            {
               doToast();
            }
         }
         else
         {
            _loc2_ = MallDataControl.getInstance().getMallDataById(COST_ITEM[_loc4_]);
            ShopControl.getInstance().openBuyWindow(_loc8_,0,0,_loc2_,true);
         }
      }
      
      private function doToast() : void
      {
         BonFireSend.sendBonFireToast(m_toastItem);
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         this.m_alert = param1;
      }
      
      public function update() : void
      {
         if(this.m_mainView)
         {
            this.refreshCostItemCount();
            this.refreshProgress();
            this.refreshTime();
            this.m_txtDesc.text = "我的敬酒值：" + BonFireControl.getInstance().myToastValue;
         }
      }
      
      private function refreshProgress() : void
      {
         trace("toastProgress = " + BonFireControl.getInstance().toastProgress);
         var _loc3_:Number = BonFireControl.getInstance().toastProgress / 10000;
         var _loc2_:int = _loc3_ * 100;
         this.m_bar.gotoAndStop(_loc2_);
         var _loc1_:Number = int(_loc3_ * 10000) / 100;
         this.m_txtProgress.text = "全服进度:" + _loc1_ + "%";
      }
      
      public function refreshCostItemCount() : void
      {
         var _loc4_:F_absGrid = null;
         var _loc1_:PropBaseData = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc4_ = m_itemVec[_loc2_];
            _loc1_ = GameData.g_propList.getProp(COST_ITEM[_loc2_]);
            _loc3_ = DataBackpackControl.getInstance().getCountBySubType(_loc1_.itemId);
            _loc1_.curHeapNum = _loc3_;
            _loc4_.addOrUpdateIcon(_loc1_);
            if(_loc3_ > 0)
            {
               _loc4_.content.filters = null;
            }
            else
            {
               _loc4_.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            _loc2_++;
         }
      }
      
      public function refreshTime() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(this.m_txtTime)
         {
            this.m_mcTime.visible = BonFireControl.getInstance().toastStatus == 1;
            if(BonFireControl.getInstance().toastStatus == 1)
            {
               _loc2_ = DateManage.getInstance().getTime().time / 1000;
               _loc1_ = BonFireControl.getInstance().toastTime - _loc2_;
               if(_loc1_ < 0)
               {
                  this.m_txtTime.text = "";
               }
               else
               {
                  this.m_txtTime.text = _loc1_.toString();
               }
            }
            else
            {
               this.m_txtTime.text = "";
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "BonFireAnswer";
         mainViewClass = "BonFireToastPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.update();
      }
   }
}

