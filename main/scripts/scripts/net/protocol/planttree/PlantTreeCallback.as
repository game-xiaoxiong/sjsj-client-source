package net.protocol.planttree
{
   import flash.utils.ByteArray;
   import func.planttree.PlantTreeControll;
   import func.planttree.PlantTreeData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class PlantTreeCallback
   {
      
      public function PlantTreeCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8365,onConditionFailed);
         Gateway.register(8441,onGetTreeData);
         Gateway.register(8443,onGetTreeRes);
         Gateway.register(8445,onGetTreeFruitRes);
      }
      
      private static function onConditionFailed(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ == 102)
         {
            PlantTreeControll.instance.isCityDiscover();
         }
      }
      
      private static function onGetTreeData(param1:ByteArray) : void
      {
         PlantTreeData.instance.getTreeData(param1);
      }
      
      private static function onGetTreeRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "-2":
               PromptControl.getInstance().autoDestroyText("充值不够,请充值后再来领取哦");
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("没有这棵树或已经领取过了哦");
               break;
            default:
               PlantTreeControll.instance.getTreeRetrue(_loc2_);
         }
      }
      
      private static function onGetTreeFruitRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "-4":
               PromptControl.getInstance().autoDestroyText("该活动已经已过期了，请期待下次活动 ");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("背包满了哦，请整理背包后再来哦");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("没有这棵树或今天已经收获过了");
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("还没有领取这棵树,领取后再来哦");
               break;
            default:
               PlantTreeControll.instance.getTreeFruitRetrue(_loc2_);
         }
      }
   }
}

