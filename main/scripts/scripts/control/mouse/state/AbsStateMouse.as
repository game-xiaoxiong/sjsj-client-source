package control.mouse.state
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.buff.BuffControl;
   import control.buff.client.focus.BuffMouseIsDragging;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveAcceptGrid;
   import control.mouse.IMIMoveClick;
   import control.mouse.IMIMoveDoubleClick;
   import control.mouse.IMIMoveDownUp;
   import control.mouse.IMIMovePanel;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.IStateMouse;
   import control.mouse.icon.IconPackage;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import func.fashionRoom.FashionRoomControl;
   import ui.backpack.BackpackControl;
   import ui.mainUI.MainUIContorl;
   import utils.DisplayTool;
   
   public class AbsStateMouse extends EventDispatcher implements IStateMouse
   {
      
      private static var draggingBuff:BuffMouseIsDragging = new BuffMouseIsDragging();
      
      protected var m_mouseContainer:DisplayObjectContainer;
      
      protected var m_currentMIMoveDownUp:IMIMoveDownUp;
      
      protected var m_currentMIMoveClick:IMIMoveClick;
      
      protected var m_currentMIMoveDownUpClick:IMIMoveClick;
      
      protected var m_currentMIMoveDownItem:DisplayObject;
      
      public function AbsStateMouse(param1:DisplayObjectContainer)
      {
         super();
         this.m_mouseContainer = param1;
      }
      
      public function onMouseDown(param1:IMInteractive) : void
      {
         var _loc2_:IconPackage = null;
         var _loc4_:PropBaseData = null;
         var _loc3_:Boolean = true;
         if(LoadingConf.g_isMobile && param1)
         {
            _loc3_ = false;
            _loc2_ = param1 as IconPackage;
            if(_loc2_ && _loc2_.absIconData)
            {
               _loc4_ = GameData.g_propList.getProp(_loc2_.absIconData.id);
               if(_loc4_)
               {
                  if(_loc4_.ItemKind1 == 1 && _loc4_.ItemKind2 == 16)
                  {
                     _loc3_ = MainUIContorl.getInstance().getEmptySlot() > 0 || BackpackControl.getInstance().checkSellViewPop();
                  }
                  else
                  {
                     _loc3_ = BackpackControl.getInstance().checkSellViewPop() || FashionRoomControl.getInstance().getIsOpen();
                  }
               }
            }
         }
         if(!_loc3_)
         {
            return;
         }
         if(param1 is IMIMoveDownUp)
         {
            if(this.m_currentMIMoveClick)
            {
               this.onMouseClick(null);
            }
            this.m_currentMIMoveDownUp = param1 as IMIMoveDownUp;
            if(this.m_currentMIMoveDownUp.moveable == false)
            {
               this.m_currentMIMoveDownUp = null;
               return;
            }
            this.m_currentMIMoveDownItem = this.m_currentMIMoveDownUp.moveProxy;
            this.m_currentMIMoveDownItem.x = this.m_currentMIMoveDownUp.offsetX;
            this.m_currentMIMoveDownItem.y = this.m_currentMIMoveDownUp.offsetY;
            this.m_mouseContainer.addChild(this.m_currentMIMoveDownItem);
            this.m_currentMIMoveDownItem = null;
            Global.g_SceneManager.mouseEnabled = false;
            Global.g_SceneManager.mouseChildren = false;
            BuffControl.getInstance().addClientBuff(draggingBuff,GameData.g_id);
         }
         if(param1 is IMIMoveClick)
         {
            this.m_currentMIMoveDownUpClick = param1 as IMIMoveClick;
            if(this.m_currentMIMoveDownUpClick.moveable == false)
            {
               this.m_currentMIMoveDownUpClick = null;
               return;
            }
            this.m_currentMIMoveDownItem = this.m_currentMIMoveDownUpClick.moveProxy;
            this.m_currentMIMoveDownItem.x = this.m_currentMIMoveDownUpClick.offsetX;
            this.m_currentMIMoveDownItem.y = this.m_currentMIMoveDownUpClick.offsetY;
            if(!(this.m_currentMIMoveDownUpClick is IMIMoveDoubleClick))
            {
               this.m_mouseContainer.addChild(this.m_currentMIMoveDownItem);
               this.m_currentMIMoveDownItem = null;
            }
            if(this.m_currentMIMoveDownUpClick.parentMoveAccept)
            {
               this.m_currentMIMoveDownUpClick.parentMoveAccept.onPickUp(this.m_currentMIMoveDownUpClick);
            }
            this.m_currentMIMoveDownUpClick.moveable = false;
         }
      }
      
      public function onMouseUp(param1:IMInteractive) : void
      {
         var _loc2_:IMIMoveAccept = null;
         if(param1 == null)
         {
            if(this.m_currentMIMoveDownUp)
            {
               this.m_currentMIMoveDownUp.self.x = this.m_currentMIMoveDownUp.offsetX + this.m_mouseContainer.x;
               this.m_currentMIMoveDownUp.self.y = this.m_currentMIMoveDownUp.offsetY + this.m_mouseContainer.y;
               if(this.m_currentMIMoveDownUp.self.x < 0)
               {
                  this.m_currentMIMoveDownUp.self.x = 0;
               }
               else if(this.m_currentMIMoveDownUp.self.x > 1000 - this.m_currentMIMoveDownUp.self.width)
               {
                  this.m_currentMIMoveDownUp.self.x = 1000 - this.m_currentMIMoveDownUp.self.width;
               }
               if(this.m_currentMIMoveDownUp.self.y < 0)
               {
                  this.m_currentMIMoveDownUp.self.y = 0;
               }
               else if(this.m_currentMIMoveDownUp.self.y > 560 - this.m_currentMIMoveDownUp.self.height)
               {
                  this.m_currentMIMoveDownUp.self.y = 560 - this.m_currentMIMoveDownUp.self.height;
               }
               DisplayTool.removeAllChildren(this.m_mouseContainer);
               this.m_currentMIMoveDownUp.orgParent.addChild(this.m_currentMIMoveDownUp.self);
               this.m_currentMIMoveDownUp = null;
               Global.g_SceneManager.mouseEnabled = true;
               Global.g_SceneManager.mouseChildren = true;
               BuffControl.getInstance().removeBuff(GameData.g_id,draggingBuff.id);
            }
            if(this.m_currentMIMoveDownUpClick)
            {
               this.m_currentMIMoveDownUpClick.moveable = true;
               DisplayTool.removeAllChildren(this.m_mouseContainer);
               if(this.m_currentMIMoveDownUpClick.parentMoveAccept)
               {
                  this.m_currentMIMoveDownItem = null;
                  DisplayTool.removeAllChildren(this.m_mouseContainer);
                  this.m_currentMIMoveDownUpClick.parentMoveAccept.onThrowAway(this.m_currentMIMoveDownUpClick);
               }
               this.m_currentMIMoveDownUpClick = null;
            }
         }
         if(param1)
         {
            if(param1 is IMIMoveAcceptGrid)
            {
               if(this.m_currentMIMoveDownUpClick)
               {
                  _loc2_ = (param1 as IMIMoveAcceptGrid).parentMoveAccept;
                  this.m_currentMIMoveDownUpClick.toIndex = (param1 as IMIMoveAcceptGrid).gridID;
                  this.m_currentMIMoveDownUpClick.moveable = true;
                  if(_loc2_)
                  {
                     _loc2_.accept(this.m_currentMIMoveDownUpClick);
                  }
               }
            }
            else if(param1 is IMIMoveClick)
            {
               if(this.m_currentMIMoveDownUpClick)
               {
                  _loc2_ = (param1 as IMIMoveClick).parentMoveAccept;
                  this.m_currentMIMoveDownUpClick.toIndex = (param1 as IMIMoveClick).orgIndex;
                  this.m_currentMIMoveDownUpClick.moveable = true;
                  if(_loc2_)
                  {
                     _loc2_.accept(this.m_currentMIMoveDownUpClick);
                  }
               }
            }
            else if(param1 is IMIMovePanel)
            {
               if(this.m_currentMIMoveDownUpClick)
               {
                  this.m_currentMIMoveDownUpClick.moveable = true;
                  (param1 as IMIMovePanel).accept(this.m_currentMIMoveDownUpClick);
               }
            }
            else
            {
               trace("not support type.");
               if(this.m_currentMIMoveDownUpClick)
               {
                  this.m_currentMIMoveDownUpClick.moveable = true;
               }
            }
            this.m_currentMIMoveDownUpClick = null;
            this.m_currentMIMoveDownItem = null;
            DisplayTool.removeAllChildren(this.m_mouseContainer);
         }
         if(this.m_currentMIMoveDownItem)
         {
            trace("m_currentMIMoveDownItem not null.");
            this.m_currentMIMoveDownItem = null;
            DisplayTool.removeAllChildren(this.m_mouseContainer);
         }
      }
      
      public function onMouseMove(param1:IMInteractive) : void
      {
         if(this.m_currentMIMoveDownItem)
         {
            this.m_mouseContainer.addChild(this.m_currentMIMoveDownItem);
         }
      }
      
      public function onMouseClick(param1:IMInteractive) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:IMIMoveAccept = null;
         if(param1)
         {
            if(param1.enabled == false)
            {
               return;
            }
         }
         if(m_currentMIMoveClick == null)
         {
            if(param1 is IMIMoveClick)
            {
               m_currentMIMoveClick = param1 as IMIMoveClick;
               if(m_currentMIMoveClick.moveable == false)
               {
                  m_currentMIMoveClick = null;
                  return;
               }
               _loc2_ = m_currentMIMoveClick.moveProxy;
               _loc2_.x = m_currentMIMoveClick.offsetX;
               _loc2_.y = m_currentMIMoveClick.offsetY;
               if(m_currentMIMoveClick.parentMoveAccept)
               {
                  m_currentMIMoveClick.parentMoveAccept.onPickUp(m_currentMIMoveClick);
               }
               m_mouseContainer.addChild(_loc2_);
               m_currentMIMoveClick.moveable = false;
            }
         }
         else
         {
            if(param1 == null)
            {
               m_currentMIMoveClick.moveable = true;
               DisplayTool.removeAllChildren(m_mouseContainer);
               if(m_currentMIMoveClick.parentMoveAccept)
               {
                  m_currentMIMoveClick.parentMoveAccept.onThrowAway(m_currentMIMoveClick);
               }
               m_currentMIMoveClick = null;
               return;
            }
            if(param1.enabled == false)
            {
               return;
            }
            if(param1 is IMIMoveAccept)
            {
               _loc3_ = param1 as IMIMoveAccept;
            }
            else if(param1 is IMIMoveClick)
            {
               _loc3_ = (param1 as IMIMoveClick).parentMoveAccept;
               if((param1 as IMIMoveClick).moveable)
               {
                  m_currentMIMoveClick.toIndex = (param1 as IMIMoveClick).toIndex;
               }
            }
            m_currentMIMoveClick.moveable = true;
            if(_loc3_)
            {
               _loc3_.accept(m_currentMIMoveClick);
            }
            if(m_currentMIMoveClick.parentMoveAccept)
            {
               m_currentMIMoveClick.parentMoveAccept.onPickUpFinish(m_currentMIMoveClick);
            }
            DisplayTool.removeAllChildren(m_mouseContainer);
            m_currentMIMoveClick = null;
         }
      }
      
      public function onMouseDoubleClick(param1:IMInteractive) : void
      {
         if(this.m_currentMIMoveClick && this.m_currentMIMoveClick.parentMoveAccept)
         {
            this.m_currentMIMoveClick.parentMoveAccept.onDoubleAccept(param1 as IMIMoveable);
         }
      }
      
      public function isDragingSomeThing() : Boolean
      {
         return this.m_mouseContainer.numChildren > 0;
      }
      
      public function getDragingTing() : IMInteractive
      {
         if(this.isDragingSomeThing())
         {
            return this.m_currentMIMoveDownUpClick;
         }
         return null;
      }
      
      public function enter() : void
      {
      }
      
      public function exit() : void
      {
         if(this.m_currentMIMoveClick)
         {
            this.m_currentMIMoveClick.moveable = true;
         }
         this.m_currentMIMoveClick = null;
         DisplayTool.removeAllChildren(this.m_mouseContainer);
         dispatchEvent(new Event("complete"));
      }
   }
}

