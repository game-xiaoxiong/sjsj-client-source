package ui.soul.godSelected
{
   import control.data.DataWeaponGhostControl;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.WeaponGhostData;
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.godSelected.GodSelectedControl;
   import ui.godcatch.CatchGodData;
   import ui.godcatch.GodCatchControl;
   import ui.prompt.PromptControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class WeaponGhostHole extends F_displayPlugin implements IMIMoveAccept
   {
      
      private static const HOLE_OPEN_LEVEL:Array = [60,70,80,90,100];
      
      private var m_grid:F_absGrid;
      
      private var m_mcLock:F_itemTip;
      
      private var m_isLock:Boolean = true;
      
      private var m_txtName:F_label;
      
      private var m_txtLevel:F_label;
      
      private var m_btnLevelUp:F_button;
      
      private var m_btnDelete:F_button;
      
      private var m_mcQiHunAttrType:MovieClip;
      
      private var m_btnDeleteBaseY:Number;
      
      private var m_mcOpList:MovieClip;
      
      private var canShowLvUp:Boolean = true;
      
      private var m_attrType:int;
      
      private var m_enabled:Boolean;
      
      public function WeaponGhostHole(param1:MovieClip, param2:int)
      {
         super(param1);
         initUI(param2);
      }
      
      public function set tipContent(param1:String) : void
      {
         if(m_mcLock != null)
         {
            m_mcLock.tipContent = param1;
         }
      }
      
      public function set isLock(param1:Boolean) : void
      {
         if(m_mcLock != null)
         {
            m_mcLock.visible = param1;
         }
         m_displayObject.filters = param1 ? ColorTool.FILTER_GREY_COLOR : [];
         m_isLock = param1;
      }
      
      public function get isLock() : Boolean
      {
         return m_isLock;
      }
      
      public function set ghostName(param1:String) : void
      {
         m_txtName.htmlText = param1;
      }
      
      public function set ghostLevel(param1:String) : void
      {
         m_txtLevel.htmlText = param1;
      }
      
      public function setAttrType(param1:int) : void
      {
         m_attrType = param1;
         if(m_mcQiHunAttrType == null)
         {
            return;
         }
         if(param1 == 1 || param1 == 2)
         {
            m_mcQiHunAttrType.gotoAndStop(param1);
            m_mcQiHunAttrType.visible = true;
         }
         else
         {
            m_mcQiHunAttrType.visible = false;
         }
      }
      
      public function get grid() : F_absGrid
      {
         return m_grid;
      }
      
      private function initUI(param1:int) : void
      {
         m_grid = new F_absGrid(param1,m_displayObject["fla_mcIcon"] as MovieClip);
         m_grid.parentMoveAccept = this;
         m_grid.addEventListener("mouseDown",onMouseUpHandler);
         if(m_displayObject["fla_mcLock"])
         {
            m_mcLock = new F_itemTip(m_displayObject["fla_mcLock"]);
         }
         if(m_displayObject["fla_mcAttrType"])
         {
            m_mcQiHunAttrType = m_displayObject["fla_mcAttrType"] as MovieClip;
            m_mcQiHunAttrType.gotoAndStop(1);
            m_mcQiHunAttrType.visible = false;
            m_mcQiHunAttrType.mouseEnabled = false;
         }
         m_mcOpList = m_displayObject["fla_OpList"] as MovieClip;
         m_mcOpList.visible = false;
         m_txtLevel = new F_label(m_displayObject["fla_txtLevel"]);
         m_txtName = new F_label(m_displayObject["fla_txtName"]);
         m_btnLevelUp = new F_button(m_mcOpList["fla_btnLevelUp"]);
         m_btnDelete = new F_button(m_mcOpList["fla_btnDelete"]);
         m_btnDelete.addEventListener("click",onResolve);
         m_btnLevelUp.addEventListener("click",onLevelUp);
         m_displayObject.addEventListener("mouseOver",onMouseOver);
         m_displayObject.addEventListener("mouseOut",onMouseOut);
         m_btnDeleteBaseY = m_btnDelete.y;
      }
      
      private function onMouseUpHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(param1.target is IMInteractive)
         {
            MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
         }
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc4_:Array = null;
         var _loc5_:WeaponGhostData = null;
         var _loc9_:WeaponGhostData = null;
         var _loc6_:int = 0;
         var _loc2_:CatchGodData = null;
         trace("accept");
         if(param1.parentMoveAccept is WeaponGhostBag)
         {
            _loc7_ = int(param1.orgIndex);
            _loc3_ = int(param1.toIndex);
            _loc8_ = SoulModel.getInstance().curShowSoul ? SoulModel.getInstance().curShowSoul.ball : null;
            _loc2_ = GodCatchControl.instance.getCatchGodDataBySoulId(_loc8_.itemId);
            if(_loc2_ && _loc2_.IsOpen != 1)
            {
               PromptControl.getInstance().autoDestroyText("武魂器魂未回归，不可操作");
               return;
            }
            _loc4_ = _loc8_ && _loc8_.weaponGhost && _loc3_ < _loc8_.weaponGhost.length ? _loc8_.weaponGhost[_loc3_] : null;
            _loc5_ = DataWeaponGhostControl.getInstance().getProp(_loc7_);
            if(_loc8_ && _loc3_ > 0 && _loc3_ <= HOLE_OPEN_LEVEL.length && _loc8_.soulBallLv < int(HOLE_OPEN_LEVEL[_loc3_ - 1]))
            {
               PromptControl.getInstance().autoDestroyText("武魂" + HOLE_OPEN_LEVEL[_loc3_ - 1] + "级解锁");
               return;
            }
            _loc6_ = m_attrType;
            if(_loc6_ == 0 && _loc4_)
            {
               _loc9_ = GameData.g_weaponGhostList.getProp(int(_loc4_[0]));
               if(_loc9_)
               {
                  _loc6_ = int(_loc9_.attr);
               }
            }
            if(_loc6_ == 1 && _loc5_ && _loc5_.attr != 1)
            {
               PromptControl.getInstance().autoDestroyText("只能装备攻击类型的器魂");
               return;
            }
            if(_loc6_ == 2 && _loc5_ && _loc5_.attr != 2)
            {
               PromptControl.getInstance().autoDestroyText("只能装备防御类型的器魂");
               return;
            }
            if(_loc4_)
            {
               if(isOperationLocked())
               {
                  return;
               }
               if(_loc5_ && _loc5_.soulId == 0)
               {
                  GodSelectedControl.getInstance().openSwapTongYongPanel(_loc7_,_loc3_);
               }
               else
               {
                  GodSelectedControl.getInstance().openGoldSelectSoulSwapPanel(_loc7_,_loc3_);
               }
            }
            else
            {
               if(isOperationLocked())
               {
                  return;
               }
               if(_loc5_ && _loc5_.soulId == 0)
               {
                  GodSelectedControl.getInstance().openSwapTongYongPanel(_loc7_,_loc3_);
               }
               else
               {
                  GodSelectedControl.getInstance().equipItem(_loc7_,_loc3_);
               }
            }
         }
         else if(param1.parentMoveAccept is WeaponGhostHole)
         {
            _loc7_ = int(param1.orgIndex);
            _loc3_ = int(param1.toIndex);
            if(isOperationLocked())
            {
               return;
            }
            GodSelectedControl.getInstance().swapEquipItem(_loc7_,_loc3_);
         }
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
         trace("doubleAccept");
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
         trace("pickup");
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
         trace("pickupfinish");
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
         trace("throwAway");
      }
      
      public function get enabled() : Boolean
      {
         return m_enabled;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         m_enabled = param1;
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(!canShowLvUp)
         {
            return;
         }
         trace("m_btnLevelUp.visible ",m_btnLevelUp.visible);
         this.m_mcOpList.visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_mcOpList.visible = false;
      }
      
      public function isShowLevelUp(param1:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         if(param1)
         {
            if(isOperationLocked())
            {
               m_btnLevelUp.enabled = false;
               m_btnDelete.enabled = false;
               m_mcOpList.visible = false;
               canShowLvUp = false;
               return;
            }
            canShowLvUp = true;
            m_btnLevelUp.visible = true;
            _loc3_ = int(m_grid.gridID);
            _loc5_ = SoulModel.getInstance().curShowSoul.ball;
            _loc2_ = _loc5_.weaponGhost[_loc3_];
            if(_loc2_)
            {
               _loc4_ = DataWeaponGhostControl.getInstance().getGhostNumById(_loc2_[0],_loc2_[1]);
               if(_loc2_[2] < 10 && _loc4_ > 0)
               {
                  m_btnLevelUp.enabled = true;
                  m_btnDelete.enabled = true;
                  return;
               }
            }
            m_btnLevelUp.enabled = false;
            m_btnDelete.enabled = true;
         }
         else
         {
            m_btnLevelUp.enabled = false;
            m_btnDelete.enabled = false;
            canShowLvUp = false;
         }
      }
      
      private function onLevelUp(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         if(isOperationLocked())
         {
            return;
         }
         var _loc5_:PropBaseData = SoulModel.getInstance().curShowSoul.ball;
         var _loc3_:int = int(m_grid.gridID);
         var _loc2_:Array = _loc5_.weaponGhost[_loc3_];
         if(_loc2_)
         {
            _loc4_ = DataWeaponGhostControl.getInstance().getPropByIdExcpet(0,_loc2_[0],_loc2_[1]);
            GodSelectedControl.getInstance().openGoldSelectSoulLvUpPanel(_loc4_,_loc3_);
         }
      }
      
      private function onResolve(param1:MouseEvent) : void
      {
         if(isOperationLocked())
         {
            return;
         }
         GodSelectedControl.getInstance().unEquipItem(m_grid.gridID);
      }
      
      private function isOperationLocked() : Boolean
      {
         var _loc1_:CatchGodData = null;
         var _loc2_:PropBaseData = SoulModel.getInstance().curShowSoul ? SoulModel.getInstance().curShowSoul.ball : null;
         if(!_loc2_)
         {
            return false;
         }
         _loc1_ = GodCatchControl.instance.getCatchGodDataBySoulId(_loc2_.itemId);
         if(!_loc1_ || _loc1_.IsOpen == 1)
         {
            return false;
         }
         return hasWeaponGhostData(_loc2_.weaponGhost);
      }
      
      private function hasWeaponGhostData(param1:Array) : Boolean
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         if(!param1)
         {
            return false;
         }
         _loc3_ = 1;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            if(_loc2_ && _loc2_.length > 0)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
   }
}

