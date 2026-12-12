package newFunc.fubao
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class FubaoPosterCallback
   {
      
      public function FubaoPosterCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9220,onReceiveData);
         Gateway.register(9222,onReceiveBuffData);
      }
      
      private static function onReceiveData(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         FubaoControl.getInstance().reciveData(_loc2_);
         FubaoControl.getInstance().update();
      }
      
      private static function onReceiveBuffData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               FubaoPosterSend.requestData();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "_ret":_loc3_
               });
               ReportLogUtils.send(_loc2_,"WomanDayBuff");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("领取失败");
         }
      }
   }
}

