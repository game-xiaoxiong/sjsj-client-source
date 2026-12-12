package func.xiLeYuanXiao
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.drawlots.DiscountItem;
   import func.drawlots.TaskItem;
   import func.fireWork.FireWorkControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import wx.events.ItemClickEvent;
   
   public class XiLeYuanXiaoPanel extends CommonWindow
   {
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_tip:F_itemTip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_mcRedPoint1:MovieClip;
      
      private var m_mcRedPoint2:MovieClip;
      
      private var m_mcRedPoint3:MovieClip;
      
      private var m_signItemVec:Vector.<SignItem>;
      
      private var m_taskVec:Vector.<TaskItem>;
      
      private var m_discountVec:Vector.<DiscountItem>;
      
      private var m_btnDrawLot:SimpleButton;
      
      private var m_btnMake:SimpleButton;
      
      private var MATERIAL_LIST:Array = [23106,23107,23108];
      
      private var m_materialNum1:int = 0;
      
      private var m_materialNum2:int = 0;
      
      private var m_materialNum3:int = 0;
      
      private var m_txtMaterial1:TextField;
      
      private var m_txtMaterial2:TextField;
      
      private var m_txtMaterial3:TextField;
      
      public function XiLeYuanXiaoPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mcPage1"];
         m_mc2 = m_mainView["fla_mcPage2"];
         m_mc3 = m_mainView["fla_mcPage3"];
         m_mcRedPoint1 = m_mainView["fla_mcRedPoint1"];
         m_mcRedPoint1.visible = false;
         m_mcRedPoint2 = m_mainView["fla_mcRedPoint2"];
         m_mcRedPoint2.visible = false;
         m_mcRedPoint3 = m_mainView["fla_mcRedPoint3"];
         m_mcRedPoint3.visible = false;
         m_tip = new F_itemTip(m_mainView["fla_btnTips"]);
         m_tip.tipWidth = 420;
         this.initPage1();
         this.initPage2();
         this.initPage3();
      }
      
      private function initPage1() : void
      {
         var _loc1_:int = 0;
         m_signItemVec = new Vector.<SignItem>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_signItemVec.push(new SignItem(m_mc1["fla_mcItem" + (_loc1_ + 1)],_loc1_ + 1));
            _loc1_++;
         }
      }
      
      private function initPage2() : void
      {
         var _loc1_:int = 0;
         m_taskVec = new Vector.<TaskItem>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_taskVec.push(new TaskItem(m_mc2["fla_mcTask" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_btnDrawLot = m_mc2["fla_btnDrawLot"];
         m_btnDrawLot.addEventListener("click",onDrawLot);
         m_btnDrawLot.filters = ColorTool.FILTER_GREY_COLOR;
         m_btnMake = m_mc2["fla_btnMake"];
         m_btnMake.addEventListener("click",onMake);
         m_btnMake.filters = ColorTool.FILTER_GREY_COLOR;
         m_txtMaterial1 = m_mc2["fla_txtMaterial1"];
         m_txtMaterial1.text = "0";
         m_txtMaterial2 = m_mc2["fla_txtMaterial2"];
         m_txtMaterial2.text = "0";
         m_txtMaterial3 = m_mc2["fla_txtMaterial3"];
         m_txtMaterial3.text = "0";
      }
      
      private function initPage3() : void
      {
         var _loc1_:int = 0;
         m_discountVec = new Vector.<DiscountItem>();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_discountVec.push(new DiscountItem(m_mc3["fla_mcItem" + _loc1_],_loc1_));
            _loc1_++;
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mc1.visible = true;
               m_mc2.visible = false;
               m_mc3.visible = false;
               this.update1();
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
               m_mc3.visible = false;
               this.update2();
               break;
            case 2:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               this.update3();
         }
         this.showTips(m_currentPage);
         m_tip.visible = m_currentPage != 3;
      }
      
      private function update1() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_signItemVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      private function update2() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            m_taskVec[_loc2_].update();
            _loc2_++;
         }
         var _loc1_:Array = XiLeYuanXiaoControl.getInstance().m_materialList;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            if(_loc1_[_loc3_][0] == this.MATERIAL_LIST[0])
            {
               m_materialNum1 = _loc1_[_loc3_][1];
            }
            if(_loc1_[_loc3_][0] == this.MATERIAL_LIST[1])
            {
               m_materialNum2 = _loc1_[_loc3_][1];
            }
            if(_loc1_[_loc3_][0] == this.MATERIAL_LIST[2])
            {
               m_materialNum3 = _loc1_[_loc3_][1];
            }
            _loc3_++;
         }
         if(m_materialNum3 <= 0)
         {
            m_btnDrawLot.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_btnDrawLot.filters = null;
         }
         if(m_materialNum1 <= 0 || m_materialNum2 <= 0)
         {
            m_btnMake.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_btnMake.filters = null;
         }
         m_txtMaterial1.text = m_materialNum1;
         m_txtMaterial2.text = m_materialNum2;
         m_txtMaterial3.text = m_materialNum3;
      }
      
      private function update3() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_discountVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      private function onDrawLot(param1:MouseEvent) : void
      {
         if(m_materialNum3 <= 0)
         {
            PromptControl.getInstance().autoDestroyText("元宵不足");
            return;
         }
         XiLeYuanXiaoSend.requestDrawLot();
      }
      
      private function onMake(param1:MouseEvent) : void
      {
         if(m_materialNum1 <= 0 || m_materialNum2 <= 0)
         {
            PromptControl.getInstance().autoDestroyText("资源不足");
            return;
         }
         XiLeYuanXiaoSend.requestMakeYuanXiao();
      }
      
      public function updateRedPoint(param1:int, param2:int, param3:int) : void
      {
         var _loc5_:TextField = null;
         var _loc4_:TextField = null;
         var _loc6_:TextField = null;
         if(m_mcRedPoint1 != null)
         {
            m_mcRedPoint1.visible = param1 > 0;
            _loc5_ = m_mcRedPoint1["fla_txtRedPointCounts"];
            _loc5_.text = param1;
         }
         if(m_mcRedPoint2 != null)
         {
            m_mcRedPoint2.visible = param2 > 0;
            _loc4_ = m_mcRedPoint2["fla_txtRedPointCounts"];
            _loc4_.text = param2;
         }
         if(m_mcRedPoint3 != null)
         {
            m_mcRedPoint3.visible = param3 > 0;
            _loc6_ = m_mcRedPoint3["fla_txtRedPointCounts"];
            _loc6_.text = param3;
         }
      }
      
      private function showTips(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               m_tip.tipContent = "<font color=\'#00FF00\'>元夕签到活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每日登录游戏，即可直接领取当天的签到奖励。\n<font color=\'#00FF00\'>2.</font>若错过登录，可通过花费元宝进行补签。";
               break;
            case 1:
               m_tip.tipContent = "<font color=\'#00FF00\'>团圆厨房活动规则：</font>\n<font color=\'#00FF00\'>1.</font>收集1个元宵皮和1份豆沙馅，即可制作1枚团圆元宵。\n<font color=\'#00FF00\'>2.</font>品尝制作好的元宵，可获得1份团圆奖励。\n<font color=\'#00FF00\'>3.</font>完成每日任务，可获得元宵皮与豆沙馅，任务每天重置。\n<font color=\'#00FF00\'>团圆厨房概率展示：</font>\n" + FireWorkControl.getInstance().getRatioDesc2();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "XiLeYuanXiaoPanel";
         mainViewClass = "SJ_XiLeYuanXiao_Main";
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

