package func.nation
{
   import flash.display.DisplayObjectContainer;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class UnitedNationsGodCamp extends CommonSubUI
   {
      
      private var m_inCamp:UnitedNationInCamp;
      
      private var m_noCamp:UnitedNationNoCamp;
      
      public function UnitedNationsGodCamp(param1:DisplayObjectContainer, param2:UIComponent = null, param3:int = 0)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_inCamp = new UnitedNationInCamp(m_content["fla_mcInCamp"],m_parentPanel,0);
         m_noCamp = new UnitedNationNoCamp(m_content["fla_mcNoCamp"],m_parentPanel,0);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc1_:GodCampBuildingData = KingdomDataControl.getInstance().getBuildingData(8) as GodCampBuildingData;
         switch(_loc1_.myMemberData.godCampId)
         {
            case 0:
               m_inCamp.visible = false;
               m_noCamp.visible = true;
               m_noCamp.abs_update();
               break;
            default:
               m_inCamp.visible = true;
               m_noCamp.visible = false;
               m_inCamp.abs_update();
         }
      }
   }
}

