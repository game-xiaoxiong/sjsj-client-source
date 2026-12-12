package uiComponent.grid
{
   import cfg.constCFG;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveable;
   import data.AbsIconData;
   import data.GameData;
   import data.SoulAvatarData;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class F_absGridGod extends F_displayPlugin implements IMIMoveable
   {
      
      public var m_slotId:int;
      
      public var m_isEmpty:Boolean;
      
      protected var m_grid:MovieClip;
      
      protected var m_selectEffect:MovieClip;
      
      protected var m_avatarHolder:MovieClip;
      
      protected var m_backGround:MovieClip;
      
      protected var m_soulAvatar:ResetBitmap;
      
      protected var m_data:SoulSlotData;
      
      protected var m_acceptParent:IMIMoveAccept;
      
      protected var m_overEffect:MovieClip;
      
      protected var m_enabled:Boolean;
      
      protected var m_selected:Boolean;
      
      private var m_mcFree:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_mcName:MovieClip;
      
      public function F_absGridGod(param1:MovieClip)
      {
         super(param1);
         this.m_grid = param1;
         this.buttonMode = true;
         this.initUI();
      }
      
      public function setSlotId(param1:int) : void
      {
         this.m_slotId = param1;
      }
      
      protected function initUI() : void
      {
         this.m_selectEffect = this.m_grid["fla_mcGridSelectEff"];
         if(Boolean(this.m_selectEffect))
         {
            this.m_selectEffect.mouseEnabled = false;
            this.m_selectEffect.mouseChildren = false;
         }
         this.m_avatarHolder = this.m_grid["fla_mcAvatarHolder"];
         this.m_backGround = this.m_grid["fla_mcGridBackGround"];
         this.m_overEffect = this.m_grid["fla_mcOverEff"];
         if(Boolean(this.m_overEffect))
         {
            this.m_overEffect.visible = false;
            this.m_overEffect.mouseEnabled = false;
            this.m_overEffect.mouseChildren = false;
            this.m_grid.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOverHander);
            this.m_grid.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOutHander);
         }
         this.m_enabled = true;
         this.selected = false;
         this.m_isEmpty = true;
         this.m_soulAvatar = new ResetBitmap();
         this.m_mcFree = this.m_grid["fla_mcFree"];
         this.m_mcFree.visible = false;
         this.m_mcName = this.m_grid["fla_mcName"];
         this.m_txtName = new F_label(this.m_mcName["fla_txtName"]);
         this.m_txtName.text = "";
         this.m_mcName.visible = false;
      }
      
      private function onMouseOverHander(param1:MouseEvent) : void
      {
         this.m_mcName.visible = true;
         this.m_overEffect.visible = true;
      }
      
      private function onMouseOutHander(param1:MouseEvent) : void
      {
         this.m_overEffect.visible = false;
         this.m_mcName.visible = false;
      }
      
      override public function get width() : Number
      {
         return this.m_backGround.width;
      }
      
      override public function get height() : Number
      {
         return this.m_backGround.height;
      }
      
      public function set data(param1:Object) : void
      {
         this.update(param1 as SoulSlotData);
      }
      
      public function get data() : Object
      {
         return this.m_data;
      }
      
      public function update(param1:SoulSlotData, param2:String = "", param3:Boolean = false) : void
      {
         var _loc5_:int = 0;
         if(!param1)
         {
            this.clear();
            return;
         }
         this.m_data = param1;
         var _loc4_:int = int(this.m_data.itemId);
         if(Boolean(this.m_data.ball))
         {
            _loc5_ = int(this.m_data.ball.avatarResId);
         }
         else
         {
            _loc5_ = int(this.m_data.itemId);
         }
         this.m_txtName.text = param2;
         var _loc6_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc4_);
         var _loc7_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc5_);
         var _loc8_:String = _loc7_.avatarName;
         _loc8_ += "_qiling";
         this.setAvatar(_loc8_);
         this.m_mcFree.visible = param3;
         this.m_isEmpty = false;
      }
      
      protected function setAvatar(param1:String) : void
      {
         this.m_soulAvatar.getBitmapDataByStr(param1,constCFG.PROXY_RESOURCE_SOUL_SMALL_AVATAR);
         this.m_soulAvatar.x = 0;
         this.m_soulAvatar.y = 0;
         if(!this.m_soulAvatar.parent)
         {
            this.m_avatarHolder.addChildAt(this.m_soulAvatar,0);
         }
      }
      
      public function set selected(param1:Boolean) : void
      {
         if(!this.m_selectEffect)
         {
            return;
         }
         this.m_selected = param1;
         this.m_selectEffect.visible = this.m_selected;
      }
      
      public function get selected() : Boolean
      {
         return this.m_selected;
      }
      
      public function getData() : SoulSlotData
      {
         return this.m_data;
      }
      
      public function getAvatar() : Bitmap
      {
         return this.m_soulAvatar;
      }
      
      public function clear() : void
      {
         if(Boolean(this.m_soulAvatar.parent))
         {
            this.m_soulAvatar.parent.removeChild(this.m_soulAvatar);
         }
         this.m_data = null;
         this.selected = false;
         this.m_isEmpty = true;
         this.m_enabled = true;
         this.m_grid.filters = [];
         this.m_grid.mouseEnabled = true;
         this.m_mcFree.visible = false;
         this.m_txtName.text = "";
         this.m_mcName.visible = false;
      }
      
      public function set moveable(param1:Boolean) : void
      {
      }
      
      public function get moveable() : Boolean
      {
         return true;
      }
      
      public function set offsetX(param1:int) : void
      {
      }
      
      public function get offsetX() : int
      {
         return 0;
      }
      
      public function set offsetY(param1:int) : void
      {
      }
      
      public function get offsetY() : int
      {
         return 0;
      }
      
      public function set orgParent(param1:DisplayObjectContainer) : void
      {
      }
      
      public function get orgParent() : DisplayObjectContainer
      {
         return this.m_grid;
      }
      
      public function get moveProxy() : DisplayObject
      {
         return this.m_soulAvatar;
      }
      
      public function get self() : DisplayObject
      {
         return this.m_grid;
      }
      
      public function get absIconData() : AbsIconData
      {
         return this.m_data.ball;
      }
      
      public function set parentMoveAccept(param1:IMIMoveAccept) : void
      {
         this.m_acceptParent = param1;
      }
      
      public function get parentMoveAccept() : IMIMoveAccept
      {
         return this.m_acceptParent;
      }
      
      public function set toIndex(param1:int) : void
      {
      }
      
      public function get toIndex() : int
      {
         return 0;
      }
      
      public function set orgIndex(param1:int) : void
      {
      }
      
      public function get orgIndex() : int
      {
         return 0;
      }
      
      public function set buttonMode(param1:Boolean) : void
      {
         this.m_grid.buttonMode = param1;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         if(this.m_enabled == param1)
         {
            return;
         }
         this.m_enabled = param1;
         if(this.m_enabled)
         {
            this.m_grid.filters = [];
            this.m_grid.mouseEnabled = true;
         }
         else
         {
            this.m_grid.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_grid.mouseEnabled = false;
         }
      }
      
      public function get enabled() : Boolean
      {
         return this.m_enabled;
      }
   }
}

