package ui.room.hunterSoul
{
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.GameData;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.desperatePass.DesperatePassControl;
   import newFunc.teamHall.TeamHallControl;
   import ui.prompt.PromptControl;
   import ui.room.RoomData;
   import ui.room.RoomPanel;
   import ui.room.quickBuy.PassRoomQuickBuy;
   import uiComponent.text.F_label;
   
   public class HunterSoulRoomPanel extends RoomPanel
   {
      
      private var m_textPassName:F_label;
      
      private var m_textMode:F_label;
      
      private var m_textRoomId:F_label;
      
      private var m_hunterData:HunterData;
      
      private var m_quickBuy:PassRoomQuickBuy;
      
      public function HunterSoulRoomPanel(param1:MovieClip)
      {
         super(param1,3);
      }
      
      override protected function initName() : void
      {
         super.initName();
         this.m_textPassName = new F_label(m_mainView["fla_textPassName"] as TextField);
         this.m_textMode = new F_label(m_mainView["fla_textMode"] as TextField);
         this.m_textRoomId = new F_label(m_mainView["fla_textRoomId"] as TextField);
         this.m_quickBuy = new PassRoomQuickBuy();
         m_quickBuy.x = 807;
         m_quickBuy.y = 79;
         this.m_mainView.addChildAt(m_quickBuy,1);
      }
      
      override protected function resetRoomData() : void
      {
         var _loc1_:HunterData = null;
         super.resetRoomData();
         if(!RoomControl.getInstance().isInRoom && RoomControl.getInstance().nowIsInRoom)
         {
            return;
         }
         if(TeamHallControl.getInstance().checkInTeamHallPanel() || DesperatePassControl.getInstance().checkInDesperatePassPanel())
         {
            return;
         }
         var _loc3_:RoomData = RoomControl.getInstance().stateData.roomData;
         this.m_textRoomId.text = _loc3_.name;
         this.m_textMode.text = "战魂殿";
         var _loc4_:int = RoomControl.getInstance().showSoulId;
         if(_loc4_ == 0)
         {
            _loc1_ = HunterDataModel.getInstance().getHunterDataByPassId(_loc3_.type);
            _loc4_ = int(_loc1_.itemId);
         }
         m_hunterData = HunterDataModel.getInstance().getHunterDataBySoulId(_loc4_);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(_loc4_);
         m_textPassName.text = _loc2_.name;
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(param1.panelType == 6)
         {
            return true;
         }
         return false;
      }
      
      override public function onGetReady(param1:MouseEvent) : void
      {
         if(!this.canEnterRoom())
         {
            return;
         }
         super.onGetReady(param1);
      }
      
      override public function onStartGame(param1:MouseEvent) : void
      {
         if(!this.canEnterRoom())
         {
            return;
         }
         RoomControl.getInstance().requestEnterPass(RoomControl.getInstance().stateData.roomType);
      }
      
      private function canEnterRoom() : Boolean
      {
         var _loc1_:int = int(m_hunterData.passID);
         var _loc2_:PassData = GameData.g_passKeyBox.getValue(_loc1_);
         if(GameData.me.level < _loc2_.lvS)
         {
            PromptControl.getInstance().autoDestroyText("你需要一个" + _loc2_.lvS + "级的武魂");
            return false;
         }
         return true;
      }
      
      override public function show() : void
      {
         super.show();
         this.m_quickBuy.addInit();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.m_quickBuy.removeInit();
      }
   }
}

