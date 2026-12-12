package ui.godSelected.panel.synth
{
   import control.data.DataWeaponGhostControl;
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.godSelected.GodSelectedControl;
   import ui.godcatch.CatchGodData;
   import ui.godcatch.GodCatchControl;
   import ui.prompt.PromptControl;
   import ui.properties.TypeSetting;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class WeaponGhostSynthBagItem
   {
      
      private var m_content:MovieClip;
      
      private var m_grid:F_absGrid;
      
      private var m_txtName:F_label;
      
      private var m_txtLevel:F_label;
      
      private var m_txtWeapon:F_label;
      
      private var m_btnExchange:F_button;
      
      private var m_data:WeaponGhostData;
      
      private var m_canOpenExchange:Boolean = false;
      
      private var m_canDoubleClickExchange:Boolean = false;
      
      private var m_mcSelected:MovieClip;
      
      public function WeaponGhostSynthBagItem(param1:MovieClip, param2:Boolean = false)
      {
         super();
         m_content = param1;
         m_canDoubleClickExchange = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_grid = new F_absGrid(0,m_content["fla_mcIcon"] as MovieClip);
         if(m_canDoubleClickExchange)
         {
            m_grid.content.doubleClickEnabled = true;
            m_grid.content.addEventListener("doubleClick",onDoubleClickGrid);
         }
         m_txtName = new F_label(m_content["fla_txtName"] as TextField);
         m_txtLevel = new F_label(m_content["fla_txtLevel"] as TextField);
         m_txtWeapon = new F_label(m_content["fla_txtWeapon"] as TextField);
         m_txtWeapon.visible = false;
         if(m_content.hasOwnProperty("fla_btnExchange"))
         {
            m_btnExchange = new F_button(m_content["fla_btnExchange"]);
            m_btnExchange.addEventListener("click",onClick);
         }
         m_mcSelected = m_content["fla_mcSeleted"];
         if(m_mcSelected)
         {
            m_mcSelected.mouseChildren = false;
            m_mcSelected.mouseEnabled = false;
            m_mcSelected.visible = false;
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
      
      private function onClick(param1:MouseEvent) : void
      {
         if(m_data == null)
         {
            return;
         }
         GodSelectedControl.getInstance().exchangeArrayItem([this.grid.Icon.orgIndex]);
      }
      
      private function onDoubleClickGrid(param1:MouseEvent) : void
      {
         var _loc2_:CatchGodData = null;
         if(!m_canDoubleClickExchange)
         {
            return;
         }
         if(m_data.soulId != 0)
         {
            _loc2_ = GodCatchControl.instance.getCatchGodDataBySoulId(m_data.soulId);
            if(_loc2_ && _loc2_.IsOpen != 1)
            {
               PromptControl.getInstance().autoDestroyText("当前武魂器魂未回归，不可操作");
               return;
            }
         }
         if(!m_canOpenExchange || m_data == null)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("只有金色品质的专属器魂才可进行兑换");
            return;
         }
         GodSelectedControl.getInstance().openQiHunExchangePanel(m_data.index,m_data);
      }
      
      public function updateItemData(param1:WeaponGhostData, param2:Boolean = false, param3:Boolean = false) : void
      {
         var _loc6_:int = 0;
         var _loc7_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc4_:int = 0;
         m_data = param1;
         m_canOpenExchange = false;
         if(m_mcSelected)
         {
            m_mcSelected.visible = false;
         }
         if(param1)
         {
            if(param2)
            {
               _loc7_ = true;
               _loc5_ = param3;
               _loc4_ = param3 ? 1 : 0;
            }
            else if(GodSelectedControl.getInstance().checkItemIsInSynth(param1))
            {
               if(m_mcSelected)
               {
                  m_mcSelected.visible = true;
               }
               _loc7_ = true;
               _loc5_ = false;
               _loc4_ = 0;
            }
            else
            {
               _loc6_ = DataWeaponGhostControl.getInstance().getGhostNumById(param1.id,param1.soulId);
               if(_loc6_ > 1 && param1.level < 10)
               {
                  _loc7_ = true;
                  _loc5_ = true;
                  _loc4_ = 1;
               }
               else
               {
                  _loc7_ = false;
                  _loc5_ = false;
                  _loc4_ = 0;
               }
            }
            param1.father = _loc4_;
            this.ghostName = TypeSetting.nameQuality(param1.name,param1.quality);
            this.ghostLevel = TypeSetting.nameQuality("Lv." + param1.level,param1.quality);
            this.weaponName = param1.weaponOwerName;
            this.visible = true;
            this.grid.gridID = param1.index;
            this.grid.addOrUpdateIcon(param1,6,true);
            this.grid.moveable = _loc5_;
            m_canOpenExchange = m_canDoubleClickExchange && param2 && !param3 && param1.quality == 5 && param1.soulId != 0;
            applyGridState(_loc7_);
         }
         else
         {
            this.grid.addOrUpdateIcon(null);
            this.grid.moveable = false;
            m_canOpenExchange = false;
            applyGridState(true);
            this.visible = false;
         }
      }
      
      private function applyGridState(param1:Boolean) : void
      {
         this.grid.enabled = param1;
         if(param1)
         {
            this.grid.content.filters = [];
            this.grid.content.mouseEnabled = true;
            this.grid.content.mouseChildren = true;
         }
         else
         {
            this.grid.content.filters = ColorTool.FILTER_GREY_COLOR;
            this.grid.content.mouseEnabled = false;
            this.grid.content.mouseChildren = true;
         }
      }
   }
}

