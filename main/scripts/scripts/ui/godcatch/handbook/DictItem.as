package ui.godcatch.handbook
{
   import data.propData.PropBaseData;
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.properties.TypeSetting;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class DictItem
   {
      
      private var m_content:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_txtName:F_label;
      
      private var m_txtLevel:F_label;
      
      private var m_txtWeapon:F_label;
      
      private var m_scale:Number = 0.7;
      
      private var m_data:WeaponGhostData;
      
      public function DictItem(param1:MovieClip, param2:Number = 0.7)
      {
         super();
         m_content = param1;
         m_scale = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_grid = new F_absGrid(0,m_content["fla_mcIcon"] as MovieClip);
         m_txtName = new F_label(m_content["fla_txtName"] as TextField);
         m_txtLevel = new F_label(m_content["fla_txtLevel"] as TextField);
         m_txtWeapon = new F_label(m_content["fla_txtWeapon"] as TextField);
         m_txtWeapon.visible = false;
         if(m_scale == 0.7)
         {
            m_grid.x += 5;
            m_grid.y = -35;
         }
         else
         {
            m_grid.x += 1;
            m_grid.y = -42;
         }
      }
      
      public function set ghostName(param1:String) : void
      {
         m_txtName.htmlText = param1;
      }
      
      public function set ghostLevel(param1:String) : void
      {
         m_txtLevel.htmlText = param1;
      }
      
      public function set weaponName(param1:String) : void
      {
         m_txtWeapon.text = param1;
      }
      
      public function get grid() : F_absGrid
      {
         return m_grid;
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
      
      public function updateItemData(param1:WeaponGhostData) : void
      {
         m_data = param1;
         if(param1)
         {
            this.ghostName = TypeSetting.nameQuality(param1.name,param1.quality);
            this.ghostLevel = TypeSetting.nameQuality("Lv." + param1.level,param1.quality);
            this.weaponName = param1.weaponOwerName;
            this.visible = true;
            this.grid.content.scaleX = m_scale;
            this.grid.content.scaleY = m_scale;
            this.grid.moveable = false;
            this.grid.gridID = param1.index;
            this.grid.addOrUpdateIcon(param1,6,true);
         }
         else
         {
            this.visible = false;
         }
      }
      
      public function updatePropData(param1:PropBaseData, param2:int = 0, param3:int = 0) : void
      {
         if(param1)
         {
            this.ghostName = TypeSetting.nameQuality(param1.name,param2 > 0 ? param2 : param1.quality);
            this.ghostLevel = param3 > 0 ? TypeSetting.nameQuality("x" + param3,param2 > 0 ? param2 : param1.quality) : "";
            this.weaponName = "";
            this.visible = true;
            this.grid.content.scaleX = m_scale;
            this.grid.content.scaleY = m_scale;
            this.grid.moveable = false;
            this.grid.gridID = param1.itemId;
            this.grid.addOrUpdateIcon(param1);
         }
         else
         {
            this.visible = false;
         }
      }
   }
}

