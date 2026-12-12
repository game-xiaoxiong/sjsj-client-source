package func.ZhouYuActivity
{
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import func.dongzhuoExchange.DongzhuoExchangeControl;
   import func.summerSea.SummerSeaControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   import utils.CommonUtils;
   
   public class ZhouYuSacrificePanel extends CommonWindow
   {
      
      private var m_selectFilter:GlowFilter;
      
      private var m_grid:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      private var m_index:int;
      
      private var m_gunziVec:Vector.<F_absGrid>;
      
      private var m_data:Object;
      
      private var rewardIdList:Array;
      
      public function ZhouYuSacrificePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.x = -13;
         m_mainView.y = -25;
         m_prePageBtn = new F_button(m_mainView["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mainView["fla_btnNextPage"]);
         m_btnSure = new F_button(m_mainView["fla_onSure"]);
         m_prePageBtn.addEventListener("click",onNumberButtonClick);
         m_nextPageBtn.addEventListener("click",onNumberButtonClick);
         m_btnSure.addEventListener("click",onSure);
         m_data = SummerSeaControl.getInstance().getRewardDataById(1);
         m_gunziVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_gunziVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
            m_gunziVec[_loc1_ - 1].visible = false;
            m_gunziVec[_loc1_ - 1].addEventListener("click",onGridClick);
            _loc1_++;
         }
         m_gunziVec[1].visible = true;
         m_selectFilter = new GlowFilter(16711680,1,10,10,3);
         m_input = new F_limitNumberInput(m_mainView["fla_textPageNum"]);
         refresh();
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gunziVec.indexOf(F_absGrid(param1.currentTarget));
         m_index = _loc2_;
         this.refresh();
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc2_:int = int(this.m_input.text);
         _loc4_ = rewardIdList[m_index];
         if(m_index == 2)
         {
            _loc4_ = rewardIdList[1];
         }
         var _loc3_:int = int(_loc4_.id);
         ZhouYuActivitySend.requestTrial(_loc3_,_loc2_);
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
         resourceName = "ZhouYuActivity";
         mainViewClass = "SJ_Commit_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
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
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         rewardIdList = CommonUtils.readRewardArrFromXML(m_data["ProcessItem"]);
         var _loc3_:PropBaseData = rewardIdList[0];
         m_gunziVec[1].addOrUpdateIconByPropId(_loc3_.id);
         var _loc1_:Array = DongzhuoExchangeControl.getInstance().m_resArr;
         if(_loc1_ != null)
         {
            _loc2_ = int(_loc1_[_loc3_.id]);
            m_gunziVec[1].setForceIconText(_loc2_);
            if(m_index == 0)
            {
               m_input.limitMaxNum = _loc2_;
            }
            if(m_index == 2)
            {
               m_input.limitMaxNum = _pd2;
            }
         }
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_gunziVec[_loc4_].setUnSelectEffect();
            _loc4_++;
         }
         m_gunziVec[m_index].setSelectEffect();
         this.m_input.setTextWithDispatch("1");
      }
   }
}

