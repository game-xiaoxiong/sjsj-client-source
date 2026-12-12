package ui.chat
{
   import cfg.staticCFG;
   import control.ClientDebugMessageControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.RoleData;
   import data.propData.PropBaseData;
   import flash.text.TextField;
   
   public final class ChatUtils
   {
      
      private static const FACE_NUM:uint = 16;
      
      private static var temptf:TextField;
      
      public function ChatUtils()
      {
         super();
      }
      
      public static function analysisMsg(param1:String, param2:String = "000000") : String
      {
         var _loc3_:String = param1.replace(/#NJK0[1-9]/g,"<font size=\'27\' color=\'" + param2 + "\'>﹒</font>");
         return _loc3_.replace(/#NJK1[0-6]/g,"<font size=\'27\' color=\'" + param2 + "\'>﹒</font>");
      }
      
      public static function getPrefixStr(param1:DataChatMsg) : String
      {
         var _loc2_:String = "";
         if(param1.shareId == 0)
         {
            switch(int(param1.channelId))
            {
               case 0:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_WORLD,ChatCfg.HCOLOR_PLAYER_WORLD,false);
                  break;
               case 1:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_NEAR,ChatCfg.HCOLOR_PLAYER_NEAR,false);
                  break;
               case 2:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_MEETING,ChatCfg.HCOLOR_PLAYER_MEETING,false);
                  break;
               case 3:
               case 4:
               case 13:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_TEAM,ChatCfg.HCOLOR_PLAYER_TEAM,false);
                  break;
               case 9:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_SUONA,ChatCfg.HCOLOR_PLAYER_SUONA,false);
                  break;
               case 12:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_GODCAMP,ChatCfg.HCOLOR_PLAYER_GODCAMP,false);
                  break;
               case 14:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_FRIEND,ChatCfg.HCOLOR_PLAYER_NEAR,false);
            }
         }
         else
         {
            switch(int(param1.shareId))
            {
               case 0:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_WORLD,ChatCfg.HCOLOR_PLAYER_WORLD,true);
                  break;
               case 1:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_NEAR,ChatCfg.HCOLOR_PLAYER_NEAR,true);
                  break;
               case 2:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_MEETING,ChatCfg.HCOLOR_PLAYER_MEETING,true);
                  break;
               case 3:
               case 4:
               case 13:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_TEAM,ChatCfg.HCOLOR_PLAYER_TEAM,true);
                  break;
               case 5:
                  _loc2_ = onSystem(param1);
                  break;
               case 6:
                  _loc2_ = onPrivate(param1);
                  break;
               case 10:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_LEGEND,ChatCfg.HCOLOR_PLAYER_LEGEND,true);
                  break;
               case 11:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_SUONA,ChatCfg.HCOLOR_PLAYER_SUONA,true);
                  break;
               case 12:
                  _loc2_ = onChannelNameHand(param1,ChatCfg.HCOLOR_GODCAMP,ChatCfg.HCOLOR_PLAYER_GODCAMP,true);
            }
         }
         return _loc2_;
      }
      
      public static function getPlayerLink(param1:DataChatMsg) : String
      {
         var _loc2_:String = "<a href=\"event:" + (param1.playerID + "," + param1.playerName) + "\">";
         var _loc3_:String = "</a>";
         var _loc4_:String = "[" + param1.playerName + "]";
         return _loc2_ + _loc4_ + _loc3_;
      }
      
      public static function onChannelNameHand(param1:DataChatMsg, param2:String, param3:String, param4:Boolean) : String
      {
         var _loc6_:String = null;
         var _loc7_:String = "<a href=\"event:" + (param1.playerID + "," + param1.playerName) + "\">";
         var _loc9_:String = "</a>";
         var _loc5_:String = "<font color=\'" + param2 + "\'>";
         if(GameData.g_id == param1.playerID)
         {
            _loc6_ = "<font color=\'#ffff00\'>";
         }
         else
         {
            _loc6_ = "<font color=\'" + param3 + "\'>";
         }
         var _loc8_:String = "</font>";
         if(param1.showName)
         {
            if(param4 == false)
            {
               return _loc5_ + ChatCfg.CHANNAL_NAME[param1.channelId] + _loc8_ + " " + (_loc6_ + _loc7_ + "[" + param1.playerName + "]" + _loc9_) + " " + _loc8_ + _loc5_;
            }
            if(param1.shareId == 11)
            {
               return _loc8_ + _loc5_;
            }
            return _loc5_ + ChatCfg.CHANNAL_NAME[param1.shareId] + _loc8_ + " " + (_loc6_ + _loc7_ + "[" + param1.playerName + "]" + _loc9_) + " " + _loc8_ + _loc5_;
         }
         if(param4 == false)
         {
            return _loc5_ + ChatCfg.CHANNAL_NAME[param1.channelId] + _loc8_ + " " + " " + _loc8_ + _loc5_;
         }
         if(param1.shareId == 11)
         {
            return _loc8_ + _loc5_;
         }
         return _loc5_ + ChatCfg.CHANNAL_NAME[param1.shareId] + _loc8_ + " " + " " + _loc8_ + _loc5_;
      }
      
      public static function onPrivate(param1:DataChatMsg) : String
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc4_:String = null;
         if(param1.destPlayerID != GameData.me.id)
         {
            _loc2_ = param1.destPlayerID + "," + param1.destPlayerName;
            _loc3_ = "<a href=\"event:" + _loc2_ + "\">";
            _loc7_ = "</a>";
            _loc8_ = "<font color=\'" + ChatCfg.HCOLOR_PRIVATE + "\'>";
            _loc5_ = "</font>";
            _loc6_ = "<font color=\'" + ChatCfg.HCOLOR_PLAYER_PRIVATE + "\'>";
            _loc4_ = "</font>";
            return _loc8_ + ChatCfg.CHANNAL_NAME[param1.shareId] + "您对" + _loc5_ + _loc3_ + " " + _loc6_ + "[" + param1.destPlayerName + "]" + _loc4_ + _loc7_ + "说" + " " + _loc8_ + ":";
         }
         _loc2_ = param1.playerID + "," + param1.playerName;
         _loc3_ = "<a href=\"event:" + _loc2_ + "\">";
         _loc7_ = "</a>";
         _loc8_ = "<font color=\'" + ChatCfg.HCOLOR_PRIVATE + "\'>";
         _loc5_ = "</font>";
         _loc6_ = "<font color=\'" + ChatCfg.HCOLOR_PLAYER_PRIVATE + "\'>";
         _loc4_ = "</font>";
         return _loc8_ + ChatCfg.CHANNAL_NAME[param1.shareId] + _loc5_ + _loc3_ + " " + _loc6_ + "[" + param1.playerName + "]" + _loc4_ + _loc7_ + " " + _loc8_ + "对您说" + ":";
      }
      
      public static function onSystem(param1:DataChatMsg) : String
      {
         var _loc2_:String = "<font color=\'" + ChatCfg.HCOLOR_SYSTEM + "\'>";
         return _loc2_ + ChatCfg.CHANNAL_NAME[param1.shareId] + " ";
      }
      
      public static function onProtem(param1:DataChatMsg) : String
      {
         var _loc2_:String = "<font color=\'" + ChatCfg.HCOLOR_PROTEM + "\'>";
         return _loc2_ + ChatCfg.CHANNAL_NAME[param1.shareId] + " ";
      }
      
      public static function checkPlayerMsg(param1:DataChatMsg) : void
      {
         var _loc2_:RoleData = null;
         var _loc5_:String = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc6_:String = null;
         if(param1.playerArr == null)
         {
            return;
         }
         for each(_loc2_ in param1.playerArr)
         {
            trace("替换聊天信息中的玩家信息[",_loc2_.name,"]");
            _loc5_ = _loc2_.id + "," + _loc2_.name;
            if(param1.channelId == 9)
            {
               _loc3_ = "#0a2ff";
            }
            else
            {
               _loc3_ = "#ffff00";
            }
            _loc6_ = "[" + _loc2_.name + "]";
            _loc4_ = "<font color=\'" + _loc3_ + "\'>" + "<a href=\'event:" + _loc5_ + "\'>" + _loc6_ + "</a></font>";
            param1.msgStr = param1.msgStr.replace(_loc6_,_loc4_);
         }
      }
      
      public static function checkGoodsMsg(param1:DataChatMsg) : void
      {
         var _loc2_:* = null;
         var _loc3_:String = null;
         var _loc10_:String = null;
         var _loc12_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc7_:PropBaseData = null;
         var _loc11_:String = null;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(param1.goodsArr == null)
         {
            return;
         }
         for each(_loc7_ in param1.goodsArr)
         {
            trace("物品：[",_loc7_.name,"]:",_loc7_);
            _loc3_ = "<a href=\"event:" + _loc6_ + "\">";
            _loc10_ = "</a>";
            switch(int(_loc7_.quality) - 1)
            {
               case 0:
                  _loc12_ = "#ffffff";
                  break;
               case 1:
                  _loc12_ = "#00ff30";
                  break;
               case 2:
                  _loc12_ = "#0a2ff";
                  break;
               case 3:
                  _loc12_ = "#ff01f0";
                  break;
               case 4:
                  _loc12_ = "#ffb400";
            }
            _loc9_ = "<font color=\'" + _loc12_ + "\'>";
            _loc8_ = "</font>";
            if(_loc7_.type == 1)
            {
               _loc11_ = "[" + _loc7_.name + "AhZ5" + _loc7_.index + "9uTK" + "]";
               if(param1.msgStr.indexOf(_loc11_) == -1)
               {
                  _loc11_ = "[" + _loc7_.name + "]";
               }
            }
            else
            {
               _loc11_ = "[" + _loc7_.name + "]";
            }
            _loc4_ = _loc9_ + _loc3_ + "[" + _loc7_.name + "]" + _loc10_ + _loc8_;
            _loc5_ = 0;
            while(param1.msgStr.indexOf(_loc11_) != -1)
            {
               param1.msgStr = param1.msgStr.replace(_loc11_,_loc4_);
               if(++_loc5_ >= 5)
               {
                  break;
               }
            }
            _loc6_++;
         }
      }
      
      public static function parseFaceInfo(param1:DataChatMsg, param2:String = "") : void
      {
         var _loc5_:String = null;
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         if(param1.msgStr == null)
         {
            return;
         }
         if(!temptf)
         {
            temptf = new TextField();
         }
         temptf.htmlText = param1.msgStr;
         var _loc9_:String = temptf.text;
         var _loc11_:RegExp = /#NJK\d\d/g;
         var _loc12_:Array = _loc9_.match(_loc11_);
         var _loc4_:String = _loc9_;
         var _loc6_:Array = [];
         var _loc3_:Array = [];
         var _loc8_:int = 0;
         while(_loc8_ < _loc12_.length)
         {
            _loc5_ = _loc12_[_loc8_];
            _loc7_ = _loc4_.indexOf(_loc5_);
            _loc10_ = int(_loc5_.slice(4,6));
            if(_loc10_ == 0 || _loc10_ > 16)
            {
               break;
            }
            _loc4_ = _loc4_.substr(0,_loc7_) + _loc4_.substr(_loc7_ + 5);
            _loc3_.push(_loc10_);
            _loc6_.push(_loc7_);
            _loc8_++;
         }
         param1.faceID = _loc3_;
         param1.faceIndex = _loc6_;
      }
      
      public static function checkCommandByClient(param1:String) : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:String = "logmebuff";
         if(param1.indexOf("#") == 0)
         {
            _loc2_ = param1.substring(1);
         }
         if(_loc2_ == _loc3_ && staticCFG.debugMode == 1)
         {
            ClientDebugMessageControl.getInstance().doClientCommand(_loc3_);
            return true;
         }
         return false;
      }
   }
}

