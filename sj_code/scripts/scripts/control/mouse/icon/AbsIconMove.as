package control.mouse.icon
{
   import cfg.Global;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveable;
   import control.tip.ITipControl;
   import data.AbsIconData;
   import data.ActionData;
   import data.GameData;
   import data.equip.IconActDataControl;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.geom.Point;
   import flash.text.TextField;
   import ui.base.UIFactory;
   import utils.ColorTool;
   import utils.TextFieldUtil;
   
   public class AbsIconMove extends AbsIcon implements IMIMoveable
   {
      
      protected var m_moveable:Boolean;
      
      protected var m_orgParent:DisplayObjectContainer;
      
      protected var m_parentMoveAccept:IMIMoveAccept;
      
      protected var m_toIndex:int = -1;
      
      protected var m_orgIndex:int = -1;
      
      protected var m_cooldownShape:Shape;
      
      protected var m_isCooldown:Boolean;
      
      protected var m_parentType:int = 1;
      
      protected var m_txtNum:TextField;
      
      public function AbsIconMove(param1:AbsIconData, param2:ITipControl)
      {
         super(param1,param2);
      }
      
      override public function update(param1:AbsIconData) : void
      {
         if(Boolean(this.m_txtNum))
         {
            this.m_txtNum.visible = false;
         }
         super.update(param1);
         if(!param1)
         {
            return;
         }
         this.setColor();
         if(param1.father > 0)
         {
            this.moveable = param1.move;
         }
      }
      
      private function setColor() : void
      {
         if(m_data.colorType == 0)
         {
            this.colorNormal();
         }
         else if(m_data.colorType == 1)
         {
            this.colorGrey();
         }
         else if(m_data.colorType == 2)
         {
            this.colorRed();
         }
      }
      
      private function colorGrey() : void
      {
         filters = ColorTool.FILTER_GREY_COLOR;
      }
      
      private function colorRed() : void
      {
         filters = ColorTool.FILTER_RED_COLOR;
      }
      
      public function colorNormal() : void
      {
         filters = null;
         if(Boolean(this.m_cooldownShape))
         {
            this.m_cooldownShape.graphics.clear();
         }
      }
      
      public function iconCooldown(param1:Boolean = false) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(!this.absIconData)
         {
            return;
         }
         if(this.absIconData is SkillData)
         {
            this.setCooldownShape((this.absIconData as SkillData).coolTime,(this.absIconData as SkillData).cool,param1);
         }
         else if(this.absIconData is PropBaseData)
         {
            _loc2_ = int(GameData.g_propCool.getValue(PropBaseData(this.absIconData).itemId));
            _loc3_ = int(GameData.g_propCool.getValue("type" + PropBaseData(this.absIconData).coolType));
            if(_loc2_ > 0 && _loc2_ > _loc3_)
            {
               this.setCooldownShape(_loc2_,PropBaseData(this.absIconData).coolTime * 1000);
            }
            else if(_loc3_ > 0)
            {
               this.setCooldownShape(_loc3_,PropBaseData(this.absIconData).coolCommonTime * 1000);
            }
         }
         this.m_isCooldown = true;
      }
      
      private function setCooldownShape(param1:int, param2:int, param3:Boolean = false) : void
      {
         if(!this.m_cooldownShape)
         {
            this.m_cooldownShape = new Shape();
            this.addChild(this.m_cooldownShape);
         }
         this.m_cooldownShape.graphics.clear();
         var _loc4_:Boolean = true;
         if(param1 > param2)
         {
            if(m_data is SkillData)
            {
               this.showReleaseNumber(Math.ceil((param1 - param2) / 1000));
               return;
            }
            param1 = param2;
            _loc4_ = false;
            this.showReleaseNumber(0);
         }
         else
         {
            this.showReleaseNumber(0);
         }
         var _loc5_:int = 36;
         var _loc6_:int = 36;
         var _loc7_:Number = 0.8;
         if(param3)
         {
            _loc5_ = 73;
            _loc6_ = 73;
            _loc7_ = 0.6;
         }
         var _loc8_:int = _loc6_ * param1 / param2;
         this.m_cooldownShape.graphics.beginFill(0,_loc7_);
         this.m_cooldownShape.graphics.drawRect(0,0,_loc5_,_loc8_);
         this.m_cooldownShape.graphics.endFill();
         if(_loc4_)
         {
            this.m_cooldownShape.graphics.beginFill(16737792,1);
            this.m_cooldownShape.graphics.drawRect(0,_loc8_ - 2,_loc5_,2);
            this.m_cooldownShape.graphics.endFill();
         }
         if(param1 < 200 && param2 > 200)
         {
            ColorTool.whiteTarget(this);
         }
         else
         {
            this.m_orgParent.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      private function showReleaseNumber(param1:int) : void
      {
         if(param1 == 0)
         {
            if(Boolean(this.m_txtNum))
            {
               this.m_txtNum.visible = false;
            }
            return;
         }
         this.m_orgParent.filters = [];
         if(!this.m_txtNum)
         {
            this.m_txtNum = TextFieldUtil.getCenterTextField(TextFieldUtil.FontColor_Red,34,true);
            this.m_txtNum.x = 16;
            this.addChild(this.m_txtNum);
         }
         this.m_txtNum.visible = true;
         this.m_txtNum.text = param1.toString();
      }
      
      public function iconActivate() : void
      {
         if(!this.m_isCooldown && !this.moveable)
         {
            return;
         }
         if(this.m_orgParent.filters.length > 0)
         {
            this.m_orgParent.filters = [];
         }
         this.colorNormal();
         this.m_isCooldown = false;
      }
      
      public function isCooldown() : Boolean
      {
         return this.m_isCooldown;
      }
      
      public function set moveable(param1:Boolean) : void
      {
         if(param1)
         {
            this.setColor();
         }
         else
         {
            this.colorGrey();
         }
         this.m_moveable = param1;
      }
      
      public function get moveable() : Boolean
      {
         return this.m_moveable;
      }
      
      public function set offsetX(param1:int) : void
      {
      }
      
      public function get offsetX() : int
      {
         return 0 - width / 2;
      }
      
      public function set offsetY(param1:int) : void
      {
      }
      
      public function get offsetY() : int
      {
         return 0 - height / 2;
      }
      
      public function set orgParent(param1:DisplayObjectContainer) : void
      {
         this.m_orgParent = param1;
      }
      
      public function get orgParent() : DisplayObjectContainer
      {
         return this.m_orgParent;
      }
      
      public function get moveProxy() : DisplayObject
      {
         var _loc2_:ActionData = null;
         var _loc3_:BitmapData = null;
         if(m_data.actId > 0)
         {
            _loc2_ = IconActDataControl.getInstance().getIconAct(m_data.actId);
            _loc3_ = Global.g_ResourcesManager.namespace1::getResForBitmap(_loc2_.m_cName,1);
            if(Boolean(_loc3_))
            {
               _loc3_ = UIFactory.cutoutBitmapData(_loc3_,new Point(0,0),new Point(_loc2_.m_width,_loc2_.m_height));
               return new Bitmap(_loc3_);
            }
            return UIFactory.getBitmap("SJ_Common_ProxyIcon");
         }
         return new Bitmap(m_icon.bitmapData);
      }
      
      public function get self() : DisplayObject
      {
         return this;
      }
      
      public function get absIconData() : AbsIconData
      {
         return m_data;
      }
      
      public function set parentMoveAccept(param1:IMIMoveAccept) : void
      {
         this.m_parentMoveAccept = param1;
      }
      
      public function get parentMoveAccept() : IMIMoveAccept
      {
         return this.m_parentMoveAccept;
      }
      
      public function set toIndex(param1:int) : void
      {
         this.m_toIndex = param1;
      }
      
      public function get toIndex() : int
      {
         return this.m_toIndex;
      }
      
      public function set orgIndex(param1:int) : void
      {
         this.m_orgIndex = param1;
      }
      
      public function get orgIndex() : int
      {
         return this.m_orgIndex;
      }
      
      public function set parentType(param1:int) : void
      {
         this.m_parentType = param1;
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
