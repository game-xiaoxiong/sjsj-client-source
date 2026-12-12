package control.translateAttr
{
   import control.translateAttrCommon.TranslateAttrComonControl;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class TranslateAttrCallback
   {
      
      public function TranslateAttrCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1149,onRetST_SOUL_TRANSFER);
         Gateway.register(1221,onRetST_SOULCOMMON_TRANSFER);
      }
      
      private static function onRetST_SOUL_TRANSFER(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("转移成功，请在背包中查看相应武魂");
               TranslateAttrControl.getInstance().closePanel();
               break;
            case 1:
               PromptControl.getInstance().debugText("transfer_id错误");
               break;
            case 2:
               PromptControl.getInstance().debugText("idx_from物品不存在");
               break;
            case 3:
               PromptControl.getInstance().debugText("idx_dst物品不存在");
               break;
            case 4:
               PromptControl.getInstance().debugText("武魂ID不合要求");
               break;
            case 5:
               PromptControl.getInstance().debugText("idx_from物品不是极武魂");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("转移珠不够");
               break;
            case 8:
               PromptControl.getInstance().autoDestroyText("武魂未激活器灵");
               break;
            case 9:
               PromptControl.getInstance().autoDestroyText("当前武魂无法使用该转移珠");
         }
      }
      
      private static function onRetST_SOULCOMMON_TRANSFER(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc5_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("转移成功，请在背包中查看相应武魂");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "itemId":_loc3_,
                  "_soulId":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveSoulTransfer");
               TranslateAttrComonControl.getInstance().closePanel();
               break;
            case 1:
               PromptControl.getInstance().debugText("transfer_id错误");
               break;
            case 2:
               PromptControl.getInstance().debugText("idx_from物品不存在");
               break;
            case 3:
               PromptControl.getInstance().debugText("idx_dst物品不存在");
               break;
            case 4:
               PromptControl.getInstance().debugText("武魂ID不合要求");
               break;
            case 5:
               PromptControl.getInstance().debugText("idx_from物品不是极武魂");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("转移珠不够");
               break;
            case 8:
               PromptControl.getInstance().autoDestroyText("武魂未激活器灵");
               break;
            case 9:
               PromptControl.getInstance().autoDestroyText("当前武魂无法使用该转移珠");
         }
      }
   }
}

