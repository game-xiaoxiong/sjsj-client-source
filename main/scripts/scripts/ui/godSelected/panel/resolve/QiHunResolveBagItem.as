package ui.godSelected.panel.resolve
{
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import uiComponent.grid.F_absGrid;
   
   public class QiHunResolveBagItem
   {
      
      private var m_content:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_data:WeaponGhostData;
      
      private var m_mcSelected:MovieClip;
      
      private var m_selectEffect:MovieClip;
      
      public function QiHunResolveBagItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         m_grid = new F_absGrid(0,m_content["fla_mcIcon"] as MovieClip);
         m_mcSelected = m_content["fla_mcGridLock"];
         m_mcSelected.mouseChildren = false;
         m_mcSelected.mouseEnabled = false;
         m_mcSelected.visible = false;
         m_grid.setUnSelectEffect();
         m_selectEffect = m_content["fla_mcGridSelectEff"];
         m_selectEffect.visible = false;
      }
      
      public function get grid() : F_absGrid
      {
         return m_grid;
      }
      
      public function get data() : WeaponGhostData
      {
         return m_data;
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
      
      public function updateItemData(param1:WeaponGhostData, param2:Boolean = false) : void
      {
         m_data = param1;
         if(m_mcSelected)
         {
            m_mcSelected.visible = false;
            m_selectEffect.visible = false;
         }
         if(param1)
         {
            this.visible = true;
            m_grid.enabled = true;
            m_grid.moveable = false;
            m_grid.gridID = param1.index;
            m_grid.addOrUpdateIcon(param1,6,true);
            if(m_mcSelected)
            {
               m_mcSelected.visible = param2;
               m_selectEffect.visible = param2;
            }
         }
         else
         {
            this.visible = false;
         }
      }
   }
}

