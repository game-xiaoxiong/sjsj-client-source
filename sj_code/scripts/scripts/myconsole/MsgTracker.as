package myconsole
{
   import com.junkbyte.console.Cc;
   import net.protocol.Msg;
   
   public class MsgTracker
   {
      
      private static var m_kInstance:MsgTracker;
      
      private static const MSG_CACHE_SIZE:uint = 1000;
      
      private static var m_mapMsgCache:Object = {};
      
      private static var m_uiMsgCounter:uint = 0;
      
      private static var m_fnFliter:Function = null;
      
      public function MsgTracker(param1:Nothing)
      {
         super();
      }
      
      public static function GetInstance() : MsgTracker
      {
         return m_kInstance || (m_kInstance = new MsgTracker(new Nothing()));
      }
      
      private static function CacheMsg(param1:Object) : void
      {
         m_mapMsgCache[++m_uiMsgCounter % MSG_CACHE_SIZE] = param1;
      }
      
      public static function OnSendMessage(param1:int, param2:*) : void
      {
         TraceMsg("接收消息",Msg.MSG_MAP[param1],param2);
      }
      
      public static function OnSendNetObj(param1:uint) : void
      {
         TraceMsg("发送消息: ",Msg.MSG_MAP[param1]," ",param1.toString(16));
      }
      
      public static function TraceMsg(param1:String, ... rest) : void
      {
         switch(rest.length)
         {
            case 1:
               Cc.infoch(param1,rest[0]);
               break;
            case 2:
               Cc.infoch(param1,rest[0],rest[1]);
               break;
            case 3:
               Cc.infoch(param1,rest[0],rest[1],rest[2]);
               break;
            case 4:
               Cc.infoch(param1,rest[0],rest[1],rest[2],rest[3]);
         }
         CacheMsg(rest[0]);
      }
      
      public function Init() : void
      {
         this.SetupFilter();
      }
      
      private function AddSendHooks() : void
      {
      }
      
      private function SetupFilter() : void
      {
         m_fnFliter = this.DefaultFilter;
      }
      
      private function DefaultFilter(param1:String) : Boolean
      {
         switch(param1)
         {
            case "NET_SOCKET_RAW_DATA":
            case "NET_SOCKET_DATA":
            case "imsg_KEY_UP":
            case "imsg_KEY_DOWN":
            case "imsg_ON_FRAME":
            case "imsg_ON_FRAME_EX":
            case "imsg_ON_UPDATE_POS":
            case "imsg_ON_NET_SYNC_UPDATE":
            case "imsg_UPDATE_VIEW_POS":
            case "imsg_MONS_ANI_MOVEEND":
            case "game_common.net_msg.MsgPingPackage":
            case "game_common.net_msg.MsgPongPackage":
            case "game_common.net_msg.MsgUpdateNetObj":
            case "game_common.net_msg.MsgPlayerMove":
            case "":
               return true;
            default:
               return false;
         }
      }
   }
}

class Nothing
{
   
   public function Nothing()
   {
      super();
   }
}
