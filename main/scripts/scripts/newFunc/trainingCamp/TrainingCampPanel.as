package newFunc.trainingCamp
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.ActivitySend;
   import ui.commonComponent.CommonWindow;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   import wx.collections.ArrayCollection;
   import wx.events.ItemClickEvent;
   
   public class TrainingCampPanel extends CommonWindow
   {
      
      private var itemListPanel:TrainingCampItemList;
      
      private var m_dataProvider:ArrayCollection = new ArrayCollection();
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_txtScore:TextField;
      
      private var m_rewardArr:Array;
      
      private var m_btnRewardArr:Array;
      
      private var m_progress:MovieClip;
      
      private var list1:Array;
      
      private var m_taskArr:Array;
      
      private var m_redArr:Array;
      
      public function TrainingCampPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc5_:int = 0;
         var _loc7_:MovieClip = null;
         var _loc3_:F_absGrid = null;
         var _loc4_:MovieClip = null;
         var _loc8_:MovieClip = null;
         var _loc6_:TextField = null;
         super.abs_initChildrenName();
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(55);
         var _loc2_:Array = StringUtil.extractStringToArrayArr(_loc1_["Param1"]);
         list1 = StringUtil.extractStringToNumberArray(_loc1_["Param2"]);
         itemListPanel = new TrainingCampItemList(m_mainView["fla_mcOutputLayer"],m_mainView["fla_mcScroll"]);
         itemListPanel.itemRenderer = new TrainingCampItemRender();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage3"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage4"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage5"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage6"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnPage7"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_txtScore = m_mainView["fla_txtScore"];
         m_progress = m_mainView["fla_mcProgress"];
         m_progress.gotoAndStop(1);
         m_rewardArr = [];
         m_btnRewardArr = [];
         m_redArr = [];
         _loc5_ = 0;
         while(_loc5_ < 7)
         {
            if(_loc5_ < 5)
            {
               _loc7_ = m_mainView["fla_mcReward" + _loc5_]["fla_mcGot"];
               _loc7_.visible = false;
               _loc3_ = new F_absGrid(0,m_mainView["fla_mcReward" + _loc5_]["fla_mcReward"]);
               _loc3_.addOrUpdateIconByNormalId(_loc2_[_loc5_]);
               _loc3_.addEventListener("click",onClick);
               m_btnRewardArr.push(_loc3_);
               _loc4_ = m_mainView["fla_mcReward" + _loc5_]["fla_mcBg"];
               _loc4_.gotoAndStop(1);
               _loc8_ = m_mainView["fla_mcReward" + _loc5_]["fla_Bg1"];
               _loc8_.gotoAndStop(1);
               _loc6_ = m_mainView["fla_mcReward" + _loc5_]["fls_txtScore"];
               _loc6_.text = list1[_loc5_];
               m_rewardArr.push([_loc7_,_loc4_,_loc8_]);
            }
            m_redArr.push(m_mainView["fla_mcRedot" + _loc5_]);
            _loc5_++;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnRewardArr.indexOf(F_absGrid(param1.currentTarget));
         ActivitySend.requestTrainingCampScoreReward(_loc2_ + 1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TrainingCamp";
         mainViewClass = "TrainingCampPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         m_currentPage = TrainingCampControl.getInstance().day < 8 ? TrainingCampControl.getInstance().day : 7;
         if(m_currentPage <= 0)
         {
            m_currentPage = 1;
         }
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
      
      public function updateList() : void
      {
         var _loc2_:* = null;
         var _loc1_:int = 0;
         m_dataProvider.removeAllItem();
         if(m_taskArr && m_taskArr[m_currentPage - 1])
         {
            m_taskArr[m_currentPage - 1].sort(compare);
            _loc1_ = 0;
            while(_loc1_ < m_taskArr[m_currentPage - 1].length)
            {
               m_dataProvider.addItem(TrainingCampControl.getInstance().getTaskDay(m_currentPage - 1,_loc1_));
               _loc1_++;
            }
            itemListPanel.dataProvider = m_dataProvider;
         }
      }
      
      private function compare(param1:Object, param2:Object) : int
      {
         var _loc3_:Array = TrainingCampControl.getInstance().getTaskArr(param1["Id"]);
         var _loc4_:Array = TrainingCampControl.getInstance().getTaskArr(param2["Id"]);
         var _loc6_:int = 1;
         var _loc5_:int = 1;
         if(_loc3_[1] == 1)
         {
            _loc6_ = 2;
         }
         else if(_loc3_[0] >= int(param1["Progress"]))
         {
            _loc6_ = 0;
         }
         if(_loc4_[1] == 1)
         {
            _loc5_ = 2;
         }
         else if(_loc4_[0] >= int(param2["Progress"]))
         {
            _loc5_ = 0;
         }
         if(_loc6_ == _loc5_)
         {
            return int(param1["Id"]) - int(param2["Id"]);
         }
         return _loc6_ - _loc5_;
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         var _loc2_:int = TrainingCampControl.getInstance().score;
         m_txtScore.text = _loc2_;
         if(_loc2_)
         {
            m_progress.gotoAndStop(int(_loc2_ * 100 / list1[4]));
         }
         m_taskArr = TrainingCampControl.getInstance().taskList;
         var _loc3_:Array = TrainingCampControl.getInstance().rewardArr;
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            if(_loc1_ < 5)
            {
               if(_loc3_ && _loc3_[_loc1_])
               {
                  m_rewardArr[_loc1_][0].visible = true;
               }
               if(_loc2_ >= list1[_loc1_])
               {
                  m_rewardArr[_loc1_][1].gotoAndStop(2);
                  m_rewardArr[_loc1_][2].gotoAndStop(2);
               }
            }
            m_redArr[_loc1_].visible = false;
            if(_loc1_ < TrainingCampControl.getInstance().day)
            {
               m_tabBar.setButtonEnable(_loc1_ + 1,true);
               if(TrainingCampControl.getInstance().checkAllTaskComplete(_loc1_))
               {
                  m_redArr[_loc1_].visible = true;
               }
            }
            else
            {
               m_tabBar.setButtonEnable(_loc1_ + 1,false);
            }
            _loc1_++;
         }
         updateList();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
   }
}

