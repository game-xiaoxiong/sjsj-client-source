package risk.chat
{
   import data.DataChatMsg;
   import data.GameData;
   import data.PlatformAuthData;
   import data.PlayerData;
   import data.ServerList;
   import risk.common.RiskCommonRequest;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.HashMap;
   import utils.ReportLogUtils;
   
   public class RiskChatRequest
   {
      
      public function RiskChatRequest()
      {
         super();
      }
      
      public static function send(param1:DataChatMsg, param2:PlayerData, param3:Function, param4:Function) : void
      {
         var otherInfo:String;
         var fnError:Function;
         var url:String;
         var arr:Array;
         var chatMsg:DataChatMsg = param1;
         var otherPlayerData:PlayerData = param2;
         var fnCallBack:Function = param3;
         var failCallback:Function = param4;
         var map:HashMap = new HashMap();
         var channelId:int = int(chatMsg.channelId);
         var sendChannelId:int = channelId;
         switch(channelId)
         {
            case 0:
               sendChannelId = 0;
               break;
            case 1:
               sendChannelId = 4;
               break;
            case 2:
            case 13:
               sendChannelId = 5;
               break;
            case 12:
               sendChannelId = 2;
               break;
            case 14:
               sendChannelId = 3;
         }
         map.put("chat_content",chatMsg.msgStr);
         map.put("chat_type",1);
         map.put("chat_channel",sendChannelId);
         map.put("content",chatMsg.msgStr);
         map.put("sender_uid",PlatformAuthData.uid + "");
         map.put("sender_rid",GameData.g_id);
         map.put("sender_name",GameData.me.name);
         map.put("sender_level",GameData.me.level);
         map.put("sender_vip_level",GameData.me.vipLevel);
         otherInfo = "";
         if(otherPlayerData)
         {
            map.put("receiver_uid",otherPlayerData.account);
            map.put("receiver_rid",otherPlayerData.id);
            map.put("receiver_name",otherPlayerData.name);
            map.put("receiver_level",otherPlayerData.level);
            map.put("receiver_vip_level",otherPlayerData.vipLevel);
            otherInfo = otherInfo + "receiver_uid-" + otherPlayerData.account + ",receiver_rid-" + otherPlayerData.name + ",receiver_name-" + otherPlayerData.name;
         }
         fnError = function():void
         {
            PromptControl.getInstance().showGamePrompt(PromptControl.getInstance().getErrorData(1,0,""),"您的聊天语句存在着违规词，消息发送失败！");
            if(Boolean(failCallback))
            {
               failCallback();
            }
         };
         url = "http://api.catearsgame.com/game/chat/response";
         RiskCommonRequest.getInstance().request(url,map,fnCallBack,fnError);
         arr = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "chat_content":chatMsg.msgStr,
            "chat_channel":sendChannelId,
            "otherInfo":otherInfo
         });
         ReportLogUtils.send(arr,"chatInfo");
      }
   }
}

