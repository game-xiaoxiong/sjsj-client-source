package func.driveYearBeast
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   
   public class DriveYearBeastCommitPanel extends CommonWindow
   {
      
      private var m_selectFilter:GlowFilter;
      
      private var m_grid:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      private var m_roleId:int;
      
      private var m_pd1:int;
      
      private var m_pd2:int;
      
      private var m_pd3:int;
      
      private var m_progress:int;
      
      private var m_index:int = 1;
      
      private var m_gunziVec:Vector.<F_absGrid>;
      
      private var m_alert:Boolean = false;
      
      private var m_needArr:Array;
      
      private var m_id:int;
      
      private var m_materialList:Array;
      
      public function DriveYearBeastCommitPanel()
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
         m_gunziVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_gunziVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
            m_gunziVec[_loc1_ - 1].buttonMode = true;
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
         var _loc2_:int = int(this.m_input.text);
         DriveYearBeastSend.requestBeast(m_id,_loc2_);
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
         resourceName = "DriveYearBeast";
         mainViewClass = "SJ_DriveCommit_Mc";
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
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_materialList = DriveYearBeastControl.getInstance().m_materialList;
         var _loc5_:Object = DriveYearBeastControl.getInstance().getExchangeDataById(2);
         var _loc6_:String = String(_loc5_["Param"]);
         var _loc4_:int;
         m_id = _loc4_ = int(_loc6_.split(",")[0]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(_loc4_);
         if(m_materialList.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < m_materialList.length)
            {
               if(_loc4_ == m_materialList[_loc2_][0])
               {
                  m_gunziVec[1].setForceIconText(m_materialList[_loc2_][1]);
                  _loc3_ = int(m_materialList[_loc2_][1]);
               }
               _loc2_++;
            }
         }
         m_gunziVec[1].addOrUpdateIcon(_loc1_);
         m_input.limitMaxNum = _loc3_;
         this.m_input.setTextWithDispatch("1");
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         m_alert = param1;
      }
   }
}

