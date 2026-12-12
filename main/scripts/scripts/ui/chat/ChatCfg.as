package ui.chat
{
   import cfg.*;
   
   public final class ChatCfg
   {
      
      public static const MAX_HISTORY_INPUT:int = 200;
      
      public static const MAX_GOODS:int = 3;
      
      public static const MAX_FACES:int = 5;
      
      public static const CHAT_GOODS_MAX_NUM:int = 4;
      
      public static const CHAT_KEY:String = ":";
      
      public static const DEFULT_INPUT_STR:String = "请输入聊天内容…";
      
      public static const MAX_CHARS_SUOSA:int = 58;
      
      public static const MAX_CHARS_PRIVATE:int = 58;
      
      public static const CHAT_SPACE:String = " ";
      
      public static const COLOR_ME:String = "#ffff00";
      
      public static const ID_WORLD:uint = 0;
      
      public static const BTN_WORLD:String = "综合";
      
      public static const TIME_WORLD:uint = 3000;
      
      public static const ID_NEAR:uint = 1;
      
      public static const BTN_NEAR:String = "当前";
      
      public static const TIME_NEAR:uint = 3000;
      
      public static const ID_MEETING:uint = 2;
      
      public static const BTN_MEETING:String = "家族";
      
      public static const TIME_MEETING:uint = 1000;
      
      public static const ID_GROUP:uint = 3;
      
      public static const BTN_GROUP:String = "队伍";
      
      public static const TIME_GROUP:uint = 3000;
      
      public static const ID_TEAM:uint = 4;
      
      public static const BTN_TEAM:String = "组队";
      
      public static const TIME_TEAM:uint = 3000;
      
      public static const ID_SYSTEM:uint = 5;
      
      public static const ID_PRIVATE:uint = 6;
      
      public static const TIME_PRIVATE:uint = 1000;
      
      public static const ID_SCROLL:uint = 8;
      
      public static const NAME_SCROLL:String = "";
      
      public static const ID_SUONA:uint = 9;
      
      public static const BTN_SUONA:String = "喇叭";
      
      public static const TIME_SUONA:uint = 1000;
      
      public static const ID_PROTEM:uint = 11;
      
      public static const BTN_PROTEM:String = "提示";
      
      public static const ID_NATION:uint = 13;
      
      public static const BTN_NATION:String = "国家";
      
      public static const TIME_NATION:uint = 3000;
      
      public static const ID_GODCAMP:uint = 12;
      
      public static const BTN_GODCAMP:String = "军营";
      
      public static const TIME_GODCAMP:uint = 1000;
      
      public static const ID_FRIEND:uint = 14;
      
      public static const BTN_FRIEND:String = "好友";
      
      public static const TIME_FRIEND:uint = 1000;
      
      public static var noTalk:int = 0;
      
      public static var HCOLOR_WORLD:String = "#ffff00";
      
      public static var HCOLOR_PLAYER_WORLD:String = "#b0f8f8";
      
      public static var HCOLOR_TEAM:String = "#01fd7f";
      
      public static var HCOLOR_PLAYER_TEAM:String = "#b0f8f8";
      
      public static var HCOLOR_GODCAMP:String = "#00ffe4";
      
      public static var HCOLOR_PLAYER_GODCAMP:String = "#ffffff";
      
      public static var HCOLOR_MEETING:String = "#00ffff";
      
      public static var HCOLOR_PLAYER_MEETING:String = "#b0f8f8";
      
      public static var HCOLOR_SYSTEM:String = "#990000";
      
      public static var HCOLOR_PLAYER_SYSTEM:String = "#b0f8f8";
      
      public static var HCOLOR_PRIVATE:String = "#ff8040";
      
      public static var HCOLOR_PLAYER_PRIVATE:String = "#b0f8f8";
      
      public static var HCOLOR_NEAR:String = "#ffffff";
      
      public static var HCOLOR_PLAYER_NEAR:String = "#b0f8f8";
      
      public static var HCOLOR_SCROLL:String = "#cccc00";
      
      public static var HCOLOR_PLAYER_SCROLL:String = "#b0f8f8";
      
      public static var HCOLOR_SUONA:String = "#ffee00";
      
      public static var HCOLOR_PLAYER_SUONA:String = "#b0f8f8";
      
      public static var HCOLOR_PROTEM:String = "#FFFFFF";
      
      public static var HCOLOR_PLAYER_PROTEM:String = "#b0f8f8";
      
      public static var HCOLOR_LEGEND:String = "#FF8000";
      
      public static var HCOLOR_PLAYER_LEGEND:String = "#28FF28";
      
      public static var HCOLOR_FRIEND:String = "#33ccff";
      
      public static const CHANNAL_NAME:Array = ["【综合】","【当前】","【家族】","【队伍】","【组队】","【系统】","【密语】","【同级】","","","【传闻】","【提示】","【神军营】","【国家】","【好友】"];
      
      public function ChatCfg()
      {
         super();
      }
      
      public static function initChatColor() : void
      {
         var _loc1_:* = Global.g_ResourcesManager.getResXML("fontSet");
         if(_loc1_ == null)
         {
            return;
         }
         HCOLOR_WORLD = _loc1_.item.(@id == "10").@channel;
         HCOLOR_PLAYER_WORLD = _loc1_.item.(@id == "10").@playname;
         HCOLOR_TEAM = _loc1_.item.(@id == "11").@channel;
         HCOLOR_PLAYER_TEAM = _loc1_.item.(@id == "11").@playname;
         HCOLOR_MEETING = _loc1_.item.(@id == "12").@channel;
         HCOLOR_PLAYER_MEETING = _loc1_.item.(@id == "12").@playname;
         HCOLOR_SYSTEM = _loc1_.item.(@id == "13").@channel;
         HCOLOR_PLAYER_SYSTEM = _loc1_.item.(@id == "13").@playname;
         HCOLOR_PRIVATE = _loc1_.item.(@id == "14").@channel;
         HCOLOR_PLAYER_PRIVATE = _loc1_.item.(@id == "14").@playname;
         HCOLOR_NEAR = _loc1_.item.(@id == "15").@channel;
         HCOLOR_PLAYER_NEAR = _loc1_.item.(@id == "15").@playname;
         HCOLOR_SCROLL = _loc1_.item.(@id == "17").@channel;
         HCOLOR_PLAYER_SCROLL = _loc1_.item.(@id == "17").@playname;
         HCOLOR_SUONA = _loc1_.item.(@id == "18").@channel;
         HCOLOR_PLAYER_SUONA = _loc1_.item.(@id == "18").@playname;
         HCOLOR_PROTEM = _loc1_.item.(@id == "20").@channel;
         HCOLOR_PLAYER_PROTEM = _loc1_.item.(@id == "20").@playname;
      }
   }
}

