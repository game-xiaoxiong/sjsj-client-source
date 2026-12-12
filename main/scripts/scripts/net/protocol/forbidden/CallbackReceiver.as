package net.protocol.forbidden
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.backpack.BackpackControl;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.newSoulSkill.forbidden.ForbiddenSkillControl;
   import ui.prompt.PromptControl;
   import ui.sceneMovie.SoulSwitchMovie;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5696,receiveForbiddenSkill);
         Gateway.register(5698,receiveEquipRes);
         Gateway.register(5700,receiveCancelRes);
         Gateway.register(5701,receiveGoodsLock);
      }
      
      private static function receiveForbiddenSkill(param1:ByteArray) : void
      {
         var _loc2_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc5_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         var _loc4_:Array = ByteArrayUtils.readArrayInfo(param1,2,3);
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         ForbiddenSkillControl.getInstance().receiveForbiddenInfo(_loc2_,_loc5_,_loc4_);
         SoulSkillControl.getInstance().refresh();
      }
      
      private static function receiveEquipRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyText("学习技能成功");
               ForbiddenSkillControl.getInstance().receiveEquipSkillSuccess();
               if(SoulSwitchMovie.getInstance().iShowSoul > 0)
               {
                  SoulSwitchMovie.getInstance().startUseSkill();
               }
               else
               {
                  SoulSwitchMovie.getInstance().bIsShowMovie = true;
               }
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("学习技能失败");
               PromptControl.getInstance().debugText("类型不符");
               break;
            case "-5":
               PromptControl.getInstance().autoDestroyText("学习技能失败");
               PromptControl.getInstance().debugText("槽位不对");
               break;
            case "-7":
               PromptControl.getInstance().autoDestroyText("不能选择已经出战的武魂");
               break;
            case "-6":
               PromptControl.getInstance().autoDestroyText("该武魂已经被锁定");
               break;
            case "-4":
               PromptControl.getInstance().autoDestroyText("还未战胜该武魂");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("武魂已镶嵌");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("该禁·武魂不能学习这个技能");
               break;
            case "-9":
               PromptControl.getInstance().autoDestroyText("学习技能失败");
               PromptControl.getInstance().debugText("技能学习失败");
               break;
            case "-10":
               PromptControl.getInstance().autoDestroyText("GP武魂技能只有GP小武将能使用");
               break;
            case "-11":
               PromptControl.getInstance().autoDestroyText("该武魂没有被动技能");
         }
      }
      
      private static function receiveCancelRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("取消技能成功");
               ForbiddenSkillControl.getInstance().receiveCancelSkillSuccess();
               break;
            default:
               PromptControl.getInstance().autoDestroyText("取消技能失败");
               PromptControl.getInstance().debugText("错误码：" + _loc2_);
         }
      }
      
      private static function receiveGoodsLock(param1:ByteArray) : void
      {
         var _loc4_:String = null;
         var _loc3_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc2_-- > 0)
         {
            _loc4_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = GameData.g_goodsList.getItem(_loc4_);
            if(_loc5_)
            {
               _loc5_.lockState = _loc3_;
            }
         }
         BackpackControl.getInstance().initAllIcons(false);
      }
   }
}

