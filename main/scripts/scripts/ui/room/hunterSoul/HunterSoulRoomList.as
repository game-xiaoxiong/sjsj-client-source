package ui.room.hunterSoul
{
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.GameData;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import data.passData.PassData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.mallActivity.MallMainViewControl;
   import module.ModuleManager;
   import module.StaticModule;
   import ui.prompt.PromptControl;
   import ui.room.RoomEvent;
   import ui.room.RoomListPanel;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   
   public class HunterSoulRoomList extends RoomListPanel
   {
      
      private const ITEM_NUN:int = 10;
      
      private var m_rewardItems:Array;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_btnAttend:SimpleButton;
      
      public function HunterSoulRoomList(param1:MovieClip)
      {
         super(param1,"Fla_HunterRoomList_Mc",["HunterRoomRes"]);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.layer = 7;
         this.move(290,0);
         moveable = false;
      }
      
      override protected function initName() : void
      {
         var _loc2_:int = 0;
         m_pageSize = 6;
         m_roomItemType = 3;
         super.initName();
         m_soulAvatar = new ResetBitmap();
         var _loc1_:MovieClip = m_mainView["fla_mcAvatarHolder"] as MovieClip;
         _loc1_.addChild(m_soulAvatar);
         m_rewardItems = [];
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            m_rewardItems.push(new F_absGrid(_loc2_,m_mainView["fla_mcItem" + _loc2_]));
            _loc2_++;
         }
         m_btnAttend = m_mainView["fla_btnAttendActivity"] as SimpleButton;
         this.pushMovingObject(m_btnAttend);
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(RoomControl.getInstance().checkCurrentType() == 6)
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
      
      private function canEnterRoom() : Boolean
      {
         var _loc2_:int = RoomControl.getInstance().showSoulId;
         var _loc1_:HunterData = HunterDataModel.getInstance().getHunterDataBySoulId(_loc2_);
         var _loc3_:PassData = GameData.g_passKeyBox.getValue(_loc1_.passID);
         if(GameData.me.level < _loc3_.lvS)
         {
            PromptControl.getInstance().autoDestroyText("你需要一个" + _loc3_.lvS + "级的武魂");
            return false;
         }
         return true;
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         super.closeBtn_clickHandler(param1);
         HunterDataModel.getInstance().selectedPalaceID = 0;
         ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
      }
      
      override protected function resetData() : void
      {
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         if(!this.m_loadCompleted || !this.isPopUp)
         {
            return;
         }
         super.resetData();
         var _loc4_:int = RoomControl.getInstance().showSoulId;
         var _loc5_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc4_);
         if(_loc5_)
         {
            m_soulAvatar.getBitmapDataByStr(_loc5_.avatarLarge);
         }
         else
         {
            m_soulAvatar.bitmapData = null;
         }
         var _loc2_:HunterData = HunterDataModel.getInstance().getHunterDataBySoulId(_loc4_);
         if(_loc2_)
         {
            _loc1_ = CommonUtils.readRewardTypeFromXML(_loc2_.rewardRule);
            _loc3_ = 0;
            while(_loc3_ < 10)
            {
               (m_rewardItems[_loc3_] as F_absGrid).addOrUpdateIcon(_loc1_[_loc3_]);
               _loc3_++;
            }
         }
      }
      
      override public function show() : void
      {
         super.show();
         if(m_loadCompleted)
         {
            m_btnAttend.addEventListener("click",onAttendActivity);
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         if(m_loadCompleted)
         {
            m_btnAttend.removeEventListener("click",onAttendActivity);
         }
      }
      
      override public function update() : void
      {
         super.update();
         if(m_loadCompleted)
         {
            m_btnAttend.addEventListener("click",onAttendActivity);
         }
      }
      
      private function onAttendActivity(param1:MouseEvent) : void
      {
         super.closeBtn_clickHandler(null);
         MallMainViewControl.getInstance().openMallMainView(true);
      }
   }
}

