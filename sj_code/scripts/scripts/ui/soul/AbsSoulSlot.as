package ui.soul
{
   import cfg.constCFG;
   import control.load.ResetBitmap;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveable;
   import data.AbsIconData;
   import data.GameData;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import ui.base.UIFactory;
   import utils.ColorTool;
   import utils.TextFieldUtil;
   import wx.component.ItemRenderer;
   
   public class AbsSoulSlot extends ItemRenderer implements IMIMoveable
   {
      
      protected var m_backGround:Bitmap;
      
      protected var m_selectEffect:Bitmap;
      
      protected var m_soulAvatar:ResetBitmap;
      
      protected var m_data:SoulSlotData;
      
      protected var m_acceptParent:IMIMoveAccept;
      
      protected var m_levelLab:TextField;
      
      public var m_slotId:int;
      
      public var m_isEmpty:Boolean;
      
      public var m_enabled:Boolean;
      
      public function AbsSoulSlot()
      {
         super();
         this.init();
         this.mouseChildren = true;
         this.buttonMode = true;
      }
      
      protected function init() : void
      {
         this.m_isEmpty = true;
         this.m_enabled = true;
         this.m_backGround = UIFactory.getBitmap("SJ_Soul_AvatarBox");
         this.m_selectEffect = UIFactory.getBitmap("SJ_Soul_AvatarBox_Selected");
         this.m_selectEffect.x = 2;
         this.m_selectEffect.y = 2;
         this.m_selectEffect.visible = false;
         this.m_soulAvatar = new ResetBitmap();
         this.m_soulAvatar.x = 3;
         this.m_soulAvatar.y = 3;
         this.m_levelLab = TextFieldUtil.getCommonTextField();
         this.m_levelLab.x = 5;
         this.m_levelLab.y = 45;
         this.addChildAt(this.m_backGround,0);
         this.addChildAt(this.m_soulAvatar,1);
         this.addChildAt(this.m_selectEffect,2);
         this.addChildAt(this.m_levelLab,3);
      }
      
      override public function get width() : Number
      {
         return this.m_backGround.width;
      }
      
      override public function get height() : Number
      {
         return this.m_backGround.height;
      }
      
      override public function set data(param1:Object) : void
      {
         this.update(param1 as SoulSlotData);
      }
      
      override public function get data() : Object
      {
         return this.m_data;
      }
      
      public function update(param1:SoulSlotData) : void
      {
         if(!param1)
         {
            this.clear();
            return;
         }
         this.m_data = param1;
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(this.m_data.itemId);
         this.m_soulAvatar.getBitmapDataByStr(_loc2_.avatarSmall,constCFG.PROXY_RESOURCE_SOUL_SMALL_AVATAR);
         if(!this.m_soulAvatar.parent)
         {
            this.addChildAt(this.m_soulAvatar,1);
         }
         if(Boolean(this.m_data) && Boolean(this.m_data.ball))
         {
            this.m_levelLab.text = "Lv." + this.m_data.ball.soulBallLv;
         }
         this.m_isEmpty = false;
      }
      
      public function set selected(param1:Boolean) : void
      {
         this.m_selectEffect.visible = param1;
      }
      
      public function get selected() : Boolean
      {
         return this.m_selectEffect.visible;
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
         if(Boolean(this.m_data))
         {
            this.m_data = null;
         }
         this.m_selectEffect.visible = false;
         this.m_isEmpty = true;
         this.m_levelLab.text = "";
         this.m_enabled = true;
         this.filters = [];
         this.mouseEnabled = true;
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
         return this;
      }
      
      public function get moveProxy() : DisplayObject
      {
         return this.m_soulAvatar;
      }
      
      public function get self() : DisplayObject
      {
         return this;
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
      
      public function set enabled(param1:Boolean) : void
      {
         if(this.m_enabled == param1)
         {
            return;
         }
         if(this.m_selectEffect.visible == true)
         {
            return;
         }
         this.m_enabled = param1;
         if(this.m_enabled)
         {
            filters = [];
            mouseEnabled = true;
         }
         else
         {
            filters = ColorTool.FILTER_GREY_COLOR;
            mouseEnabled = false;
         }
      }
      
      public function get enabled() : Boolean
      {
         return this.m_enabled;
      }
   }
}

