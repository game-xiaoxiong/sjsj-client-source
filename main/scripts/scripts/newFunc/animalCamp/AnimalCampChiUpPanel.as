package newFunc.animalCamp
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class AnimalCampChiUpPanel extends CommonWindow
   {
      
      private var m_txtLevel:F_label;
      
      private var m_mcTitle:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtCost1:F_label;
      
      private var m_txtCost2:F_label;
      
      private var m_btnIncubate:F_button;
      
      private var m_grid:F_absGrid;
      
      private var m_progress1:MovieClip;
      
      private var m_progress2:MovieClip;
      
      protected var m_buildingId:int;
      
      public function AnimalCampChiUpPanel()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "AnimalCamp";
         mainViewClass = "AnimalCamp_UpGrade_Chi";
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcTitle = m_mainView["fla_mcTitle"] as MovieClip;
         m_mcTitle.gotoAndStop(1);
         m_txtLevel = new F_label(m_mainView["fla_txtLevel"]);
         m_txtLevel.bold = true;
         m_txtName = new F_label(m_mainView["fla_txtReduceTime"]);
         m_progress1 = m_mainView["fla_progress1"];
         m_progress2 = m_mainView["fla_progress2"];
         m_txtCost1 = new F_label(m_mainView["fla_progress1"]["fla_txtProgress"]);
         m_txtCost2 = new F_label(m_mainView["fla_progress2"]["fla_txtProgress"]);
         m_btnIncubate = new F_button(m_mainView["fla_btnUp"]);
         m_btnIncubate.addEventListener("click",onUp);
         update();
      }
      
      private function onUp(param1:MouseEvent) : void
      {
         KingdomModule.getInstance().requestLevelUp(this.m_buildingId);
         this.hide();
      }
      
      public function update() : void
      {
         var _loc7_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:int = KingdomModule.getInstance().m_buildingId;
         m_buildingId = _loc1_;
         if(m_buildingId == 103)
         {
            m_mcTitle.gotoAndStop(1);
         }
         else
         {
            m_mcTitle.gotoAndStop(2);
         }
         var _loc6_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(m_buildingId);
         if(_loc6_)
         {
            _loc7_ = KingdomDataControl.getInstance().getLevelUpCostEggtime(m_buildingId,_loc6_.level);
            m_txtLevel.text = "lv." + _loc6_.level.toString() + "孵化所需时间：" + DateManage.getInstance().getChangeTimeFormat(_loc7_);
         }
         var _loc2_:int = KingdomDataControl.getInstance().getLevelUpCostEggtime(m_buildingId,_loc6_.level + 1);
         if(_loc2_)
         {
            m_txtName.text = "下一级：" + DateManage.getInstance().getChangeTimeFormat(_loc2_);
         }
         else
         {
            m_txtName.visible = false;
         }
         var _loc5_:Array = KingdomDataControl.getInstance().getLevelUpCostByBuildingAndLevel(m_buildingId,_loc6_.level);
         var _loc4_:int = KingdomDataControl.getInstance().getResNumByType(34);
         m_progress1.gotoAndStop(int(_loc4_ * 100 / _loc5_[34]));
         m_txtCost1.text = _loc4_ + "/" + _loc5_[34];
         var _loc3_:int = KingdomDataControl.getInstance().getResNumByType(33);
         m_txtCost2.text = _loc3_ + "/" + _loc5_[33];
         m_progress2.gotoAndStop(int(_loc3_ * 100 / _loc5_[33]));
         if(KingdomDataControl.getInstance().checkCanLevelUp(m_buildingId) == 0)
         {
            m_btnIncubate.m_isGrey = false;
         }
         else
         {
            m_btnIncubate.m_isGrey = true;
         }
      }
   }
}

