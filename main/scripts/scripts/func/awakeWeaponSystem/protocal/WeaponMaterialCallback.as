package func.awakeWeaponSystem.protocal
{
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.utils.ByteArray;
   import func.awakeWeaponSystem.WeaponMaterialDataControl;
   import func.awakeWeaponSystem.WeaponSystemControl;
   import net.Gateway;
   import newFunc.deityWeapon.DeityWeaponControl;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import ui.soul.passiveSkill.PassiveSkillControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.HashMap;
   
   public class WeaponMaterialCallback
   {
      
      public function WeaponMaterialCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1097,receive_update_awake_bag);
         Gateway.register(1099,receive_synth_awake_ball);
         Gateway.register(1106,receive_weapon_awakeup_ret);
         Gateway.register(1101,receive_weapon_set_ball_ret);
         Gateway.register(1102,receive_soul_awake_info);
         Gateway.register(1108,receive_soul_up_level);
      }
      
      private static function receive_soul_up_level(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -4)
         {
            case 0:
               PromptControl.getInstance().debugText("满级");
               break;
            case 1:
               PromptControl.getInstance().debugText("升星石不够");
               break;
            case 2:
               PromptControl.getInstance().debugText("未觉醒");
               break;
            case 3:
               PromptControl.getInstance().debugText("无武魂");
               break;
            case 4:
               PromptControl.getInstance().debugText("成功");
         }
         WeaponSystemControl.getInstance().updatePanels();
      }
      
      private static function receive_soul_awake_info(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:SoulAwakeInfo = ByteArrayUtils.readAwakeInfo(param1);
         WeaponSystemControl.getInstance().receiveAwakeInfo(_loc3_,_loc2_);
      }
      
      private static function receive_update_awake_bag(param1:ByteArray) : void
      {
         var _loc3_:HashMap = ByteArrayUtils.readHashMapEx(param1,2,2,2);
         for(var _loc2_ in _loc3_.content)
         {
            WeaponMaterialDataControl.getInstance().receiveMaterial(_loc2_,_loc3_.getValue(_loc2_));
         }
         WeaponSystemControl.getInstance().updatePanels();
         SoulControl.getInstance().updateSealMaterial();
         DeityWeaponControl.getInstance().updateDeityWeaponMaterial();
      }
      
      private static function receive_synth_awake_ball(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "-1":
               PromptControl.getInstance().autoDestroyText("合成方案不存在");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("材料不够");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case "-4":
               PromptControl.getInstance().autoDestroyText("铜币不够");
               break;
            case "0":
               PromptControl.getInstance().autoDestroyText("合成成功");
         }
         WeaponSystemControl.getInstance().receiveSynthResult(_loc3_,_loc2_);
      }
      
      private static function receive_weapon_awakeup_ret(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc4_:String = "突破";
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(SoulModel.getInstance().curShowSoul.itemId);
         if(_loc2_.awakeMode == 1)
         {
            _loc4_ = "觉醒";
         }
         else if(_loc2_.awakeMode == 3)
         {
            _loc4_ = "使用";
         }
         switch(_loc3_.toString())
         {
            case "0":
               PromptControl.getInstance().autoDestroyText(_loc4_ + "成功");
               if(_loc2_.awakeType == 2)
               {
                  PassiveSkillControl.getInstance().openPassiveSKillPanel();
               }
               else if(_loc2_.awakeType != 3)
               {
                  SoulControl.getInstance().openWeaponSystem();
               }
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("武魂不存在");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("这个武魂不能" + _loc4_);
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("这个武魂已经" + _loc4_ + "了");
               break;
            case "-4":
               PromptControl.getInstance().autoDestroyText("这个武魂不是优+武魂");
               break;
            case "-5":
               PromptControl.getInstance().autoDestroyText("这个武魂等级没有50级");
               break;
            case "-6":
               PromptControl.getInstance().autoDestroyText(_loc4_ + "物品不正确");
               break;
            case "-7":
               PromptControl.getInstance().autoDestroyText(_loc4_ + "物品不足");
         }
      }
      
      private static function receive_weapon_set_ball_ret(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "1":
               PromptControl.getInstance().autoDestroyText("镶嵌成功，武器星级提升");
               break;
            case "0":
               PromptControl.getInstance().autoDestroyText("镶嵌成功");
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("武魂不存在");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("这个武魂还未觉醒");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("嵌入位置错误");
               break;
            case "-4":
               PromptControl.getInstance().autoDestroyText("位置已嵌入过了");
               break;
            case "-5":
               PromptControl.getInstance().autoDestroyText("满级");
         }
         WeaponSystemControl.getInstance().receivePutIn(_loc2_);
      }
   }
}

