package newFunc.treasureBowl
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class TreasureBowlCallback
   {
      
      public function TreasureBowlCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9206,onReceiverGetInfo);
         Gateway.register(9208,onReceiverSetInfo);
      }
      
      private static function onReceiverGetInfo(param1:ByteArray) : void
      {
         var _loc5_:String = param1.readUTF();
         var _loc2_:String = param1.readUTF();
         var _loc4_:String = param1.readUTF();
         var _loc3_:String = param1.readUTF();
         var _loc6_:int = param1.readShort();
         var _loc7_:int = param1.readInt();
         TreasureBowlControl.getInstance().receiveAllDate(_loc5_,_loc2_,_loc4_,_loc7_,_loc3_);
         TreasureBowlControl.getInstance().updateText();
         if(_loc6_)
         {
            TreasureBowlControl.getInstance().openPanel();
         }
      }
      
      private static function onReceiverSetInfo(param1:ByteArray) : void
      {
         var _loc4_:Array = null;
         var _loc8_:int = param1.readShort();
         var _loc7_:int = param1.readInt();
         var _loc6_:String = param1.readUTF();
         var _loc2_:String = param1.readUTF();
         var _loc5_:String = param1.readUTF();
         var _loc3_:String = param1.readUTF();
         switch(_loc8_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功");
               _loc4_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Id":_loc7_,
                  "Name":_loc6_,
                  "Tel":_loc2_,
                  "Address":_loc5_,
                  "Size":_loc3_
               });
               ReportLogUtils.send(_loc4_,"receiveTreasureBowlInfo");
               TreasureBowlControl.getInstance().updateText();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("道具不存在");
         }
      }
   }
}

