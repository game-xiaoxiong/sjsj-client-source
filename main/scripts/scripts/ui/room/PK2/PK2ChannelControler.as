package ui.room.PK2
{
   import control.room.RoomControl;
   import event.LocalEvent;
   import flash.display.MovieClip;
   
   public class PK2ChannelControler implements IChannelControler
   {
      
      private static var g_pk2ChannelArr:Array;
      
      public static const CHANNEL_ARR:Array = [0,6,7,8,9,23,24,25,29,30,31,50,51];
      
      private var m_channelVec:Vector.<IChannel>;
      
      private var m_channel:int = -1;
      
      public function PK2ChannelControler(param1:MovieClip)
      {
         super();
         initName(param1);
      }
      
      private static function getChannelByRoomType(param1:int) : int
      {
         var _loc2_:int = 0;
         if(!g_pk2ChannelArr)
         {
            g_pk2ChannelArr = [];
            _loc2_ = 0;
            while(_loc2_ < CHANNEL_ARR.length)
            {
               g_pk2ChannelArr[CHANNEL_ARR[_loc2_]] = _loc2_;
               _loc2_++;
            }
         }
         return g_pk2ChannelArr[param1];
      }
      
      public static function getPKChannel(param1:int) : int
      {
         return CHANNEL_ARR[param1];
      }
      
      public static function checkIsPK2Room(param1:int) : Boolean
      {
         var _loc2_:int = getChannelByRoomType(param1);
         if(_loc2_ > 0)
         {
            return true;
         }
         return false;
      }
      
      private function initName(param1:MovieClip) : void
      {
         var _loc2_:int = 0;
         m_channelVec = new Vector.<IChannel>();
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_channelVec.push(new PK2ChannelNormal(param1,_loc2_ + 1));
            _loc2_++;
         }
         m_channelVec.push(new PK2ChannelCompete(param1,4));
         for each(var _loc3_:IChannel in m_channelVec)
         {
            _loc3_.addEventListener("CHANGE_CHANNEL",onChangeChannel);
         }
      }
      
      public function onChangeChannel(param1:LocalEvent) : void
      {
         var _loc3_:int = (param1.target as IChannel).myChannel;
         var _loc2_:int = int(CHANNEL_ARR[_loc3_]);
         RoomControl.getInstance().setRoomType(_loc2_);
      }
      
      private function checkCanSwitch() : void
      {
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

