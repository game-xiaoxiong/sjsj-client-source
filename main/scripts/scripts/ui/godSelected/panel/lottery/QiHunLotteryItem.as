package ui.godSelected.panel.lottery
{
   import data.GameData;
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.godSelected.GodSelectedControl;
   import ui.properties.TypeSetting;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class QiHunLotteryItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private var m_grid:F_absGrid;
      
      private var m_txtName:F_label;
      
      private var m_txtLevel:F_label;
      
      private var m_txtWeapon:F_label;
      
      private var m_selectEffect:MovieClip;
      
      private var m_data:WeaponGhostData;
      
      public function QiHunLotteryItem(param1:MovieClip, param2:int)
      {
         super();
         this.m_content = param1;
         this.m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_grid = new F_absGrid(0,m_content["fla_mcIcon"] as MovieClip);
         m_txtName = new F_label(m_content["fla_txtName"] as TextField);
         m_txtLevel = new F_label(m_content["fla_txtLevel"] as TextField);
         m_txtWeapon = new F_label(m_content["fla_txtWeapon"] as TextField);
         m_selectEffect = m_content["fla_mcSeleted"];
         m_selectEffect.visible = false;
         m_txtName.y -= 3;
      }
      
      public function get grid() : F_absGrid
      {
         return m_grid;
      }
      
      public function resetData() : void
      {
      }
      
      public function resetType(param1:int) : void
      {
         m_type = param1;
      }
      
      public function update(param1:WeaponGhostData) : void
      {
         var _loc2_:WeaponGhostData = null;
         m_data = param1;
         if(param1 != null)
         {
            _loc2_ = GameData.g_weaponGhostList.getProp(param1.id);
            m_grid.enabled = true;
            m_grid.moveable = false;
            m_grid.gridID = param1.index;
            if(_loc2_)
            {
               if(m_type == 2)
               {
                  _loc2_.soulId = GodSelectedControl.getInstance()._currentAppraisalLotterySoul;
               }
               else
               {
                  _loc2_.soulId = 0;
               }
               _loc2_.level = 1;
               _loc2_.index = param1.index;
               m_grid.addOrUpdateIcon(_loc2_,6,true);
            }
            m_txtName.htmlText = TypeSetting.nameQuality(param1.name,param1.quality);
            m_txtLevel.htmlText = TypeSetting.nameQuality("Lv.1",param1.quality);
            m_txtWeapon.htmlText = param1.weaponOwerName;
            this.visible = true;
         }
         else
         {
            m_grid.addOrUpdateIcon(null);
            this.visible = false;
         }
      }
      
      public function setCardPosition(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               m_content.x = 449.3;
               break;
            case 1:
               m_content.x = 407.3 + 80 * (m_index - 1);
               break;
            case 2:
               m_content.x = 370.3 + 80 * (m_index - 1);
               break;
            case 3:
               m_content.x = 334.3 + 80 * (m_index - 1);
               break;
            case 4:
               m_content.x = 291.3 + 80 * (m_index - 1);
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(m_content)
         {
            m_content.visible = param1;
         }
      }
      
      public function get visible() : Boolean
      {
         return m_content ? m_content.visible : false;
      }
   }
}

