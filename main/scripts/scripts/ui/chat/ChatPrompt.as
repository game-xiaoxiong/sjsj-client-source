package ui.chat
{
   import control.ui.*;
   import data.*;
   
   public final class ChatPrompt
   {
      
      public function ChatPrompt()
      {
         super();
         new Error("无实例类，只有静态方法。");
      }
      
      public static function showKeys(param1:String, param2:Array = null, param3:String = "", param4:int = 0) : void
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         while(param2 && _loc7_ < param2.length)
         {
            param1 = param1.replace(new RegExp(param2[_loc7_],"g"),"<font color=\'#00ccff\'>" + param2[_loc7_] + "</font>");
            _loc7_++;
         }
         if(param3 != "")
         {
            _loc6_ = "<a href=\"event:" + param4 + "," + param3 + "\">";
            if(param4 == GameData.g_id)
            {
               _loc5_ = "<font color=\'#FFFFFF\'>[" + param3 + "]" + "</font>";
            }
            else
            {
               _loc5_ = "<font color=\'#00FF00\'>[" + param3 + "]" + "</font>";
            }
            _loc5_ = _loc6_ + _loc5_ + "</a>";
            param1 = param1.replace(new RegExp(param3,"g"),_loc5_);
         }
         ChatControl.getInstance().addChatStrMsg(param1);
      }
      
      public static function showName(param1:String, param2:String, param3:int = 0) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = "<a href=\"event:" + param3 + "," + param2 + "\">";
         if(param3 == GameData.g_id)
         {
            _loc4_ = "<font color=\'#FFFFFF\'>[" + param2 + "]" + "</font>";
         }
         else
         {
            _loc4_ = "<font color=\'#00FF00\'>[" + param2 + "]" + "</font>";
         }
         _loc4_ = _loc5_ + _loc4_ + "</a>";
         param1 = param1.replace(new RegExp(param2,"g"),_loc4_);
         ChatControl.getInstance().addChatStrMsg(param1);
      }
      
      public static function showTask(param1:String) : void
      {
         var _loc2_:String = "<font color=\'#ffe400\'>" + param1 + "</font>";
         ChatControl.getInstance().addChatStrMsg(_loc2_);
      }
      
      public static function timeMeet(param1:String) : void
      {
         var _loc2_:String = "<font color=\'#00ffff\'>【帮会】</font><font color=\'#ffe400\'>" + param1 + "</font>";
         ChatControl.getInstance().addChatStrMsg(_loc2_);
      }
      
      public static function addMember(param1:String, param2:int) : void
      {
         var _loc3_:String = "<a href=\"event:" + param2 + "," + param1 + "\">" + "<font color=\'#00FF00\'>" + "[" + param1 + "]" + "</font>" + "</a>";
         var _loc4_:String = "欢迎" + _loc3_ + "加入帮会，让我们团结奋进共同闯荡幻想西游的世界。";
         var _loc5_:String = "<font color=\'#00ffff\'>【帮会】</font><font color=\'#ffe400\'>" + _loc4_ + "</font>";
         ChatControl.getInstance().addChatStrMsg(_loc5_);
      }
      
      public static function delMember(param1:String, param2:int) : void
      {
         var _loc3_:String = "<a href=\"event:" + param2 + "," + param1 + "\">" + "<font color=\'#00FF00\'>" + "[" + param1 + "]" + "</font>" + "</a>";
         var _loc4_:String = _loc3_ + "与本帮志不同道不合，已经退出帮会。";
         var _loc5_:String = "<font color=\'#00ffff\'>【帮会】</font><font color=\'#ffe400\'>" + _loc4_ + "</font>";
         ChatControl.getInstance().addChatStrMsg(_loc5_);
      }
      
      public static function deledMember(param1:String, param2:int) : void
      {
         var _loc3_:String = "<a href=\"event:" + param2 + "," + param1 + "\">" + "<font color=\'#00FF00\'>" + "[" + param1 + "]" + "</font>" + "</a>";
         var _loc4_:String = _loc3_ + "由于违反本帮规定，已被开除。";
         var _loc5_:String = "<font color=\'#00ffff\'>【帮会】</font><font color=\'#ffe400\'>" + _loc4_ + "</font>";
         ChatControl.getInstance().addChatStrMsg(_loc5_);
      }
      
      public static function setMaster(param1:String, param2:String, param3:int, param4:int, param5:String) : void
      {
         var _loc9_:String = "<a href=\"event:" + param3 + "," + param1 + "\">" + "<font color=\'#00FF00\'>" + "[" + param1 + "]" + "</font>" + "</a>";
         var _loc10_:String = "<a href=\"event:" + param4 + "," + param2 + "\">" + "<font color=\'#00FF00\'>" + "[" + param2 + "]" + "</font>" + "</a>";
         var _loc7_:String = "<font color=\'#00ccff\'>" + param5 + "</font>";
         var _loc8_:String = _loc9_ + "已将帮主之位禅让给" + _loc10_ + "，祝愿在" + _loc10_ + "的带领下，" + _loc7_ + "会突飞猛进，再创佳绩。";
         var _loc6_:String = "<font color=\'#00ffff\'>【帮会】</font><font color=\'#ffe400\'>" + _loc8_ + "</font>";
         ChatControl.getInstance().addChatStrMsg(_loc6_);
      }
      
      public static function setRight(param1:String, param2:int, param3:String, param4:String) : void
      {
         var _loc9_:String = "<a href=\"event:" + param2 + "," + param1 + "\">" + "<font color=\'#00FF00\'>" + "[" + param1 + "]" + "</font>" + "</a>";
         var _loc7_:String = "<font color=\'#00ccff\'>" + param3 + "</font>";
         var _loc8_:String = "<font color=\'#00ccff\'>" + param4 + "</font>";
         var _loc5_:String = _loc9_ + "对" + _loc7_ + "有杰出贡献，已被任命为" + _loc8_ + "。";
         var _loc6_:String = "<font color=\'#00ffff\'>【帮会】</font><font color=\'#ffe400\'>" + _loc5_ + "</font>";
         ChatControl.getInstance().addChatStrMsg(_loc6_);
      }
   }
}

