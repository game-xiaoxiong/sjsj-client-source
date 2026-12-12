package uiComponent.grid
{
   import Loading.LoadingConf;
   import common.DefineIk;
   import control.load.ResetBitmap;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveAcceptGrid;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.icon.AbsIconMove;
   import control.mouse.icon.FactoryIcon;
   import control.mouse.icon.IconPackage;
   import control.tip.TipControl;
   import data.AbsIconData;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import module.StaticModule;
   import uiComponent.F_displayPlugin;
   import utils.ColorTool;
   import utils.ConnectLog;
   import utils.DateManage;
   
   public class F_absGrid extends F_displayPlugin implements IMIMoveAcceptGrid
   {
      
      protected const WIDTH:int = 32;
      
      protected const HEIGHT:int = 32;
      
      protected var m_specID:int;
      
      protected var m_gridID:int;
      
      protected var m_icon:AbsIconMove;
      
      protected var m_parentMoveAccept:IMIMoveAccept;
      
      protected var m_isSelect:Boolean;
      
      protected var m_enabled:Boolean = true;
      
      protected var m_addGrey:Boolean = false;
      
      private var m_content:MovieClip;
      
      protected var m_grid:MovieClip;
      
      protected var m_backGround:MovieClip;
      
      protected var m_selectEffect:MovieClip;
      
      protected var m_selectedLock:MovieClip;
      
      private var m_skinEffect:MovieClip;
      
      private var m_ilimitZhuan:MovieClip;
      
      private var m_mcStagePage:MovieClip;
      
      private var _m_iconHolder:MovieClip;
      
      private var m_mcVeteran:MovieClip;
      
      protected var m_isPickUp:Boolean;
      
      protected var m_isDraging:Boolean;
      
      private var m_isSimpleTip:Boolean;
      
      private var m_moveable:Boolean;
      
      protected var m_tipType:int = 0;
      
      private var m_funClcik:Function;
      
      private var m_funDoubleClcik:Function;
      
      private var m_lastClickTime:int;
      
      private var m_tipEnabled:Boolean = true;
      
      public function F_absGrid(param1:int, param2:MovieClip)
      {
         super(param2);
         this.m_gridID = param1;
         this.m_grid = param2;
         this.m_moveable = true;
         this.initUI();
         addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOverHandler);
         addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOutHandler);
      }
      
      private function onContentClick(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      public function set isSimpleTip(param1:Boolean) : void
      {
         this.m_isSimpleTip = param1;
      }
      
      public function get content() : MovieClip
      {
         return this.m_grid;
      }
      
      public function get m_iconHolder() : MovieClip
      {
         return this._m_iconHolder;
      }
      
      public function set m_iconHolder(param1:MovieClip) : void
      {
         this._m_iconHolder = param1;
      }
      
      public function get moveable() : Boolean
      {
         return this.m_moveable;
      }
      
      public function set moveable(param1:Boolean) : void
      {
         this.m_moveable = param1;
      }
      
      public function get tipType() : int
      {
         return this.m_tipType;
      }
      
      public function set tipType(param1:int) : void
      {
         this.m_tipType = param1;
      }
      
      public function setForceIconText(param1:String, param2:int = 0) : void
      {
         if(Boolean(this.m_icon))
         {
            this.m_icon.setForceIconText(param1,param2);
         }
      }
      
      protected function initUI() : void
      {
         this.m_selectEffect = this.m_grid["fla_mcGridSelectEff"];
         this.m_skinEffect = this.m_grid["m_skinEffect"];
         this.m_ilimitZhuan = this.m_grid["fla_mcilimitZhuan"];
         this.m_mcVeteran = this.m_grid["fla_mcVeteran"];
         this.m_iconHolder = this.m_grid["fla_mcIconHolder"];
         this.m_mcStagePage = this.m_grid["fla_mcStagePay"];
         this.m_selectedLock = this.m_grid["fla_mcGridLock"];
         if(Boolean(this.m_selectEffect))
         {
            this.m_selectEffect.visible = false;
         }
         if(Boolean(this.m_skinEffect))
         {
            this.m_skinEffect.visible = false;
         }
         if(Boolean(this.m_ilimitZhuan))
         {
            this.m_ilimitZhuan.visible = false;
         }
         if(Boolean(this.m_mcStagePage))
         {
            this.m_mcStagePage.visible = false;
         }
         if(Boolean(this.m_mcVeteran))
         {
            this.m_mcVeteran.visible = false;
         }
         if(Boolean(this.m_selectedLock))
         {
            this.m_selectedLock.visible = false;
            this.m_selectedLock.mouseChildren = false;
            this.m_selectedLock.mouseEnabled = false;
         }
      }
      
      protected function onMouseOverHandler(param1:MouseEvent) : void
      {
         if(Boolean(this.m_selectEffect))
         {
            this.m_selectEffect.visible = true;
         }
      }
      
      protected function onMouseOutHandler(param1:MouseEvent) : void
      {
         if(!this.m_isSelect && Boolean(this.m_selectEffect))
         {
            this.m_selectEffect.visible = false;
         }
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         param1.toIndex = this.gridID;
         this.m_parentMoveAccept.accept(param1);
      }
      
      public function addBitmap(param1:ResetBitmap) : void
      {
         this.m_iconHolder.addChild(param1);
         param1.x = 0;
         param1.y = 0;
         param1.width = this.m_iconHolder.width;
         param1.height = this.m_iconHolder.height;
      }
      
      public function showGridLockEffect(param1:Boolean) : void
      {
         if(Boolean(this.m_selectedLock))
         {
            this.m_selectedLock.visible = param1;
         }
      }
      
      public function gridLockEffectShow() : Boolean
      {
         if(Boolean(this.m_selectedLock))
         {
            return this.m_selectedLock.visible;
         }
         return false;
      }
      
      public function showSkinTips(param1:Boolean) : void
      {
         if(Boolean(this.m_skinEffect))
         {
            this.m_skinEffect.visible = param1;
         }
      }
      
      public function showVeteranFlag(param1:Boolean, param2:Boolean) : void
      {
         if(Boolean(this.m_mcVeteran))
         {
            this.m_mcVeteran.visible = param1;
            this.addGrey = param2;
         }
      }
      
      public function showmlimitZhuan(param1:Boolean, param2:int = 0) : void
      {
         if(Boolean(this.m_ilimitZhuan))
         {
            this.m_ilimitZhuan.visible = param1;
            if(param2 != 1)
            {
               this.m_ilimitZhuan.filters = ColorTool.FILTER_GREY_COLOR;
               this.m_ilimitZhuan.enabled = false;
            }
            else
            {
               this.m_ilimitZhuan.filters = null;
            }
         }
      }
      
      public function showStagePay(param1:Boolean, param2:int = 0) : void
      {
         if(Boolean(this.m_mcStagePage))
         {
            this.m_mcStagePage.visible = param1;
            if(param2 != 1)
            {
               this.m_mcStagePage.filters = ColorTool.FILTER_GREY_COLOR;
               this.m_mcStagePage.enabled = false;
            }
            else
            {
               this.m_mcStagePage.filters = null;
            }
         }
      }
      
      public function addOrUpdateIcon(param1:AbsIconData, param2:int = 1, param3:Boolean = true) : void
      {
         if(!param1)
         {
            this.removeIcon();
            return;
         }
         this.m_enabled = param3;
         if(param2 == 8)
         {
            param1.icon = "icon_" + param1.id + "_circle";
         }
         else if(Boolean(param1.icon) && param1.icon.indexOf("_circle") > -1)
         {
            param1.icon = "icon_" + param1.id;
         }
         if(Boolean(this.m_icon))
         {
            this.m_icon.update(param1);
         }
         else
         {
            this.m_icon = FactoryIcon.getIconClassByType(param1,TipControl.getInstance(),param2);
            this.m_icon.orgParent = this.m_iconHolder;
            this.m_icon.parentMoveAccept = this.parentMoveAccept;
            this.m_icon.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
            this.m_icon.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDownHandler);
            if(this.m_funDoubleClcik != null)
            {
               this.m_icon.addEventListener(MouseEvent.DOUBLE_CLICK,this.onMouseDoubleClickHandler);
            }
         }
         this.m_icon.toIndex = this.gridID;
         this.m_icon.orgIndex = this.gridID;
         this.m_icon.tipType = this.m_tipType;
         if(!this.m_icon.parent)
         {
            this.m_iconHolder.addChild(this.m_icon);
         }
      }
      
      public function StopQualityMovie() : void
      {
         if(Boolean(this.m_icon))
         {
            this.m_icon.StopQualityMovie();
         }
      }
      
      private function onMouseDoubleClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(this.m_funDoubleClcik != null)
         {
            ConnectLog.getInstance().writeLog(" m_funClcik " + this.m_gridID);
            _loc2_ = 0;
            if(Boolean(this.m_icon) && Boolean(this.m_icon.absIconData))
            {
               _loc2_ = int(this.m_icon.absIconData.id);
               this.m_specID = int((this.m_icon.absIconData as PropFitData).specId);
            }
            this.m_funDoubleClcik(this.m_gridID,this.m_specID,_loc2_);
         }
      }
      
      private function onMouseDownHandler(param1:MouseEvent) : void
      {
         this.m_isDraging = StaticModule.mouseControl.isMouseDragingSomeThing();
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         ConnectLog.getInstance().writeLog(" on mouse clickHandler ");
         if(this.m_isDraging)
         {
            ConnectLog.getInstance().writeLog(" return 111 ");
            return;
         }
         if(param1.shiftKey)
         {
            dispatchEvent(new Event("SHIFT_CLICK"));
            ConnectLog.getInstance().writeLog(" return 222 ");
            return;
         }
         if(this.m_moveable == false)
         {
            ConnectLog.getInstance().writeLog(" return 333 ");
            return;
         }
         if(!this.m_icon && this.m_icon.moveable == false)
         {
            ConnectLog.getInstance().writeLog(" return 444 ");
            return;
         }
         ConnectLog.getInstance().writeLog("55555 ");
         if(this.m_icon is IconPackage)
         {
            StaticModule.mouseControl.onMouseDown(this.m_icon as IMInteractive);
            StaticModule.mouseControl.onMouseMove(this.m_icon as IMInteractive);
            param1.stopImmediatePropagation();
            if(LoadingConf.g_isMobile)
            {
               _loc2_ = DateManage.getInstance().getTime().time;
               ConnectLog.getInstance().writeLog("_clickTime2 =  " + _loc2_);
               ConnectLog.getInstance().writeLog("m_lastClickTime =  " + this.m_lastClickTime);
               if(_loc2_ - this.m_lastClickTime < 1000)
               {
                  IconPackage(this.m_icon).doubleClickUse();
                  ConnectLog.getInstance().writeLog("double click ");
               }
               this.m_lastClickTime = _loc2_;
            }
         }
         if(this.m_funClcik != null)
         {
            ConnectLog.getInstance().writeLog(" m_funClcik " + this.m_gridID);
            _loc3_ = 0;
            if(Boolean(this.m_icon) && Boolean(this.m_icon.absIconData))
            {
               _loc3_ = int(this.m_icon.absIconData.id);
            }
            this.m_funClcik(this.m_gridID,_loc3_);
         }
      }
      
      private function onIconMove(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(this.m_icon is IconPackage)
         {
            StaticModule.mouseControl.onMouseMove(this.m_icon as IMInteractive);
         }
         removeEventListener(MouseEvent.MOUSE_MOVE,this.onIconMove);
      }
      
      public function removeIcon() : void
      {
         if(Boolean(this.m_icon) && Boolean(this.m_icon.parent))
         {
            this.m_iconHolder.removeChild(this.m_icon);
            this.m_iconHolder.filters = null;
         }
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
      
      public function setSelectEffect() : void
      {
         this.m_isSelect = true;
         if(Boolean(this.m_selectEffect))
         {
            this.m_selectEffect.visible = true;
         }
      }
      
      public function setUnSelectEffect() : void
      {
         this.m_isSelect = false;
         if(Boolean(this.m_selectEffect))
         {
            this.m_selectEffect.visible = false;
         }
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
      
      public function set addGrey(param1:Boolean) : void
      {
         if(this.m_addGrey == param1)
         {
            return;
         }
         this.m_addGrey = param1;
         if(this.m_addGrey)
         {
            this.m_grid.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            this.m_grid.filters = [];
         }
      }
      
      public function set tipEnabled(param1:Boolean) : void
      {
         if(this.m_tipEnabled == param1)
         {
            return;
         }
         this.m_tipEnabled = param1;
         if(this.m_tipEnabled)
         {
            this.m_grid.mouseChildren = true;
            this.m_grid.mouseEnabled = true;
         }
         else
         {
            this.m_grid.mouseChildren = false;
            this.m_grid.mouseEnabled = false;
         }
      }
      
      public function get enabled() : Boolean
      {
         return this.m_enabled;
      }
      
      public function get addGrey() : Boolean
      {
         return this.m_addGrey;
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
      
      public function set buttonMode(param1:Boolean) : void
      {
         this.m_grid.buttonMode = param1;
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
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      public function get funClcik() : Function
      {
         return this.m_funClcik;
      }
      
      public function set funClcik(param1:Function) : void
      {
         this.m_funClcik = param1;
      }
      
      public function get funDoubleClcik() : Function
      {
         return this.m_funDoubleClcik;
      }
      
      public function set funDoubleClcik(param1:Function) : void
      {
         this.m_funDoubleClcik = param1;
      }
      
      public function addOrUpdateIconByPropId(param1:int) : void
      {
         var _loc2_:PropBaseData = GameData.g_propList.getProp(param1);
         this.addOrUpdateIcon(_loc2_);
      }
      
      public function addOrUpdateIconByIdAndNum(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc4_:PropBaseData = GameData.g_propList.getProp(param1);
         _loc4_.curHeapNum = param2;
         if(!param3)
         {
            _loc4_.quality = param3;
         }
         this.addOrUpdateIcon(_loc4_);
      }
      
      public function addOrUpdateIconByNormalId(param1:Array) : void
      {
         var _loc2_:PropBaseData = null;
         if(Boolean(param1))
         {
            _loc2_ = GameData.g_propList.getProp(param1[0]);
            _loc2_.curHeapNum = param1[1];
            if(Boolean(param1[2]))
            {
               if(param1[2] == 20)
               {
                  _loc2_.quality = 6;
               }
               else if(param1[2] == 5 && _loc2_.ItemKind2 == DefineIk.IK2_MENTAL_METHOD)
               {
                  _loc2_.quality = 5;
                  _loc2_.mentalMethodEntryList = [param1[3],param1[4]];
                  _loc2_.specId = "reward_" + _loc2_.itemId;
               }
               else if(param1[2] == 1)
               {
                  _loc2_.quality = 4;
               }
               else if(param1[2] == 0.98)
               {
                  _loc2_.quality = 3;
               }
            }
            this.addOrUpdateIcon(_loc2_);
         }
         else
         {
            this.addOrUpdateIcon(null);
         }
      }
      
      public function render(param1:int) : void
      {
         if(Boolean(this.m_icon))
         {
            this.m_icon.refresh(param1);
         }
      }
      
      public function get Icon() : AbsIconMove
      {
         return this.m_icon;
      }
   }
}

