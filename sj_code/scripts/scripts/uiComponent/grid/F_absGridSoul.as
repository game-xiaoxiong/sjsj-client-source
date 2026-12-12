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
   import utils.ColorTool;
   
   public class F_absGridSoul extends F_displayPlugin implements IMIMoveable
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
      
      protected var m_addGrey:Boolean;
      
      protected var m_selected:Boolean;
      
      protected var m_gridSize:int;
      
      protected var m_GPType:int;
      
      protected var m_GPSoulIcon:F_GPGridSprite;
      
      protected var m_travelerHint:ResetBitmap;
      
      protected var m_withQuality:Boolean;
      
      protected var m_avatarType:int = 1;
      
      public var avatarScale:Number = 1;
      
      protected var m_bitmapBackground:ResetBitmap;
      
      public function F_absGridSoul(param1:MovieClip, param2:int = 1, param3:int = 0)
      {
         this.m_gridSize = param2;
         this.m_GPType = param3;
         super(param1);
         this.m_grid = param1;
         this.buttonMode = true;
         this.initUI();
      }
      
      public function set avatarType(param1:int) : void
      {
         this.m_avatarType = param1;
      }
      
      public function set withQuality(param1:Boolean) : void
      {
         if(Boolean(this.m_bitmapBackground))
         {
            this.m_withQuality = param1;
         }
      }
      
      public function setSlotId(param1:int) : void
      {
         this.m_slotId = param1;
      }
      
      public function showTravelerHint(param1:Boolean) : void
      {
         if(param1)
         {
            if(!this.m_travelerHint)
            {
               this.m_travelerHint = new ResetBitmap();
               this.m_travelerHint.x = 37;
               this.m_travelerHint.y = 34;
               this.m_avatarHolder.addChild(this.m_travelerHint);
            }
            this.m_travelerHint.getBitmapDataByStr("SJ_Traveler_Hint");
         }
         else if(Boolean(this.m_travelerHint))
         {
            this.m_travelerHint.bitmapData = null;
         }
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
         if(Boolean(this.m_backGround))
         {
            this.m_bitmapBackground = new ResetBitmap();
            this.m_backGround.addChild(this.m_bitmapBackground);
         }
      }
      
      private function onMouseOverHander(param1:MouseEvent) : void
      {
         this.m_overEffect.visible = true;
      }
      
      private function onMouseOutHander(param1:MouseEvent) : void
      {
         this.m_overEffect.visible = false;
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
      
      public function update(param1:SoulSlotData) : void
      {
         var _loc3_:int = 0;
         var _loc6_:String = null;
         if(!param1)
         {
            this.clear();
            return;
         }
         this.m_data = param1;
         var _loc2_:int = int(this.m_data.itemId);
         if(Boolean(this.m_data.ball))
         {
            _loc3_ = int(this.m_data.ball.avatarResId);
         }
         else
         {
            _loc3_ = int(this.m_data.itemId);
         }
         if(Boolean(this.m_data.ball) && this.m_data.ball.soulSkinItem > 0)
         {
            _loc3_ = int(this.m_data.itemId);
         }
         var _loc4_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc2_);
         var _loc5_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc3_);
         switch(this.m_avatarType)
         {
            case 1:
               _loc6_ = _loc5_.avatarName;
               if(this.m_gridSize == 2)
               {
                  _loc6_ += "_big";
               }
               else if(this.m_gridSize == 3)
               {
                  _loc6_ += "_long";
               }
               break;
            case 2:
               _loc6_ = _loc5_.battleAvatar;
               break;
            case 3:
               _loc6_ = _loc5_.circleBattleAvatar;
               break;
            case 4:
               _loc6_ = _loc5_.smallCircleBattleAvatar;
         }
         if(Boolean(param1.ball) && param1.ball.soulSkinItem > 0)
         {
            _loc6_ += "_" + param1.ball.soulSkinItem;
         }
         this.setAvatar(_loc6_);
         if(Boolean(_loc4_.isGPSoul) && this.m_gridSize > 1)
         {
            if(!this.m_GPSoulIcon)
            {
               this.m_GPSoulIcon = new F_GPGridSprite();
            }
            if(this.m_GPType != 0)
            {
               this.m_GPSoulIcon.isShowRank = false;
            }
            else
            {
               this.m_GPSoulIcon.isShowRank = true;
            }
            this.m_avatarHolder.addChild(this.m_GPSoulIcon);
         }
         else if(Boolean(this.m_GPSoulIcon) && Boolean(this.m_GPSoulIcon.parent))
         {
            this.m_GPSoulIcon.parent.removeChild(this.m_GPSoulIcon);
         }
         if(this.m_withQuality)
         {
            switch(this.m_data.ball.soulBallQuality)
            {
               case 94:
                  this.m_bitmapBackground.getBitmapDataByStr("SJ_Common_Soul_White");
                  break;
               case 96:
                  this.m_bitmapBackground.getBitmapDataByStr("SJ_Common_Soul_Green");
                  break;
               case 98:
                  this.m_bitmapBackground.getBitmapDataByStr("SJ_Common_Soul_Blue");
                  break;
               case 100:
                  this.m_bitmapBackground.getBitmapDataByStr("SJ_Common_Soul_Purple");
            }
         }
         if(Boolean(this.m_data.ball) && (Boolean(this.m_data.ball.stagePayOver) || Boolean(this.m_data.ball.veteranOver)))
         {
            this.m_grid.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            this.m_grid.filters = [];
         }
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
            if(param1)
            {
               this.m_grid.filters = [ColorTool.YELLOW_GLOWFILTER];
            }
            else
            {
               this.m_grid.filters = [];
            }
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
         if(Boolean(this.m_bitmapBackground))
         {
            this.m_bitmapBackground.bitmapData = null;
         }
         if(Boolean(this.m_soulAvatar.parent))
         {
            this.m_soulAvatar.parent.removeChild(this.m_soulAvatar);
         }
         if(Boolean(this.m_GPSoulIcon) && Boolean(this.m_GPSoulIcon.parent))
         {
            this.m_GPSoulIcon.parent.removeChild(this.m_GPSoulIcon);
         }
         if(Boolean(this.m_data))
         {
            this.m_data = null;
         }
         this.selected = false;
         this.m_isEmpty = true;
         this.m_enabled = true;
         this.m_grid.filters = [];
         this.m_grid.mouseEnabled = true;
         this.showTravelerHint(false);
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

