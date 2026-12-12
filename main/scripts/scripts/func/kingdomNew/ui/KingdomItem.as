package func.kingdomNew.ui
{
   import flash.display.DisplayObjectContainer;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.ui.KingdomBuildingItem;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class KingdomItem extends CommonSubUI
   {
      
      protected var m_near:int;
      
      public function KingdomItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         resetNear();
      }
      
      protected function resetNear() : void
      {
         if(this is KingdomBossItem)
         {
            m_near = KingdomDataControl.NEAR_ARR[1][m_uiIndex];
         }
         else if(this is KingdomBuildingItem)
         {
            m_near = KingdomDataControl.NEAR_ARR[2][m_uiIndex];
         }
      }
      
      public function get near() : int
      {
         return m_near;
      }
      
      public function set near(param1:int) : void
      {
         m_near = param1;
      }
   }
}

