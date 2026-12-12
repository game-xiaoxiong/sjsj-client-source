package newFunc.scorpion
{
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import newFunc.starNightDance.StarNightDanceSend;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   import utils.ColorTool;
   
   public class CommitMaterialPanel extends CommonWindow
   {
      
      private var m_selectFilter:GlowFilter;
      
      private var m_grid:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_list:Array = [30434,30435,30436];
      
      private var m_gunziVec:Vector.<F_absGrid>;
      
      public function CommitMaterialPanel()
      {
         super();
      }
      
      public function setData(param1:int) : void
      {
         this.m_type = param1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_prePageBtn = new F_button(m_mainView["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mainView["fla_btnNextPage"]);
         m_btnSure = new F_button(m_mainView["fla_onSure"]);
         m_prePageBtn.addEventListener("click",onNumberButtonClick);
         m_nextPageBtn.addEventListener("click",onNumberButtonClick);
         m_btnSure.addEventListener("click",onSure);
         m_gunziVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_gunziVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
            m_gunziVec[_loc1_ - 1].enabled = true;
            m_gunziVec[_loc1_ - 1].buttonMode = true;
            m_gunziVec[_loc1_ - 1].addEventListener("click",onGridClick);
            _loc1_++;
         }
         m_selectFilter = new GlowFilter(16711680,1,10,10,3);
         m_input = new F_limitNumberInput(m_mainView["fla_textPageNum"]);
         refresh();
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = int(this.m_input.text);
         var _loc2_:int = scorpionControl.getInstance().m_turns;
         if(_loc3_ <= 0)
         {
            PromptControl.getInstance().autoDestroyText("数量不能为0");
            return;
         }
         if(this.m_type == 1)
         {
            _loc4_ = scorpionControl.getInstance().m_teamId;
            if(scorpionControl.getInstance().isFinishMileage(_loc4_))
            {
               PromptControl.getInstance().autoDestroyText("你支援的车队已经到终点了，快去帮忙助力其他队伍吧~");
            }
            else
            {
               StarNightDanceSend.requestSupport(_loc2_,_loc4_,m_list[m_index],_loc3_);
            }
         }
         if(this.m_type == 2)
         {
            _loc5_ = scorpionControl.getInstance().m_helpTeamId;
            if(_loc5_ == -1)
            {
               PromptControl.getInstance().autoDestroyText("你还没有选择要助力的车队呢(鼠标点击赛道上角色即可)");
               return;
            }
            StarNightDanceSend.requestSupport(_loc2_,_loc5_,m_list[m_index],_loc3_);
         }
         scorpionControl.getInstance().m_ifClickRacePoint = false;
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gunziVec.indexOf(F_absGrid(param1.currentTarget));
         m_index = _loc2_;
         this.refresh();
      }
      
      private function onNumberButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.m_input.text);
         switch(param1.target)
         {
            case this.m_nextPageBtn:
               _loc2_ += 1;
               break;
            case this.m_prePageBtn:
               _loc2_--;
         }
         if(_loc2_ <= 0)
         {
            _loc2_ = 1;
         }
         this.m_input.setTextWithDispatch(String(_loc2_));
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ScorpionPanel";
         mainViewClass = "SJ_CommitAidMaterial_MC";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         refresh();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         refresh();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.setFocus(true);
         refresh();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         this.setFocus(false);
      }
      
      override public function setFocus(param1:Boolean) : void
      {
         super.setFocus(param1);
         this.m_input.sem_textocus(param1);
         this.m_input.setSelection(this.m_input.text.length,this.m_input.text.length);
      }
      
      public function refresh() : void
      {
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc5_:Array = [];
         var _loc1_:int = scorpionControl.getInstance().m_waterNum;
         var _loc2_:int = scorpionControl.getInstance().m_bakedBunNum;
         var _loc4_:int = scorpionControl.getInstance().m_meatNum;
         _loc5_ = [_loc1_,_loc2_,_loc4_];
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            if(_loc5_[_loc3_] > 0)
            {
               m_gunziVec[_loc3_].content.filters = [];
            }
            else
            {
               m_gunziVec[_loc3_].content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            m_gunziVec[_loc3_].addOrUpdateIconByPropId(m_list[_loc3_]);
            m_gunziVec[_loc3_].setForceIconText(_loc5_[_loc3_]);
            _loc3_++;
         }
         m_gunziVec[m_index].content.filters = [m_selectFilter];
         this.m_input.limitMaxNum = _loc5_[m_index];
         var _loc6_:String = _loc5_[m_index];
         this.m_input.setTextWithDispatch(_loc6_);
      }
   }
}

