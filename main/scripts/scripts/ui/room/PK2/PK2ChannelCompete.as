package ui.room.PK2
{
   import control.compete.CompeteChannelData;
   import control.compete.CompeteChannelDataControl;
   import control.room.RoomControl;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_buttonWithTip;
   
   public class PK2ChannelCompete extends AbsChannel
   {
      
      private var m_btnLevel:F_buttonWithTip;
      
      private var m_mcAdvertisement:MovieClip;
      
      public function PK2ChannelCompete(param1:MovieClip, param2:int)
      {
         super();
         this.myChannel = param2;
         m_btnLevel = new F_buttonWithTip(param1["fla_btnJueDouWang"]);
         m_mcAdvertisement = param1["fla_mcAdvertisement" + param2];
         m_btnLevel.addEventListener("click",onClick);
         var _loc3_:int = int(PK2ChannelControler.CHANNEL_ARR[param2]);
         var _loc4_:String = CompeteChannelDataControl.getInstance().getChannelInfo(_loc3_);
         m_btnLevel.tipContent = _loc4_;
      }
      
      public static function checkIsOpen() : Boolean
      {
         var _loc1_:CompeteChannelData = CompeteChannelDataControl.getInstance().getChannelData(PK2ChannelControler.CHANNEL_ARR[4]);
         if(_loc1_)
         {
            return _loc1_.checkIsOpen();
         }
         return false;
      }
      
      public static function checkIsPk2Compete() : Boolean
      {
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         if(_loc1_ == PK2ChannelControler.CHANNEL_ARR[4])
         {
            return true;
         }
         if((CompeteChannelDataControl.ALL_COMPETE_CHANNEL[2] as Array).indexOf(_loc1_) != -1)
         {
            return true;
         }
         return false;
      }
      
      override protected function channelClose() : void
      {
         m_btnLevel.selected = false;
         m_mcAdvertisement.visible = false;
      }
      
      override protected function channelOpen() : void
      {
         m_btnLevel.selected = true;
         m_mcAdvertisement.visible = true;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.dispatchEvent(new LocalEvent("CHANGE_CHANNEL"));
      }
      
      override public function update() : void
      {
      }
   }
}

