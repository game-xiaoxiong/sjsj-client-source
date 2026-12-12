package func.awakeWeaponSystem.ui
{
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.awakeWeaponSystem.WeaponMaterialDataControl;
   import func.awakeWeaponSystem.WeaponSystemControl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class MaterialInfoPanel extends CommonWindow
   {
      
      private var m_gridCur:F_absGrid;
      
      private var m_txtCurName:F_label;
      
      private var m_txtCurHave:F_label;
      
      private var m_txtCurDesc:F_label;
      
      private var m_btnPutIn:SimpleButton;
      
      private var m_gridRoot:F_absGrid;
      
      private var m_stepGridVec:Vector.<StepGrid>;
      
      private var m_rootProp:PropBaseData;
      
      private var m_jumpView:JumpView;
      
      private var m_synthView:SynthView;
      
      private var m_rootGrid:F_absGrid;
      
      private var m_stepList:Vector.<PropBaseData>;
      
      private var m_stepIndex:int = 0;
      
      public function MaterialInfoPanel()
      {
         super();
      }
      
      public function showByRootProp(param1:PropBaseData) : void
      {
         m_rootProp = param1;
         super.show();
      }
      
      override public function show() : void
      {
         PromptControl.getInstance().debugText("请使用showByRootProp打开界面",1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_gridCur = new F_absGrid(0,m_mainView["fla_curGrid"]);
         m_txtCurName = new F_label(m_mainView["fla_txtCurName"]);
         m_txtCurDesc = new F_label(m_mainView["fla_txtDesc"]);
         m_txtCurHave = new F_label(m_mainView["fla_txtNum"]);
         m_btnPutIn = m_mainView["fla_btnPutIn"];
         m_btnPutIn.addEventListener("click",onPutInClick);
         m_gridRoot = new F_absGrid(0,m_mainView["fla_rootGrid"]);
         m_gridRoot.content.buttonMode = true;
         m_gridRoot.addEventListener("click",onRootClick);
         m_jumpView = new JumpView(m_mainView["fla_mcJumpView"],this,0);
         m_synthView = new SynthView(m_mainView["fla_mcSynthView"],this,0);
         m_stepGridVec = new Vector.<StepGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_stepGridVec.push(new StepGrid(m_mainView["fla_step" + _loc1_],this,_loc1_));
            _loc1_++;
         }
      }
      
      protected function onRootClick(param1:MouseEvent) : void
      {
         dumpOrPush(m_rootProp);
      }
      
      private function showView(param1:PropBaseData) : void
      {
         if(checkCanSynth(param1))
         {
            m_jumpView.visible = false;
            m_synthView.visible = true;
            m_synthView.update(param1);
         }
         else
         {
            m_jumpView.visible = true;
            m_synthView.visible = false;
            m_jumpView.update(param1);
         }
      }
      
      private function checkCanSynth(param1:PropBaseData) : Boolean
      {
         return WeaponSystemControl.getInstance().checkCanSynth(param1);
      }
      
      private function onPutInClick(param1:MouseEvent) : void
      {
         if(WeaponMaterialDataControl.getInstance().getItemCount(m_rootProp.itemId) > 0)
         {
            WeaponSystemControl.getInstance().requestPutIn();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("你没有该宝珠，集齐材料可以合成宝珠");
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "WeaponSynthPanel";
         mainViewClass = "WeaponSynthPanel_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         updateByRootProp();
         m_synthView.update();
         updatePutInBtn();
      }
      
      private function updatePutInBtn() : void
      {
         if(WeaponMaterialDataControl.getInstance().getItemCount(m_rootProp.itemId) > 0)
         {
            m_btnPutIn.filters = [];
         }
         else
         {
            m_btnPutIn.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         updateByRootProp();
      }
      
      private function updateByRootProp(param1:PropBaseData = null) : void
      {
         if(param1 == null)
         {
            param1 = m_rootProp;
         }
         WeaponSystemControl.getInstance().stepList = new Vector.<PropBaseData>();
         m_stepList = WeaponSystemControl.getInstance().stepList;
         updateStepGrid();
         m_gridCur.addOrUpdateIcon(param1);
         m_gridRoot.addOrUpdateIcon(param1);
         m_txtCurDesc.text = param1.remark;
         m_txtCurName.text = param1.name;
         m_txtCurHave.text = WeaponMaterialDataControl.getInstance().getItemCount(param1.itemId) + "件";
         updatePutInBtn();
      }
      
      public function backStep(param1:PropBaseData) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:int = m_stepList.indexOf(param1);
         if(_loc2_ < 0)
         {
            return;
         }
         if(_loc2_ == 0)
         {
            dumpOrPush(m_rootProp);
         }
         else
         {
            _loc3_ = m_stepList[_loc2_ - 1];
            dumpOrPush(_loc3_);
         }
      }
      
      public function dumpOrPush(param1:PropBaseData) : void
      {
         if(param1 == m_rootProp)
         {
            dumpStepProp(param1);
         }
         else if(m_stepList.indexOf(param1) == -1)
         {
            pushStepProp(param1);
         }
         else
         {
            dumpStepProp(param1);
         }
      }
      
      private function dumpStepProp(param1:PropBaseData) : void
      {
         var _loc2_:int = m_stepList.indexOf(param1) + 1;
         m_stepList.splice(_loc2_,2147483647);
         updateStepGrid();
      }
      
      private function pushStepProp(param1:PropBaseData) : void
      {
         m_stepList.push(param1);
         updateStepGrid();
      }
      
      private function updateStepGrid() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_stepList.length)
         {
            if(_loc2_ >= m_stepList.length - m_stepGridVec.length)
            {
               _loc1_ = 0;
               if(m_stepList.length > m_stepGridVec.length)
               {
                  _loc1_ = _loc2_ - (m_stepList.length - m_stepGridVec.length);
               }
               else
               {
                  _loc1_ = _loc2_;
               }
               m_stepGridVec[_loc1_].visible = true;
               m_stepGridVec[_loc1_].prop = m_stepList[_loc2_];
            }
            _loc2_++;
         }
         _loc3_ = int(m_stepList.length);
         while(_loc3_ < m_stepGridVec.length)
         {
            m_stepGridVec[_loc3_].visible = false;
            _loc3_++;
         }
         if(m_stepList.length == 0)
         {
            showView(m_rootProp);
         }
         else
         {
            showView(m_stepList[m_stepList.length - 1]);
         }
      }
   }
}

