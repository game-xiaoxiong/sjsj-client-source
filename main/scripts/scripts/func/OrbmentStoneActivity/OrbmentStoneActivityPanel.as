package func.OrbmentStoneActivity
{
   import control.conquer.ConquerControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   
   public class OrbmentStoneActivityPanel extends CommonWindow
   {
      
      private var m_gunziEffVec:Vector.<OrbmentStoneItem>;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,40,40,6,1,true)];
      
      private var m_btnCast:SimpleButton;
      
      private var m_btnGo:SimpleButton;
      
      private var m_txtNums:TextField;
      
      private var m_gridBox:F_absGrid;
      
      private var m_mcBox:MovieClip;
      
      private var m_mcStone:F_itemTip;
      
      private var m_stoneNums:int;
      
      private var canOpen:Boolean = false;
      
      public function OrbmentStoneActivityPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnCast = m_mainView["fla_btnCast"] as SimpleButton;
         m_btnCast.addEventListener("click",onCastClick);
         m_btnGo = m_mainView["fla_btnGo"] as SimpleButton;
         m_btnGo.addEventListener("click",onGoClick);
         m_mcStone = new F_itemTip(m_mainView["fla_mcStone"]);
         m_mcStone.tipWidth = 320;
         m_mcStone.tipContent = "<font color=\'#FFFF00\'>凝铸石：</font>可用于兑换星魂凝铸活动中的高级星魂石三选一宝箱。\n<font color=\'#FFFF00\'>获取途径：</font>\n1.每日通关前两次过关斩将（精英）;\n2.10月3日开放快速购买;\n<font color=\'#FFFF00\'>兑换宝箱前置条件：</font>\n1.熔炼消耗星魂碎片，激活七种水晶;\n2.收集凝铸石*140;";
         m_txtNums = m_mainView["fla_txtNums"];
         m_mcBox = m_mainView["fla_mcBox"];
         m_mcBox.gotoAndStop(1);
         m_gridBox = new F_absGrid(0,m_mainView["fla_gridBox"]);
         m_gridBox.alpha = 0;
         var _loc2_:PropBaseData = GameData.g_propList.getProp(30458);
         m_gridBox.addOrUpdateIcon(_loc2_);
         m_gridBox.addEventListener("mouseOver",onMouseOver);
         m_gridBox.addEventListener("mouseOut",onMouseOut);
         m_gunziEffVec = new Vector.<OrbmentStoneItem>();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_gunziEffVec.push(new OrbmentStoneItem(m_mainView["fla_mcItem" + _loc1_],_loc1_));
            _loc1_++;
         }
      }
      
      private function onCastClick(param1:MouseEvent) : void
      {
         var _loc5_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:MallData = null;
         var _loc4_:PropBaseData = null;
         if(canOpen)
         {
            if(m_stoneNums >= 140)
            {
               _loc5_ = "确认消耗<font color=\'#FF0000\'>凝铸石*140</font>凝铸高级魂石三选一宝箱吗？";
               _loc3_ = new PromptMsgCanCallBack(_loc5_,"提示",2,confirmClick);
               _loc3_.yesLabel = "确定";
               _loc3_.noLabel = "取消";
               PromptWindowControl.getInstance().prompt(_loc3_);
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("需要凝铸石*140个才可进行凝铸");
               _loc2_ = MallDataControl.getInstance().getMallDataById(521070);
               _loc4_ = _loc2_.prop;
               ShopControl.getInstance().openBuyWindow(_loc4_,2,0,_loc2_,true);
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("激活七种水晶才可进行凝铸");
         }
      }
      
      private function confirmClick() : void
      {
         OrbmentStoneActivitySend.requestGetReward();
      }
      
      private function confirmClick1() : void
      {
      }
      
      private function onGoClick(param1:MouseEvent) : void
      {
         this.hide();
         ConquerControl.getInstance().openChoosePanel();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc2_:Array = [];
         _loc2_ = OrbmentStoneControl.getInstance().m_activityList;
         if(_loc2_)
         {
            canOpen = _loc2_.length == 7;
         }
         m_stoneNums = OrbmentStoneControl.getInstance().m_stoneNums;
         m_btnCast.visible = OrbmentStoneControl.getInstance().m_getReward == 0;
         if(m_stoneNums >= 140)
         {
            m_txtNums.htmlText = "<font color = \'#00FF00\'>" + m_stoneNums + "</font>/140";
         }
         else
         {
            m_txtNums.htmlText = "<font color = \'#FF0000\'>" + m_stoneNums + "</font>/140";
         }
         if(canOpen)
         {
            if(m_stoneNums >= 140)
            {
               m_btnCast.filters = null;
            }
            else
            {
               m_btnCast.filters = F_button.FILTER_GREY_COLOR;
            }
         }
         else
         {
            m_btnCast.filters = F_button.FILTER_GREY_COLOR;
         }
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_gunziEffVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_mcBox.gotoAndStop(2);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_mcBox.gotoAndStop(1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "OrbmentStoneActivity";
         mainViewClass = "OrbmentStoneActivityPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

