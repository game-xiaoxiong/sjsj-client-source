package newFunc.animalCamp
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.AbsBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class AnimalCampEggUpgradePanel extends CommonWindow
   {
      
      private var m_txtLevel:F_label;
      
      private var m_mcTitle:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_txtCost1:F_label;
      
      private var m_txtCost2:F_label;
      
      private var m_btnAbandonShow:SimpleButton;
      
      private var m_grid:F_absGrid;
      
      private var m_buildingId:int;
      
      private var m_prop:PropBaseData;
      
      public function AnimalCampEggUpgradePanel()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "AnimalCamp";
         mainViewClass = "AnimalCamp_UpGrade_Egg";
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcTitle = m_mainView["fla_mcTitle"] as MovieClip;
         m_mcTitle.gotoAndStop(1);
         m_txtLevel = new F_label(m_mainView["fla_txtLevel"]);
         m_txtLevel.bold = true;
         m_grid = new F_absGrid(0,m_mainView["fla_grid"]);
         m_txtName = new F_label(m_mainView["fla_txtName"]);
         m_txtCost1 = new F_label(m_mainView["fla_txtCost1"]);
         m_txtCost2 = new F_label(m_mainView["fla_txtCost2"]);
         m_btnAbandonShow = m_mainView["fla_btnIncubate"];
         m_btnAbandonShow.addEventListener("click",onIncubate);
         update();
      }
      
      private function onIncubate(param1:MouseEvent) : void
      {
         AnimalCampSend.requestUnifyBeastSetProd(m_buildingId,int(m_prop.specId));
         hide();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_buildingId = KingdomModule.getInstance().m_buildingId;
         m_prop = KingdomModule.getInstance().m_prop;
         var _loc1_:Object = AnimalCampDataControl.getInstance().getBeastEggById(m_prop.id);
         var _loc3_:Array = StringUtil.extractStringToArrayInArray(_loc1_[0]["Cost"]);
         if(m_buildingId == 103)
         {
            m_mcTitle.gotoAndStop(1);
         }
         else
         {
            m_mcTitle.gotoAndStop(2);
         }
         var _loc2_:AbsBuildingData = KingdomDataControl.getInstance().getBuildingData(m_buildingId);
         if(_loc2_)
         {
            m_txtLevel.text = "lv." + _loc2_.level.toString();
         }
         m_grid.addOrUpdateIconByPropId(m_prop.id);
         m_txtName.text = m_prop.name;
         m_txtCost1.text = _loc3_[0][1];
         m_txtCost2.text = _loc3_[1][1];
      }
   }
}

