package data.taskData
{
   import data.GameData;
   
   public class TaskTextReplacer
   {
      
      private var colArr:Array;
      
      public function TaskTextReplacer()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.colArr = new Array();
         this.colArr.push("#FFD700");
         this.colArr.push("#EE0000");
         this.colArr.push("#0000EE");
         this.colArr.push("#00EE00");
         this.colArr.push("#8CEA00");
         this.colArr.push("#FFFFFF");
         this.colArr.push("#AAFF00");
         this.colArr.push("#00CCFF");
         this.colArr.push("#9900FF");
      }
      
      public function replacePlayerName(param1:String) : String
      {
         var _loc2_:String = "<font color=\"#FFD700\"><b>" + GameData.me.name + "</b></font>";
         return param1.replace("$PLAYERNAME$",_loc2_);
      }
      
      public function replaceFormat(param1:String, param2:String = "") : String
      {
         var _loc7_:int = 0;
         param1 = param1.replace("$b","<b>");
         param1 = param1.replace("%b","</b>");
         param1 = param1.replace("$u","<u>");
         param1 = param1.replace("%u","</u>");
         param1 = param1.replace("$a","<a href=\'event:GAMETEXT," + param2 + "\'><font color=\'#ff0000\'><u>");
         param1 = param1.replace("%a","</u></font></a>");
         while(param1.indexOf("$e") != -1)
         {
            param1 = param1.replace("$e","\n");
         }
         var _loc3_:String = "</font>";
         var _loc4_:String = "";
         var _loc5_:String = "";
         var _loc6_:String = "";
         while(_loc7_ < this.colArr.length)
         {
            _loc4_ = "$c" + (_loc7_ + 1).toString();
            _loc5_ = "<font color=\"" + this.colArr[_loc7_] + "\">";
            _loc6_ = "%c" + (_loc7_ + 1).toString();
            while(param1.indexOf(_loc4_) != -1)
            {
               param1 = param1.replace(_loc4_,_loc5_);
               param1 = param1.replace(_loc6_,_loc3_);
            }
            _loc7_++;
         }
         return param1;
      }
   }
}

