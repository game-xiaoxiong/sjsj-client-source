package newFunc.deityWeapon
{
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.DeityWeaponXmlData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.properties.TypeSetting;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class DeityWeaponMakeGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_weaponGrid:F_absGrid;
      
      private var m_txtClick:F_label;
      
      private var m_mcBg:MovieClip;
      
      private var m_weaponXml:DeityWeaponXmlData;
      
      private var m_data:DeityWeaponData;
      
      private var m_index:int;
      
      private var m_mcWear:MovieClip;
      
      private var m_mcHolePoint:MovieClip;
      
      private var m_holePointVec:Vector.<MovieClip>;
      
      public function DeityWeaponMakeGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_weaponGrid = new F_absGrid(1,m_content["fla_mcWeaponItem"]);
         m_txtClick = new F_label(m_content["fla_txtClick"]);
         m_mcBg = m_content["fla_mcBg"];
         m_mcBg.gotoAndStop(1);
         m_mcWear = m_content["fla_mcWear"];
         this.m_mcWear.visible = false;
         this.m_txtClick.visible = false;
         m_mcHolePoint = m_content["fla_mcHolePoint"];
         m_holePointVec = new Vector.<MovieClip>();
         _loc2_ = 1;
         while(_loc2_ < 4)
         {
            _loc1_ = m_mcHolePoint["fla_mcHolePoint" + _loc2_];
            _loc1_.gotoAndStop(1);
            m_holePointVec.push(_loc1_);
            _loc2_++;
         }
         this.m_content.addEventListener("click",onMouseClick);
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
         trace("onWearClick onWearClick onWearClick");
         if(this.m_weaponXml)
         {
            DeityWeaponControl.getInstance().selectMakeWeapon(this.m_index);
         }
         else if(this.m_data)
         {
            DeityWeaponControl.getInstance().selectHoleWeapon(this.m_index);
         }
      }
      
      public function setData(param1:DeityWeaponXmlData) : void
      {
         var _loc2_:PropBaseData = null;
         m_data = null;
         m_weaponXml = param1;
         this.m_mcWear.visible = false;
         this.m_mcHolePoint.visible = false;
         this.m_content.visible = param1 != null;
         if(param1)
         {
            _loc2_ = GameData.g_propList.getProp(param1.weaponId);
            if(_loc2_)
            {
               m_txtName.text = _loc2_.name;
            }
            m_weaponGrid.addOrUpdateIcon(_loc2_);
         }
         if(this.m_index == 1)
         {
            this.updateClickStatus(true);
         }
      }
      
      public function setDeityWeapon(param1:DeityWeaponData) : void
      {
         var _loc3_:PropBaseData = null;
         var _loc2_:int = 0;
         m_data = param1;
         m_weaponXml = null;
         this.m_content.visible = param1 != null;
         if(param1)
         {
            this.m_mcWear.visible = param1.isWear == 1;
            this.m_mcHolePoint.visible = true;
            _loc3_ = GameData.g_propList.getProp(param1.itemId);
            if(_loc3_)
            {
               _loc3_.quality = param1.quality;
               this.m_txtName.htmlText = TypeSetting.nameQuality(_loc3_.name,param1.quality);
            }
            m_weaponGrid.addOrUpdateIcon(_loc3_);
            _loc2_ = 0;
            while(_loc2_ < this.m_holePointVec.length)
            {
               if(param1.holeOpenCount > _loc2_)
               {
                  (this.m_holePointVec[_loc2_] as MovieClip).gotoAndStop(2);
               }
               else
               {
                  (this.m_holePointVec[_loc2_] as MovieClip).gotoAndStop(1);
               }
               _loc2_++;
            }
         }
      }
      
      public function updateClickStatus(param1:Boolean) : void
      {
         this.m_txtClick.visible = !param1;
         if(this.m_data)
         {
            m_txtClick.visible = false;
         }
         if(param1)
         {
            m_mcBg.gotoAndStop(2);
         }
         else
         {
            m_mcBg.gotoAndStop(1);
         }
      }
   }
}

