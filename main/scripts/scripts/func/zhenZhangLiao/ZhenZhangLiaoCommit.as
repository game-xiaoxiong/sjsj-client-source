package func.zhenZhangLiao
{
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_limitNumberInput;
   import utils.CommonUtils;
   
   public class ZhenZhangLiaoCommit extends CommonWindow
   {
      
      private var m_resurceName:String = "";
      
      private var m_mainViewClass:String = "";
      
      private var m_event:String = "";
      
      private var m_selectFilter:GlowFilter;
      
      private var m_grid:F_absGrid;
      
      private var m_btnSure:F_button;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var m_input:F_limitNumberInput;
      
      private var m_index:int;
      
      private var m_gunziVec:Vector.<F_absGrid>;
      
      private var m_materialId:int;
      
      private var m_list:Array;
      
      private var m_rewardMallList:Array;
      
      private var m_isLeft:int;
      
      public function ZhenZhangLiaoCommit()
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
            m_gunziVec[_loc1_ - 1].visible = false;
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
         var _loc3_:String = m_event;
         if("COLLECT_ZHANGLIAO" === _loc3_)
         {
            ZhenZhangLiaoSend.requestCommitMaterial(m_materialId,_loc2_);
         }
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
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:Object = ZhenZhangLiaoControl.getInstance().getRewardDataById(1);
         m_rewardMallList = CommonUtils.readRewardArrFromXML(_loc1_["Param"]);
         var _loc4_:PropBaseData = m_rewardMallList[0];
         m_materialId = _loc4_.id;
         m_gunziVec[1].addOrUpdateIconByPropId(m_materialId);
         var _loc3_:int = 0;
         if(m_list != null)
         {
            _loc2_ = 0;
            while(_loc2_ < m_list.length)
            {
               if(m_materialId == m_list[_loc2_][0])
               {
                  _loc3_ = int(m_list[_loc2_][1]);
               }
               _loc2_++;
            }
         }
         m_gunziVec[1].setForceIconText(_loc3_);
         m_input.limitMaxNum = _loc3_;
         this.m_input.setTextWithDispatch("1");
      }
      
      public function setResource(param1:String, param2:String, param3:String) : void
      {
         resourceName = param1;
         mainViewClass = param2;
         m_event = param3;
      }
      
      public function setData(param1:Array) : void
      {
         m_list = param1;
         this.refresh();
      }
      
      public function setIsLeft(param1:int) : void
      {
         this.m_isLeft = param1;
      }
   }
}

