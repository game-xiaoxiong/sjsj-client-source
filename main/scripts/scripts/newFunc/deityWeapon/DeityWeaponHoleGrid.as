package newFunc.deityWeapon
{
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.newOrbment.NewOrbmentControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class DeityWeaponHoleGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_orbmentGrid:F_absGrid;
      
      private var m_index:int;
      
      private var m_btnOpen:SimpleButton;
      
      private var m_btnInlay:SimpleButton;
      
      private var m_weaponData:DeityWeaponData;
      
      private var m_mcMask:MovieClip;
      
      private var m_mcOptions:MovieClip;
      
      private var m_btnGetOut:F_button;
      
      private var m_status:int = 0;
      
      private var m_object:Object;
      
      public function DeityWeaponHoleGrid(param1:int, param2:MovieClip)
      {
         super();
         m_content = param2;
         m_index = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_btnOpen = m_content["fla_btnLocked"] as SimpleButton;
         m_btnInlay = m_content["fla_btnInlay"] as SimpleButton;
         m_btnInlay.visible = false;
         m_orbmentGrid = new F_absGrid(m_index,m_content["fla_mcOrbment"]);
         m_mcMask = m_content["fla_mcGridMask"];
         m_mcMask.visible = false;
         m_mcMask.mouseChildren = false;
         m_mcMask.mouseEnabled = false;
         m_mcOptions = m_content["fla_mcOptions"] as MovieClip;
         m_btnGetOut = new F_button(m_content["fla_mcOptions"]["fla_btnGetOut"] as SimpleButton);
         this.m_mcOptions.visible = false;
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         this.m_btnOpen.addEventListener("click",onOpenClick);
         this.m_btnInlay.addEventListener("click",onInlayClick);
         this.m_btnGetOut.addEventListener("click",onGetOut);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(this.m_status == 3)
         {
            this.m_mcOptions.visible = true;
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_mcOptions.visible = false;
      }
      
      private function onOpenClick(param1:MouseEvent) : void
      {
         DeityWeaponControl.getInstance().openMakePanel(SoulModel.getInstance().curShowSoul.itemId,1);
      }
      
      private function onGetOut(param1:MouseEvent) : void
      {
         DeityWeaponControl.getInstance().openOutPanel(m_object);
      }
      
      private function onInlayClick(param1:MouseEvent) : void
      {
         trace("onInlayClick onInlayClick onInlayClick");
         DeityWeaponControl.getInstance().inlayHole = this.m_index;
         DeityWeaponControl.getInstance().inlaySpecId = this.m_weaponData.specId;
         NewOrbmentControl.getInstance().openStonePanel(true);
      }
      
      public function setData(param1:DeityWeaponData) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:PropBaseData = null;
         this.m_status = 0;
         this.m_weaponData = param1;
         this.m_object = {};
         if(param1)
         {
            _loc4_ = DeityWeaponControl.getInstance().getHoleStatus(param1,this.m_index);
            this.m_object.soulSlot = SoulModel.getInstance().getCurSoulId();
            this.m_object.hole = m_index;
            this.m_object.specId = param1.specId;
            this.m_status = _loc4_;
            this.m_btnOpen.visible = _loc4_ == 1;
            this.m_btnInlay.visible = _loc4_ == 2;
            this.m_orbmentGrid.visible = _loc4_ == 3;
            m_mcMask.visible = false;
            if(_loc4_ == 3)
            {
               _loc3_ = int(param1.orbmentList[this.m_index - 1]);
               _loc2_ = GameData.g_propList.getProp(_loc3_);
               this.m_orbmentGrid.addOrUpdateIcon(_loc2_);
               if(_loc3_ > 8000)
               {
                  m_mcMask.visible = true;
                  m_orbmentGrid.getGridIcon().width = 34;
                  m_orbmentGrid.getGridIcon().height = 34;
                  m_orbmentGrid.getGridIcon().x = 2;
                  m_orbmentGrid.getGridIcon().y = 2.5;
               }
               else
               {
                  m_mcMask.visible = false;
                  m_orbmentGrid.getGridIcon().width = 36;
                  m_orbmentGrid.getGridIcon().height = 36;
                  m_orbmentGrid.getGridIcon().x = 2;
                  m_orbmentGrid.getGridIcon().y = 2;
               }
               this.m_object.orbment = _loc2_.name;
               this.m_orbmentGrid.getGridIcon().showQualityEff = false;
            }
         }
      }
      
      public function setShow(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
   }
}

