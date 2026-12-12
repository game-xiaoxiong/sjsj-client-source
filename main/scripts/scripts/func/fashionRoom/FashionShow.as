package func.fashionRoom
{
   import cfg.Global;
   import control.HintTextControl;
   import control.data.DataEquipmentControl;
   import control.mouse.IMIMovePanel;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.AbsIconMove;
   import control.mouse.icon.IconPackage;
   import data.GameData;
   import data.LogOnData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.goods.Send;
   import render.role.PlayerFashion;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_absGrid;
   import utils.DataUtils;
   import utils.FCopyObj;
   
   public class FashionShow extends F_displayPlugin implements IMIMovePanel
   {
      
      public static var s_instance:FashionShow;
      
      private var m_mainView:MovieClip;
      
      private var m_items:Vector.<F_absGrid>;
      
      private var m_fashion:PlayerFashion;
      
      private var m_playerData:PlayerData;
      
      private var m_lastFashionStr:String;
      
      public function FashionShow(param1:MovieClip)
      {
         super(param1);
         m_mainView = param1;
         m_playerData = FCopyObj.clone(GameData.me) as PlayerData;
         initUI();
         s_instance = this;
      }
      
      public function get playerData() : PlayerData
      {
         return m_playerData;
      }
      
      private function initUI() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:int = 0;
         m_items = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 8)
         {
            _loc2_ = new F_absGrid(_loc1_,m_mainView["fla_mcEquipmentSlot" + _loc1_] as MovieClip);
            m_items.push(_loc2_);
            _loc2_.parentMoveAccept = this;
            _loc2_.addEventListener("doubleClick",onTakeOffFit);
            _loc1_++;
         }
         addEventListener("mouseDown",onPanelMouseDown);
         m_fashion = new PlayerFashion();
         m_fashion.setNationIconVisible(false);
         m_fashion.setGodCampIconVisible(false);
         m_fashion.reset(m_playerData);
         (m_mainView["fla_mcPlayerHolder"] as MovieClip).addChild(m_fashion);
         m_lastFashionStr = m_playerData.getFashionStr(LogOnData.userName);
         Global.g_LocalEvents.addEventListener("PLAYER_SEX_CHANGED",onPlayerSexChanged);
      }
      
      private function onPlayerSexChanged(param1:LocalEvent) : void
      {
         if(m_fashion)
         {
            m_playerData = FCopyObj.clone(GameData.me) as PlayerData;
            m_fashion.reset(m_playerData);
         }
      }
      
      public function getFashionCells() : Array
      {
         return this.m_fashion.getFashionCells();
      }
      
      public function refresh() : void
      {
         var _loc7_:F_absGrid = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc6_:PropBaseData = null;
         var _loc1_:Number = NaN;
         for each(_loc7_ in m_items)
         {
            _loc2_ = int(_loc7_.gridID);
            _loc3_ = FashionDataControl.getInstance().getEquipedItem(_loc2_ - 1);
            _loc5_ = DataEquipmentControl.getInstance().getPropByItemId(_loc3_);
            _loc6_ = GameData.g_propList.getProp(_loc3_);
            if(_loc5_)
            {
               _loc1_ = Number(_loc5_.limitTimeStamp);
               _loc6_.limitTimeStamp = _loc1_;
            }
            if(_loc6_)
            {
               _loc6_.father = 1;
            }
            _loc7_.addOrUpdateIcon(_loc6_,6);
         }
         m_playerData.suitHeadId = FashionDataControl.getInstance().getEquipedItem(0);
         m_playerData.suiteFace = FashionDataControl.getInstance().getEquipedItem(1);
         m_playerData.suitSoulId = FashionDataControl.getInstance().getEquipedItem(2);
         m_playerData.suiteTrousers = FashionDataControl.getInstance().getEquipedItem(3);
         m_playerData.suitBackId = FashionDataControl.getInstance().getEquipedItem(4);
         m_playerData.suitWeaponId = FashionDataControl.getInstance().getEquipedItem(5);
         m_playerData.suiteShoes = FashionDataControl.getInstance().getEquipedItem(6);
         m_playerData.suiteBackground = FashionDataControl.getInstance().getEquipedItem(7);
         var _loc4_:String = m_playerData.getFashionStr(LogOnData.userName);
         if(_loc4_ != m_lastFashionStr)
         {
            m_lastFashionStr = _loc4_;
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("FASHION_CHANGED"));
         }
      }
      
      private function onPanelMouseDown(param1:MouseEvent) : void
      {
         MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc4_:IconPackage = null;
         var _loc2_:AbsIconMove = param1 as AbsIconMove;
         var _loc6_:int = int(_loc2_.toIndex);
         var _loc5_:int = int(_loc2_.orgIndex);
         var _loc3_:PropBaseData = _loc2_.absIconData as PropBaseData;
         if(_loc2_)
         {
            _loc2_.moveable = true;
         }
         if(param1.parentMoveAccept is FashionBag)
         {
            _loc4_ = _loc2_ as IconPackage;
            if(!_loc4_)
            {
               return;
            }
            if(DataUtils.isSuitProp(_loc3_))
            {
               _loc4_.parentType = 5;
               _loc4_.doubleClickUse();
               return;
            }
         }
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
         var _loc4_:* = null;
         var _loc2_:AbsIconMove = param1 as AbsIconMove;
         var _loc6_:int = int(_loc2_.toIndex);
         var _loc5_:int = int(_loc2_.orgIndex);
         var _loc3_:PropBaseData = _loc2_.absIconData as PropBaseData;
         if(FashionDataControl.getInstance().getEmptyStationCount() < 1)
         {
            HintTextControl.getInstance().showMsgById(805);
         }
         else
         {
            Send.takeoffFit(_loc3_.ItemKind2,0);
         }
      }
      
      private function onTakeOffFit(param1:MouseEvent) : void
      {
         var _loc4_:AbsIconMove = null;
         var _loc2_:PropBaseData = null;
         param1.stopPropagation();
         var _loc3_:F_absGrid = param1.target as F_absGrid;
         if(_loc3_)
         {
            _loc4_ = _loc3_.getGridIcon();
            if(_loc4_)
            {
               _loc2_ = _loc4_.absIconData as PropBaseData;
               if(FashionDataControl.getInstance().getEmptyStationCount() < 1)
               {
                  HintTextControl.getInstance().showMsgById(805);
               }
               else
               {
                  Send.takeoffFit(_loc2_.ItemKind2,0);
               }
            }
         }
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
      }
      
      public function set enabled(param1:Boolean) : void
      {
      }
      
      public function get enabled() : Boolean
      {
         return true;
      }
      
      public function takeOffFit(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc4_:F_absGrid = null;
         var _loc5_:AbsIconMove = null;
         var _loc2_:PropBaseData = null;
         _loc3_ = 1;
         while(_loc3_ <= 8)
         {
            _loc4_ = m_items[_loc3_ - 1];
            if(_loc4_)
            {
               _loc5_ = _loc4_.getGridIcon();
               if(_loc5_)
               {
                  _loc2_ = _loc5_.absIconData as PropBaseData;
                  if(_loc2_.specId == param1)
                  {
                     if(FashionDataControl.getInstance().getEmptyStationCount() < 1)
                     {
                        HintTextControl.getInstance().showMsgById(805);
                     }
                     else
                     {
                        Send.takeoffFit(_loc2_.ItemKind2,0);
                     }
                     return;
                  }
               }
            }
            _loc3_++;
         }
      }
   }
}

