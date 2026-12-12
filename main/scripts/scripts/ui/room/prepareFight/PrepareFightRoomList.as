package ui.room.prepareFight
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.specialPass.Send;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import ui.room.RoomEvent;
   import ui.room.RoomListPanel;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class PrepareFightRoomList extends RoomListPanel
   {
      
      private const REWARD_LIST:Array = [0,5,12255];
      
      private var m_txtFloor:F_label;
      
      private var m_txtMonsterDamage:F_label;
      
      private var m_txtBossDamage:F_label;
      
      private var m_txtCombo:F_label;
      
      private var m_txtHurt:F_label;
      
      private var m_soulAvatar:ResetBitmap;
      
      public function PrepareFightRoomList(param1:MovieClip)
      {
         super(param1,"Fla_PrepareFightRoomList_Mc",["PrepareFightRoomRes"]);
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
         var _loc3_:F_absGrid = null;
         var _loc2_:PropBaseData = null;
         m_pageSize = 6;
         m_roomItemType = 3;
         super.initName();
         m_txtFloor = new F_label(m_mainView["fla_txtFloor"] as TextField);
         m_txtMonsterDamage = new F_label(m_mainView["fla_txtMonsterDamage"] as TextField);
         m_txtBossDamage = new F_label(m_mainView["fla_txtBossDamage"] as TextField);
         m_txtCombo = new F_label(m_mainView["fla_txtCombo"] as TextField);
         m_txtHurt = new F_label(m_mainView["fla_txtHurt"] as TextField);
         m_txtFloor.bold = true;
         m_txtMonsterDamage.bold = true;
         m_txtBossDamage.bold = true;
         m_txtCombo.bold = true;
         m_txtHurt.bold = true;
         m_soulAvatar = new ResetBitmap();
         (m_mainView["fla_mcSoulHolder"] as MovieClip).addChild(m_soulAvatar);
         m_soulAvatar.getBitmapDataByStr(DataSoulAvatarControl.getInstance().getBattleAvatar(10032));
         _loc1_ = 0;
         while(_loc1_ < REWARD_LIST.length)
         {
            _loc3_ = new F_absGrid(_loc1_,m_mainView["fla_mcItem" + (_loc1_ + 1)] as MovieClip);
            _loc2_ = GameData.g_propList.getProp(REWARD_LIST[_loc1_]);
            _loc3_.addOrUpdateIcon(_loc2_);
            _loc1_++;
         }
         Send.requestPrepareFightInfo();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         super.closeBtn_clickHandler(param1);
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(RoomControl.getInstance().checkCurrentType() == 7)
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
         if(!RoomControl.getInstance().checkLevelEnough(710001))
         {
            return false;
         }
         if(!AdventureMapContorl.getInstance().checkActivityOpen(710001))
         {
            PromptControl.getInstance().autoDestroyText("秣马厉兵还未开启");
            return false;
         }
         return true;
      }
      
      override protected function resetData() : void
      {
         if(!this.m_loadCompleted || !this.isPopUp)
         {
            return;
         }
         super.resetData();
         var _loc1_:Array = PrepareFightControl.getInstance().scoreInfo;
         m_txtFloor.text = _loc1_[2] == null ? "暂无记录" : int(_loc1_[2]).toString();
         m_txtMonsterDamage.text = _loc1_[2] == null ? "暂无记录" : int(_loc1_[3]).toString();
         m_txtBossDamage.text = _loc1_[2] == null ? "暂无记录" : int(_loc1_[4]).toString();
         m_txtCombo.text = _loc1_[2] == null ? "暂无记录" : int(_loc1_[5]).toString();
         m_txtHurt.text = _loc1_[2] == null ? "暂无记录" : int(_loc1_[6]).toString();
      }
   }
}

