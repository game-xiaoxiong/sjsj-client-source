package ui.room.pk3
{
   import control.compete.CompeteChannelData;
   import control.compete.CompeteChannelDataControl;
   import control.room.RoomControl;
   import flash.display.MovieClip;
   import ui.room.PK2.AbsChannel;
   
   public class PK3ChannelNormal extends AbsChannel
   {
      
      public function PK3ChannelNormal(param1:MovieClip, param2:int)
      {
         super();
         this.myChannel = param2;
      }
      
      public static function checkIsOpen() : Boolean
      {
         var _loc1_:CompeteChannelData = CompeteChannelDataControl.getInstance().getChannelData(PK3ChannelControler.CHANNEL_ARR[1]);
         if(_loc1_)
         {
            return _loc1_.checkIsOpen();
         }
         return false;
      }
      
      public static function checkIsPk3Compete() : Boolean
      {
         return RoomControl.getInstance().stateData.roomType == PK3ChannelControler.CHANNEL_ARR[1];
      }
   }
}

