package render.role
{
   import cfg.Global;
   import cfg.constCFG;
   import com.adobe.images.PNGEncoder;
   import control.TweenControl;
   import control.data.DataEquipmentControl;
   import control.events.DataRoleEvent;
   import control.load.IBitmapDataHolder;
   import control.load.ResetBitmap;
   import control.mouse.icon.AbsIcon;
   import control.tip.TipControl;
   import data.GameData;
   import data.PlayerData;
   import data.equip.ActSuitData;
   import data.equip.SuitDataControl;
   import data.propData.PropBaseData;
   import event.CellWrapperEvent;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import func.nation.UnitedNationsCFG;
   import render.IRenderItem;
   import render.cell.CellGraphicsWrapper;
   import render.cell.CellGraphicsWrapperGroup;
   import render.cell.CellGraphicsWrapperPlayer;
   import render.cell.ICell;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.SharedUtilRoot;
   import utils.StringUtil;
   
   public class PlayerFashion extends Sprite implements IRenderItem
   {
      
      public static const FASHION_PART_SHOES:int = 1;
      
      public static const FASHION_PART_WEAPON:int = 2;
      
      public static const FASHION_PART_HEAD:int = 3;
      
      public static const FASHION_PART_HEAD_BACK:int = 4;
      
      public static const FASHION_PART_FACE:int = 5;
      
      public static const FASHION_PART_JACKET:int = 6;
      
      public static const FASHION_PART_JACKET_BACK:int = 7;
      
      public static const FASHION_PART_JACKET_BACKGROUND:int = 8;
      
      public static const FASHION_PART_PANTS:int = 9;
      
      public static const FASHION_PART_PANTS_BACK:int = 10;
      
      public static const FASHION_PART_BODY:int = 11;
      
      public static const FASHION_PART_BACK:int = 12;
      
      public static const FASHION_PART_BACK_FRONT:int = 13;
      
      public static const FASHION_PART_BACKGROUNT:int = 14;
      
      public static const FASHION_PART_BACK_HEAD:int = 15;
      
      protected var m_playerGroup:CellGraphicsWrapperGroup;
      
      protected var m_partList:Array;
      
      protected var m_dataList:Array;
      
      protected var m_vecICells:Vector.<ICell>;
      
      protected var m_hiddenParts:Array;
      
      protected var m_nationIcon:ResetBitmap;
      
      private var m_godCampMc:MovieClip;
      
      private var m_bmpHolderDic:Dictionary;
      
      protected var m_shape:Shape;
      
      protected var m_bitmapDataHolder:IBitmapDataHolder;
      
      protected var m_data:PlayerData;
      
      protected var m_refreshBackground:Boolean = true;
      
      protected var m_showNation:Boolean = true;
      
      protected var m_showGodCamp:Boolean = true;
      
      public var m_currentShowId:int;
      
      public var m_absIcon:AbsIcon;
      
      private var m_curFashionStr:String = "";
      
      private var m_fashionCnt:int = 0;
      
      private var m_hiddenPartsInfo:HiddenParts;
      
      private var m_godCampTip:F_itemTip;
      
      private var m_txtGodCamp:TextField;
      
      public function PlayerFashion()
      {
         super();
         this.init();
         this.initEvent();
      }
      
      public function getFashionCells() : Array
      {
         return this.m_playerGroup.getCells();
      }
      
      protected function init() : void
      {
         var _loc2_:int = 0;
         this.m_shape = new Shape();
         this.m_hiddenParts = [0,0,0,0,0,0,0,0,0,0];
         this.m_hiddenPartsInfo = new HiddenParts();
         this.m_bitmapDataHolder = Global.g_ResourcesManager;
         this.m_vecICells = new Vector.<ICell>();
         this.m_playerGroup = new CellGraphicsWrapperGroup(this.m_bitmapDataHolder);
         var _loc1_:int = int(SuitDataControl.getInstance().getClosthesCellNum());
         var _loc3_:int = 1;
         while(_loc3_ <= _loc1_)
         {
            _loc2_ = int(SuitDataControl.getInstance().getClosthesValueByKey(_loc3_,"Type"));
            switch(_loc2_)
            {
               case 0:
                  this.m_vecICells.push(new CellGraphicsWrapperPlayer(this.m_bitmapDataHolder,this.m_shape.graphics,constCFG.PROXY_RESOURCE_PLAYER_OTHER_PART));
                  break;
               case 1:
                  this.m_vecICells.push(new CellGraphicsWrapper(this.m_bitmapDataHolder,this.m_shape.graphics,constCFG.PROXY_RESOURCE_PLAYER_OTHER_PART));
            }
            this.m_vecICells[_loc3_ - 1].addEventListener(CellWrapperEvent.BITMAPDATA_LOAD_COMPLETE,this.onLoadComplete);
            this.m_playerGroup.addCell(this.m_vecICells[_loc3_ - 1]);
            _loc3_++;
         }
         this.m_godCampMc = new MovieClip();
         this.m_godCampTip = new F_itemTip(this.m_godCampMc);
         this.m_bmpHolderDic = new Dictionary();
         var _loc4_:int = 1;
         while(_loc4_ <= 4)
         {
            this.m_bmpHolderDic[_loc4_] = new ResetBitmap();
            this.m_godCampMc.addChild(this.m_bmpHolderDic[_loc4_]);
            _loc4_++;
         }
         this.m_txtGodCamp = new TextField();
         this.m_txtGodCamp.filters = ColorTool.BLACK_BORDER;
         this.m_txtGodCamp.text = "";
         this.m_txtGodCamp.autoSize = TextFieldAutoSize.LEFT;
         this.m_txtGodCamp.x = 0;
         this.m_txtGodCamp.y = 145;
         this.m_godCampMc.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.m_nationIcon = new ResetBitmap();
         this.m_nationIcon.x = -69;
         this.m_nationIcon.y = -220;
         this.m_godCampMc.x = -79;
         this.m_godCampMc.y = -180;
         addChild(this.m_shape);
         addChild(this.m_nationIcon);
         addChild(this.m_godCampMc);
         this.setTipable(true);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
      }
      
      public function setTipable(param1:Boolean) : void
      {
         if(param1)
         {
            if(!this.m_absIcon)
            {
               this.m_absIcon = new AbsIcon(null,TipControl.getInstance());
            }
            this.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOverHandler);
            this.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOutHandler);
         }
         else
         {
            this.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOverHandler);
            this.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOutHandler);
         }
      }
      
      public function onMouseOverHandler(param1:MouseEvent) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc2_:int = this.checkClick(new Point(param1.localX,param1.localY));
         var _loc3_:PropBaseData = DataEquipmentControl.getInstance().getPropByItemId(_loc2_);
         if(_loc2_ > 0)
         {
            if(_loc2_ == 1001)
            {
               return;
            }
            if(this.m_currentShowId != _loc2_)
            {
               this.m_currentShowId = _loc2_;
               if(Boolean(_loc3_))
               {
                  _loc4_ = _loc3_;
               }
               else
               {
                  _loc4_ = GameData.g_propList.getProp(this.m_currentShowId);
               }
               if(Boolean(_loc4_))
               {
                  this.m_absIcon.update(_loc4_);
               }
               TipControl.getInstance().hideTip();
            }
            TipControl.getInstance().showTip(this.m_absIcon);
         }
         else
         {
            this.m_currentShowId = 0;
            _loc5_ = Number(Global.g_Stage.mouseX);
            _loc6_ = Number(Global.g_Stage.mouseY);
            if(!(Boolean(this.m_godCampMc) && Boolean(this.m_godCampMc.visible) && this.m_godCampMc.hitTestPoint(_loc5_,_loc6_)))
            {
               TipControl.getInstance().hideTip();
            }
         }
         this.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
      }
      
      public function onMouseOutHandler(param1:MouseEvent) : void
      {
         TipControl.getInstance().hideTip();
         this.removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
      }
      
      public function onMouseMove(param1:MouseEvent) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc2_:int = this.checkClick(new Point(param1.localX,param1.localY));
         var _loc3_:PropBaseData = DataEquipmentControl.getInstance().getPropByItemId(_loc2_);
         if(_loc2_ > 0)
         {
            if(_loc2_ == 1001)
            {
               return;
            }
            if(this.m_currentShowId != _loc2_)
            {
               this.m_currentShowId = _loc2_;
               if(Boolean(_loc3_))
               {
                  _loc4_ = _loc3_;
               }
               else
               {
                  _loc4_ = GameData.g_propList.getProp(this.m_currentShowId);
                  _loc4_.limitTime = 0;
               }
               if(Boolean(_loc4_))
               {
                  this.m_absIcon.update(_loc4_);
                  TipControl.getInstance().showTip(this.m_absIcon);
               }
               TipControl.getInstance().hideTip();
            }
            TipControl.getInstance().showTip(this.m_absIcon);
         }
         else
         {
            this.m_currentShowId = 0;
            _loc5_ = Number(Global.g_Stage.mouseX);
            _loc6_ = Number(Global.g_Stage.mouseY);
            if(!(Boolean(this.m_godCampMc) && Boolean(this.m_godCampMc.visible) && this.m_godCampMc.hitTestPoint(_loc5_,_loc6_)))
            {
               TipControl.getInstance().hideTip();
            }
         }
      }
      
      public function checkClick(param1:Point) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         if(Boolean(this.m_nationIcon && this.m_nationIcon.visible) && Boolean(this.m_nationIcon.bitmapData) && this.m_nationIcon.bitmapData.hitTest(new Point(this.m_nationIcon.x,this.m_nationIcon.y),0.1,param1))
         {
            return 0;
         }
         if(!this.m_data)
         {
            return 0;
         }
         if(this.m_vecICells != null)
         {
            _loc2_ = int(this.m_vecICells.length);
            _loc3_ = _loc2_;
            while(_loc3_ >= 1)
            {
               _loc4_ = int(SuitDataControl.getInstance().getClosthesValueByKey(_loc3_,"hiddenPartsIndex"));
               if(this.m_hiddenParts[_loc4_] == 0 && Boolean(this.m_vecICells[_loc3_ - 1].checkHitTest(param1)))
               {
                  _loc5_ = String(SuitDataControl.getInstance().getClosthesValueByKey(_loc3_,"dataKey"));
                  if(_loc4_ != 8)
                  {
                     if(_loc5_ == "data")
                     {
                        return 0;
                     }
                     return this.m_data[_loc5_];
                  }
                  if(this.m_refreshBackground)
                  {
                     return this.m_data[_loc5_];
                  }
               }
               _loc3_--;
            }
         }
         return 0;
      }
      
      public function setNationIconPosition(param1:Number, param2:Number) : void
      {
         this.m_nationIcon.x = param1 - 69;
         this.m_nationIcon.y = param2 - 220;
         this.m_godCampMc.x = param1 - 79;
         this.m_godCampMc.y = param2 - 185;
      }
      
      public function setNationIconVisible(param1:Boolean) : void
      {
         this.m_showNation = param1;
         if(Boolean(this.m_data) && this.m_showNation)
         {
            this.m_nationIcon.visible = true;
            this.m_nationIcon.getBitmapDataByStr(UnitedNationsCFG.SMALL_ICON[this.m_data.country]);
         }
         else
         {
            this.m_nationIcon.visible = false;
         }
      }
      
      private function getGodCampBitmap() : void
      {
         var _loc1_:int = 0;
         if(Boolean(this.m_data))
         {
            _loc1_ = 1;
            while(_loc1_ <= 4)
            {
               (this.m_bmpHolderDic[_loc1_] as ResetBitmap).getBitmapDataByStr(this.m_data.currentIcon[_loc1_]);
               _loc1_++;
            }
            this.m_txtGodCamp.htmlText = StringUtil.format("<font size=\'20\' color=\'#ffff00\'>Lv{1} {0}</font>",this.m_data.godCampName,this.m_data.godCampLv);
            this.m_godCampMc.cacheAsBitmap = true;
            this.m_godCampMc.scaleX = 0.5;
            this.m_godCampMc.scaleY = 0.5;
         }
      }
      
      public function setGodCampIconVisible(param1:Boolean) : void
      {
         this.m_showGodCamp = param1;
         if(Boolean(this.m_data) && this.m_showGodCamp)
         {
            this.m_godCampMc.visible = true;
         }
         else
         {
            this.m_godCampMc.visible = false;
         }
      }
      
      private function initEvent() : void
      {
         addEventListener(Event.ADDED_TO_STAGE,this.onAddStage);
      }
      
      private function onAddStage(param1:Event) : void
      {
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedMe);
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddStage);
         TweenControl.getInstance().addTween(this);
      }
      
      private function onRemovedMe(param1:Event) : void
      {
         addEventListener(Event.ADDED_TO_STAGE,this.onAddStage);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedMe);
         TweenControl.getInstance().removeTween(this);
      }
      
      public function reset(param1:PlayerData) : void
      {
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:ActSuitData = null;
         var _loc8_:String = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:Array = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         if(Boolean(this.m_data))
         {
            this.m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_SOUL,this.onSuitChange);
            this.m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_WEAPON,this.onSuitChange);
            this.m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_HEAD,this.onSuitChange);
            this.m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_BACK,this.onSuitChange);
            this.m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_FACE,this.onSuitChange);
            this.m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_TROUSERS,this.onSuitChange);
            this.m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_SHOES,this.onSuitChange);
            this.m_data.removeEventListener(DataRoleEvent.CHANGE_SUIT_BACKGROUND,this.onSuitChange);
            this.m_data.removeEventListener(DataRoleEvent.CHANGE_NATION,this.onNationChange);
         }
         this.m_data = param1;
         if(Boolean(this.m_data))
         {
            this.m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_SOUL,this.onSuitChange);
            this.m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_WEAPON,this.onSuitChange);
            this.m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_HEAD,this.onSuitChange);
            this.m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_BACK,this.onSuitChange);
            this.m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_FACE,this.onSuitChange);
            this.m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_TROUSERS,this.onSuitChange);
            this.m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_SHOES,this.onSuitChange);
            this.m_data.addEventListener(DataRoleEvent.CHANGE_SUIT_BACKGROUND,this.onSuitChange);
            this.m_data.addEventListener(DataRoleEvent.CHANGE_NATION,this.onNationChange);
         }
         else
         {
            _loc10_ = int(this.m_vecICells.length);
            _loc11_ = 0;
            while(_loc11_ < _loc10_)
            {
               this.m_vecICells[_loc11_].clear();
               _loc11_++;
            }
         }
         var _loc2_:Array = [];
         var _loc3_:int = int(this.m_vecICells.length);
         var _loc9_:int = 1;
         while(_loc9_ <= _loc3_)
         {
            _loc4_ = String(SuitDataControl.getInstance().getClosthesValueByKey(_loc9_,"dataKey"));
            _loc5_ = int(SuitDataControl.getInstance().getClosthesValueByKey(_loc9_,"mulltiplying"));
            _loc6_ = String(SuitDataControl.getInstance().getClosthesValueByKey(_loc9_,"IK2"));
            if(_loc4_ == "data")
            {
               if(Boolean(this.m_data))
               {
                  this.m_vecICells[_loc9_ - 1].reset(SuitDataControl.getInstance().getData(1,constCFG.IK2_CLOTH_SHOES,this.m_data.sex));
               }
               else
               {
                  this.m_vecICells[_loc9_ - 1].clear();
               }
            }
            else
            {
               if(Boolean(this.m_data))
               {
                  _loc7_ = SuitDataControl.getInstance().getData(this.m_data[_loc4_] * _loc5_,constCFG[_loc6_],this.m_data.sex);
               }
               else
               {
                  _loc7_ = null;
               }
               if(Boolean(_loc7_))
               {
                  _loc8_ = String(SuitDataControl.getInstance().getClosthesValueByKey(_loc9_,"rule"));
                  _loc12_ = _loc8_.split(/,/);
                  _loc13_ = int(_loc12_[0]);
                  _loc14_ = _loc12_.indexOf(_loc7_.m_id.toString(),1);
                  switch(_loc13_)
                  {
                     case 0:
                        this.m_vecICells[_loc9_ - 1].reset(_loc7_);
                        break;
                     case 1:
                        if(_loc14_ < 0)
                        {
                           this.m_vecICells[_loc9_ - 1].reset(_loc7_);
                        }
                        else
                        {
                           this.m_vecICells[_loc9_ - 1].clear();
                        }
                        break;
                     case 2:
                        if(_loc14_ > 0)
                        {
                           this.m_vecICells[_loc9_ - 1].reset(_loc7_);
                        }
                        else
                        {
                           this.m_vecICells[_loc9_ - 1].clear();
                        }
                  }
               }
               else
               {
                  this.m_vecICells[_loc9_ - 1].clear();
               }
               _loc2_[_loc9_ - 1] = _loc7_;
            }
            _loc9_++;
         }
         this.resetHiddenParts(_loc2_);
         if(Boolean(this.m_data) && Boolean(this.m_showNation) && this.m_data.country >= 1)
         {
            this.m_nationIcon.visible = true;
            this.m_nationIcon.getBitmapDataByStr(UnitedNationsCFG.SMALL_ICON[this.m_data.country]);
         }
         else
         {
            this.m_nationIcon.visible = false;
         }
         if(Boolean(this.m_data) && Boolean(this.m_showGodCamp) && this.m_data.godCampId != 0)
         {
            this.getGodCampBitmap();
            this.m_godCampMc.visible = true;
            this.m_godCampTip.tipContent = StringUtil.format("<font color=\'#ffff00\'>神军营：{0}\nLv.{1}</font>",this.m_data.godCampName,this.m_data.godCampLv);
         }
         else
         {
            this.m_godCampMc.visible = false;
            this.m_godCampTip.tipContent = "";
         }
      }
      
      public function onNationChange(param1:DataRoleEvent) : void
      {
         this.m_nationIcon.getBitmapDataByStr(UnitedNationsCFG.SMALL_ICON[this.m_data.country]);
      }
      
      private function resetHiddenParts(param1:Array) : void
      {
         var _loc2_:ActSuitData = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         this.m_hiddenPartsInfo.clear();
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc2_ = param1[_loc4_];
            if(_loc2_)
            {
               _loc6_ = int(SuitDataControl.getInstance().getClosthesValueByKey(_loc4_ + 1,"hiddenPartsIndex"));
               this.m_hiddenPartsInfo.setHiddenPart(_loc6_,_loc2_.hiddenParts);
            }
            _loc4_++;
         }
         this.m_hiddenParts = this.m_hiddenPartsInfo.getHiddenParts();
      }
      
      private function onSuitChange(param1:DataRoleEvent) : void
      {
         this.reset(this.m_data);
      }
      
      protected function onLoadComplete(param1:CellWrapperEvent) : void
      {
         this.refresh(0);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:BitmapData = null;
         var _loc6_:Matrix = null;
         var _loc7_:ByteArray = null;
         var _loc8_:String = null;
         this.m_shape.graphics.clear();
         if(this.m_vecICells != null)
         {
            _loc2_ = int(this.m_vecICells.length);
            _loc3_ = 1;
            while(_loc3_ <= _loc2_)
            {
               _loc4_ = int(SuitDataControl.getInstance().getClosthesValueByKey(_loc3_,"hiddenPartsIndex"));
               if(this.m_hiddenParts[_loc4_] == 0)
               {
                  if(_loc4_ == 8)
                  {
                     if(this.m_refreshBackground)
                     {
                        this.m_vecICells[_loc3_ - 1].render(param1);
                     }
                  }
                  else
                  {
                     this.m_vecICells[_loc3_ - 1].render(param1);
                  }
               }
               _loc3_++;
            }
         }
         if(this.m_curFashionStr != "" && this.m_fashionCnt++ >= 1000)
         {
            if(this.m_shape.width == 0 || this.m_shape.height == 0)
            {
               return;
            }
            _loc5_ = new BitmapData(280,245,true,0);
            _loc6_ = new Matrix();
            _loc6_.tx = 280 / 2;
            _loc6_.ty = 245;
            _loc5_.draw(this.m_shape,_loc6_);
            _loc7_ = PNGEncoder.encode(_loc5_);
            _loc7_.position = 0;
            _loc8_ = this.m_curFashionStr.split(";")[0];
            SharedUtilRoot.writeFashionInfo(_loc8_,this.m_curFashionStr,_loc7_);
            this.m_curFashionStr = "";
            this.m_fashionCnt = 0;
         }
      }
      
      public function resetSorllRect(param1:int = 0, param2:int = 0, param3:int = 0, param4:int = 0) : void
      {
         var _loc5_:Rectangle = null;
         _loc5_ = new Rectangle(param1,param2,param3,param4);
         this.m_shape.scrollRect = _loc5_;
      }
      
      public function setMask(param1:DisplayObject) : void
      {
         this.m_shape.mask = param1;
      }
      
      public function setCurFashionStr(param1:String) : void
      {
         this.m_curFashionStr = param1;
         this.m_fashionCnt = 0;
      }
      
      public function renderBackground(param1:Boolean) : void
      {
         this.m_refreshBackground = param1;
      }
      
      public function destroy() : void
      {
      }
      
      override public function set x(param1:Number) : void
      {
         super.x = param1;
      }
      
      override public function get x() : Number
      {
         return super.x;
      }
      
      override public function set y(param1:Number) : void
      {
         super.y = param1;
      }
      
      override public function get y() : Number
      {
         return super.y;
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function get self() : DisplayObjectContainer
      {
         return this;
      }
   }
}

