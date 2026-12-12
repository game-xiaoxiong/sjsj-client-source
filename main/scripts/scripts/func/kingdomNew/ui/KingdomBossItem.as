package func.kingdomNew.ui
{
   import func.kingdom.data.KingdomDataControl;
   import wx.core.UIComponent;
   
   public class KingdomBossItem extends KingdomItem
   {
      
      public function KingdomBossItem(param1:UIComponent, param2:int, param3:String)
      {
         m_className = param3;
         super(null,param1,param2);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         this.x = KingdomDataControl.BOSS_POS_ARR[m_uiIndex].x;
         this.y = KingdomDataControl.BOSS_POS_ARR[m_uiIndex].y;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "KingdomBoss";
      }
   }
}

