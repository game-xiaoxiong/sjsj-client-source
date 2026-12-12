package control.mouse.grid
{
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveAcceptGrid;
   import control.mouse.IMIMoveable;
   import control.mouse.icon.AbsIconMove;
   import control.mouse.icon.FactoryIcon;
   import control.tip.TipControl;
   import data.AbsIconData;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import ui.base.UIFactory;
   
   public class AbsGrid extends Sprite implements IMIMoveAcceptGrid
   {
      
      protected const WIDTH:int = 32;
      
      protected const HEIGHT:int = 32;
      
      protected var m_quality:int;
      
      protected var m_frontImg:Bitmap;
      
      protected var m_background:Bitmap;
      
      protected var m_selectEffect:Bitmap;
      
      protected var m_icon:AbsIconMove;
      
      protected var m_parentMoveAccept:IMIMoveAccept;
      
      protected var m_gridID:int;
      
      protected var m_isSelect:Boolean;
      
      protected var m_enabled:Boolean = true;
      
      protected var m_backGroundId:int;
      
      public function AbsGrid(param1:int = 0, param2:int = 0)
      {
         super();
         this.m_gridID = param1;
         this.m_backGroundId = param2;
         this.initBackground();
         this.initSelectEffect();
         addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOverHandler);
         addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOutHandler);
      }
      
      protected function initBackground() : void
      {
         switch(this.m_backGroundId)
         {
            case 1:
               this.m_background = UIFactory.getBitmap("SJ_Common_Item_01");
               break;
            case 0:
               this.m_background = UIFactory.getBitmap("NSJ_Common_ItemGrid_Png");
               break;
            case 2:
               this.m_background = UIFactory.getBitmap("NSJ_UI_QuickKeyItemBackGround_Png");
               break;
            default:
               this.m_background = UIFactory.getBitmap("SJ_Common_Item_01");
         }
         addChild(this.m_background);
      }
      
      public function setQuality(param1:int) : void
      {
         this.m_quality = param1;
      }
      
      public function setBackGround(param1:BitmapData) : void
      {
         this.m_background.bitmapData = param1;
      }
      
      public function hideBackGround() : void
      {
         if(Boolean(this.m_background) && Boolean(this.m_background.parent))
         {
            removeChild(this.m_background);
         }
      }
      
      protected function initSelectEffect() : void
      {
         this.m_selectEffect = UIFactory.getBitmap("SJ_Common_Item_Select");
         this.m_selectEffect.visible = false;
         addChild(this.m_selectEffect);
      }
      
      protected function onMouseOverHandler(param1:MouseEvent) : void
      {
         this.m_selectEffect.visible = true;
      }
      
      protected function onMouseOutHandler(param1:MouseEvent) : void
      {
         if(!this.m_isSelect)
         {
            this.m_selectEffect.visible = false;
         }
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         param1.toIndex = this.gridID;
         this.m_parentMoveAccept.accept(param1);
      }
      
      public function addOrUpdateIcon(param1:AbsIconData, param2:int = 1, param3:Boolean = true) : void
      {
         if(!param1)
         {
            this.removeIcon();
            return;
         }
         if(Boolean(this.m_icon))
         {
            this.m_icon.update(param1);
         }
         else
         {
            this.m_icon = FactoryIcon.getIconClassByType(param1,TipControl.getInstance(),param2);
            this.m_icon.x = 2;
            this.m_icon.y = 2;
            this.m_icon.orgParent = this;
            this.m_icon.parentMoveAccept = this.parentMoveAccept;
         }
         this.m_icon.toIndex = this.gridID;
         this.m_icon.orgIndex = this.gridID;
         if(!this.m_icon.parent)
         {
            addChild(this.m_icon);
            setChildIndex(this.m_selectEffect,numChildren - 1);
         }
      }
      
      public function removeIcon() : void
      {
         if(Boolean(this.m_icon) && Boolean(this.m_icon.parent))
         {
            removeChild(this.m_icon);
         }
         this.showBackground();
      }
      
      public function isOccupied() : Boolean
      {
         if(Boolean(this.m_icon) && Boolean(this.m_icon.parent))
         {
            return true;
         }
         return false;
      }
      
      public function getGridIcon() : AbsIconMove
      {
         if(Boolean(this.m_icon) && Boolean(this.m_icon.parent))
         {
            return this.m_icon;
         }
         return null;
      }
      
      private function showBackground() : void
      {
      }
      
      private function hideBackground() : void
      {
      }
      
      public function setSelectEffect() : void
      {
         this.m_isSelect = true;
         this.m_selectEffect.visible = true;
      }
      
      public function setUnSelectEffect() : void
      {
         this.m_isSelect = false;
         this.m_selectEffect.visible = false;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this.m_enabled = param1;
      }
      
      public function get enabled() : Boolean
      {
         return this.m_enabled;
      }
      
      public function set parentMoveAccept(param1:IMIMoveAccept) : void
      {
         this.m_parentMoveAccept = param1;
      }
      
      public function get parentMoveAccept() : IMIMoveAccept
      {
         return this.m_parentMoveAccept;
      }
      
      public function set gridID(param1:int) : void
      {
         this.m_gridID = param1;
      }
      
      public function get gridID() : int
      {
         return this.m_gridID;
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
      }
      
      public function destroy() : void
      {
      }
   }
}

