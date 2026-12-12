package newFunc.soulSolvingActivity
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.hellSevenGod.HellSevenGodTaskItem;
   import newFunc.hellSevenGod.HellSeventGodControl;
   import ui.commonComponent.CommonWindow;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class soulSolvingActivityPanel extends CommonWindow
   {
      
      public static const ITEM_NUM:int = 6;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_vecTask:Vector.<HellSevenGodTaskItem>;
      
      private var m_lotteryItemVec:Vector.<soulSolvingLotteryItems>;
      
      private var m_prePage:SimpleButton;
      
      private var m_nextPage:SimpleButton;
      
      private var m_numPage:F_label;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_tip:F_itemTip;
      
      private var m_txtDate:TextField;
      
      public function soulSolvingActivityPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         super.abs_initChildrenName();
         m_mainView.x = 10;
         m_mainView.y = -15;
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_vecTask = new Vector.<HellSevenGodTaskItem>();
         _loc5_ = 0;
         while(_loc5_ < 6)
         {
            m_vecTask.push(new HellSevenGodTaskItem(m_mainView["fla_taskItem" + _loc5_]));
            _loc5_++;
         }
         m_tip = new F_itemTip(m_mainView["fla_btnTips"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>说明：</font>\n活动期间使用高级洗魂珠洗魂150次以上(包括150次)未出过鎏霆，如果之前有出过则不符合补发规则\n<font color=\'#00FF00\'>补发流程：</font>\n<font color=\'#00FF00\'>1.</font>玩家提供活动截图，截图需要显示角色名、使用高级洗魂珠洗魂次数，是否洗出鎏霆等信息\n\n<font color=\'#00FF00\'>2.</font>玩家提供账号密码并允许官方人员登录进行操作\n\n<font color=\'#00FF00\'>3.</font>必须指定武魂使用鎏霆魂解，不能发送魂解道具存放背包\n\n<font color=\'#00FF00\'>4.</font>如玩家3天内不提供上述操作，默认玩家放弃本次补发，并且后续不进行第二次的补发判断\n\n<font color=\'#00FF00\'>注:</font>补发只能触发一次，后续不进行第二次补发，活动过期补发规则失效，活动解释权归官方所有";
         m_txtDate = m_mainView["fla_txtDate"];
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("HELL_SEVEN_GOD");
         var _loc6_:String = _loc1_["Param4"];
         var _loc4_:Array = _loc6_.split(";");
         _loc2_ = [];
         _loc3_ = [];
         _loc2_ = _loc4_[0].split(",");
         _loc3_ = _loc4_[1].split(",");
         m_txtDate.text = _loc2_[0] + "." + _loc2_[1] + "-" + _loc3_[0] + "." + _loc3_[1];
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "soulSolvingActivity";
         mainViewClass = "soulSolvingActivityPanel";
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
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         update();
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         var _loc1_:Array = HellSeventGodControl.getInstance().taskRewardList;
         m_maxPage = HellSeventGodControl.getInstance().taskRewardList.length / 6 + 1;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            _index = (m_curPage - 1) * 6 + _loc2_;
            m_vecTask[_loc2_].update(HellSeventGodControl.getInstance().taskRewardList[_loc2_ + (m_currentPage - 1) * 6],m_currentPage);
            _loc2_++;
         }
      }
   }
}

