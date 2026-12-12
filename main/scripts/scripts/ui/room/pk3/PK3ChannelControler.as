package ui.room.pk3
{
   import control.room.RoomControl;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import ui.room.PK2.IChannel;
   import ui.room.PK2.IChannelControler;
   
   public class PK3ChannelControler implements IChannelControler
   {
      
      private static var g_pk3ChannelArr:Array;
      
      public static const CHANNEL_ARR:Array = [0,15,26,27,28,32,33,34,35,36,37,38,39,40,41,42,43];
      
      private var m_channelVec:Vector.<IChannel>;
      
      private var m_channel:int = -1;
      
      public function PK3ChannelControler(param1:MovieClip)
      {
         super();
         initName(param1);
      }
      
      private static function getChannelByRoomType(param1:int) : int
      {
         var _loc2_:int = 0;
         if(!g_pk3ChannelArr)
         {
            g_pk3ChannelArr = [];
            _loc2_ = 0;
            while(_loc2_ < CHANNEL_ARR.length)
            {
               g_pk3ChannelArr[CHANNEL_ARR[_loc2_]] = _loc2_;
               _loc2_++;
            }
         }
         return g_pk3ChannelArr[param1];
      }
      
      public static function checkIsPK3Room(param1:int) : Boolean
      {
         if(getChannelByRoomType(param1) > 0)
         {
            return true;
         }
         return false;
      }
      
      public static function getPKChannel(param1:int) : int
      {
         return CHANNEL_ARR[param1];
      }
      
      private function initName(param1:MovieClip) : void
      {
         m_channelVec = new Vector.<IChannel>();
         m_channelVec.push(new PK3ChannelNormal(param1,1));
         for each(var _loc2_:IChannel in m_channelVec)
         {
            _loc2_.addEventListener("CHANGE_CHANNEL",onChangeChannel);
         }
      }
      
      private function onChangeChannel(param1:LocalEvent) : void
      {
         var _loc3_:int = (param1.target as IChannel).myChannel;
         var _loc2_:int = int(CHANNEL_ARR[_loc3_]);
         RoomControl.getInstance().setRoomType(_loc2_);
      }
      
      public function update() : void
      {
         for each(var _loc1_:IChannel in m_channelVec)
         {
            _loc1_.update();
         }
         this.updateChannel();
      }
      
      private function updateChannel() : void
      {
         var _loc1_:int = RoomControl.getInstance().stateData.roomType;
         var _loc2_:int = getChannelByRoomType(_loc1_);
         this.channel = _loc2_;
      }
      
      public function set channel(param1:int) : void
      {
         for each(var _loc2_:IChannel in m_channelVec)
         {
            _loc2_.toChannel(param1);
         }
      }
      
      public function get channel() : int
      {
         return m_channel;
      }
   }
}

