package func.TurnWasteIntoTreasure
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_GridPack;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class TurnWastePanel extends CommonWindow
   {
      
      private static const NUM_OF_TURN:int = 10;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var LINGQI:int = 1;
      
      private var HUNLI:int = 2;
      
      private var XINGHUN:int = 3;
      
      private var m_kBackpack:TurnWasteBackpackPanel;
      
      private var m_vecItem:Vector.<F_GridPack>;
      
      private var m_btnReward:SimpleButton;
      
      private var m_mcGridReward:F_absGrid;
      
      private var m_txtNum:TextField;
      
      private var m_txtTimes:TextField;
      
      private var m_num:int = 0;
      
      private var m_id:int;
      
      private var m_help:F_itemTip;
      
      private var costlist:Array = [];
      
      private var costIdList:Array = [];
      
      private var costNumList:Array = [];
      
      public function TurnWastePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:F_GridPack = null;
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage4"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_kBackpack = new TurnWasteBackpackPanel(m_mainView["fla_mcPack"]);
         m_vecItem = new Vector.<F_GridPack>();
         _loc2_ = 1;
         while(_loc2_ <= 10)
         {
            _loc1_ = new F_GridPack(_loc2_,m_mainView["fla_mcGrid" + _loc2_]);
            _loc1_.funClcik = OnGridDelete;
            m_vecItem.push(_loc1_);
            _loc1_.lock = false;
            _loc2_++;
         }
         m_currentPage = 1;
         m_mcGridReward = new F_absGrid(0,m_mainView["fla_mcGridReward"]);
         m_btnReward = m_mainView["fla_btnReward"];
         m_btnReward.addEventListener("click",OnReward);
         m_txtNum = m_mainView["fla_txtNum"];
         m_txtTimes = m_mainView["fla_txtTimes"];
         m_help = new F_itemTip(m_mainView["fla_help"]);
         m_help.tipContent = "当幸运值范围在30-49分时可获得低级宝箱，\n50-99可获得中级宝箱，\n100-110分可获得高级宝箱。\n炼化的最低幸运值要求为30分，而幸运值单次上限为110分。";
         upCurrent();
      }
      
      private function OnReward(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         var _loc4_:PropBaseData = null;
         var _loc3_:PromptMsgCanCallBack = null;
         if(m_num < 30)
         {
            PromptControl.getInstance().autoDestroyText("幸运值低于于最低炼化限制");
            return;
         }
         if(m_num > 110)
         {
            PromptControl.getInstance().autoDestroyText("幸运值高于最高炼化限制");
            return;
         }
         if(costlist.length > 0)
         {
            _loc4_ = GameData.g_propList.getProp(m_id);
            _loc2_ = "已累计幸运值：<font color=\'#ff0000\'>" + m_num + "</font>，可兑换<font color=\'#ff0000\'>" + _loc4_.name + "</font>宝箱，是否确认兑换";
            _loc3_ = new PromptMsgCanCallBack(_loc2_,"提示",2,onOk);
            _loc3_.yesLabel = "确定";
            _loc3_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc3_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("没有材料");
         }
      }
      
      private function onOk() : void
      {
         TurnWasteSend.requestTaskReward(m_currentPage,costlist);
      }
      
      public function updateMaterial(param1:PropBaseData) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(costlist.length < 10)
         {
            _loc3_ = costIdList.indexOf(param1.id);
            _loc2_ = costIdList.indexOf(param1.curHeapNum);
            if(_loc3_ == -1 && _loc2_ == -1)
            {
               costlist.push(param1);
               costIdList.push(param1.id);
               costNumList.push(param1.curHeapNum);
            }
            else if(_loc3_ != -1 && _loc2_ == -1)
            {
               costlist[_loc3_].curHeapNum = param1.curHeapNum;
               costNumList[_loc3_] = param1.curHeapNum;
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("已添加该材料");
            }
            if(costlist.length == 0)
            {
               costlist.push(param1);
               costIdList.push(param1.id);
               costNumList.push(param1.curHeapNum);
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("炉子已满，无法添加新材料");
         }
         updateCost();
      }
      
      private function OnGridDelete(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < costlist.length)
         {
            if(costlist[_loc3_].id == param2)
            {
               costlist.splice(_loc3_,1);
               costIdList.splice(_loc3_,1);
               costNumList.splice(_loc3_,1);
            }
            _loc3_++;
         }
         updateCost();
      }
      
      private function updateCost() : void
      {
         var _loc3_:PropBaseData = null;
         var _loc1_:F_GridPack = null;
         var _loc4_:int = 0;
         m_num = 0;
         _loc4_ = 0;
         while(_loc4_ < 10)
         {
            _loc1_ = m_vecItem[_loc4_];
            _loc3_ = costlist[_loc4_];
            _loc1_.addOrUpdateIcon(_loc3_,6,true);
            if(_loc3_)
            {
               m_num += costlist[_loc4_].curHeapNum * costlist[_loc4_].turnValue;
            }
            _loc4_++;
         }
         m_txtNum.htmlText = m_num.toString();
         var _loc2_:int = TurnWasteControl.getInstance().getRewardByLimit(m_currentPage,m_num);
         m_id = _loc2_;
         m_mcGridReward.addOrUpdateIconByPropId(_loc2_);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TurnWasteIntoTreasure";
         mainViewClass = "TurnWasteIntoTreasurePanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         clean();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         upCurrent();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         upCurrent();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         TurnWasteControl.getInstance().m_currentPage = m_currentPage;
         this.upCurrent();
         clean();
      }
      
      public function upCurrent() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_kBackpack.Update();
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         m_txtTimes.htmlText = "今日剩余次数：<font color=\'#00ff00\'>" + TurnWasteControl.getInstance().m_remainNum + "</font>";
         m_txtNum.htmlText = "0";
         updateCost();
      }
      
      public function clean() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_vecItem[_loc1_].addOrUpdateIcon(null,6,true);
            _loc1_++;
         }
         costlist = [];
         costIdList = [];
         costNumList = [];
         m_mcGridReward.addOrUpdateIconByPropId(0);
         m_txtNum.htmlText = "0";
      }
   }
}

