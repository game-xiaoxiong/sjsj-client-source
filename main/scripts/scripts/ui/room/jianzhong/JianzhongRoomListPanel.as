package ui.room.jianzhong
{
   import cfg.Global;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import ui.room.RoomEvent;
   import ui.room.RoomListPanel;
   import uiComponent.grid.F_absGrid;
   
   public class JianzhongRoomListPanel extends RoomListPanel
   {
      
      private var m_rewardGridVec:Vector.<F_absGrid>;
      
      private var m_soulItemVec:Vector.<JianzhongSoulItem> = new Vector.<JianzhongSoulItem>();
      
      private var m_mcReward:MovieClip;
      
      public function JianzhongRoomListPanel(param1:MovieClip)
      {
         super(param1,"JianzhongRoomRes_Mainview_Mc",["JianzhongRoomRes"]);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.layer = 7;
         this.move(290,0);
         this.exclusiveType = 2;
         moveable = false;
      }
      
      override protected function initName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         Global.g_LocalEvents.addEventListener("SOUL_LIST_CHANGED",onChangeSoul);
         Global.g_LocalEvents.addEventListener("WEAPON_SOUL_CHANGE",onChangeWeaponSoul);
         m_pageSize = 6;
         m_roomItemType = 3;
         super.initName();
         m_rewardGridVec = new Vector.<F_absGrid>();
         m_soulItemVec = new Vector.<JianzhongSoulItem>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_soulItemVec.push(new JianzhongSoulItem(m_mainView["fla_mcSoul" + _loc1_],this,_loc1_));
            _loc1_++;
         }
         _loc2_ = 1;
         while(_loc2_ <= 8)
         {
            m_rewardGridVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc2_]));
            _loc2_++;
         }
         m_mcReward = m_mainView["fla_mcReward"];
         m_mcReward.gotoAndStop(2);
      }
      
      private function onChangeWeaponSoul(param1:Event) : void
      {
         resetData();
      }
      
      private function onChangeSoul(param1:LocalEvent) : void
      {
         resetData();
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(RoomControl.getInstance().checkCurrentType() == 13)
         {
            return true;
         }
         return false;
      }
      
      override protected function onQuickEnterRoom(param1:MouseEvent, param2:Boolean = true) : void
      {
         if(!canEnterRoom())
         {
            return;
         }
         super.onQuickEnterRoom(param1);
      }
      
      private function canEnterRoom() : Boolean
      {
         if(!RoomControl.getInstance().checkLevelEnough(730002))
         {
            return false;
         }
         if(!AdventureMapContorl.getInstance().checkActivityOpen(730002))
         {
            PromptControl.getInstance().autoDestroyText("剑冢还未开启");
            return false;
         }
         return true;
      }
      
      override protected function requestCreateRoom() : void
      {
         RoomControl.getInstance().requestCreatRoom(RoomControl.getInstance().stateData.roomType,GameData.me.name + "的队伍","");
      }
      
      override public function onCreatRoom(param1:MouseEvent, param2:Boolean = true) : void
      {
         if(!canEnterRoom())
         {
            return;
         }
         super.onCreatRoom(param1);
      }
      
      override public function onRoomClick(param1:RoomEvent, param2:Boolean = true) : void
      {
         if(!canEnterRoom())
         {
            return;
         }
         super.onRoomClick(param1);
      }
      
      override protected function resetData() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(!this.m_loadCompleted || !this.isPopUp)
         {
            return;
         }
         super.resetData();
         _loc2_ = 0;
         while(_loc2_ < m_soulItemVec.length)
         {
            m_soulItemVec[_loc2_].readyToUpdate();
            _loc2_++;
         }
         var _loc1_:AdventureData = AdventureModel.getInstance().getDataById(730002);
         _loc3_ = 0;
         while(_loc3_ < m_rewardGridVec.length)
         {
            if(_loc3_ < _loc1_.itemList.length)
            {
               m_rewardGridVec[_loc3_].addOrUpdateIconByPropId(_loc1_.itemList[_loc3_]);
            }
            _loc3_++;
         }
      }
   }
}

