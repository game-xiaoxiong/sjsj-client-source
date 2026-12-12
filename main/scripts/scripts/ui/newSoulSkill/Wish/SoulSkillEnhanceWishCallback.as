package ui.newSoulSkill.Wish
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class SoulSkillEnhanceWishCallback
   {
      
      public function SoulSkillEnhanceWishCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1631,receiveAllData);
         Gateway.register(1633,receiveWishSet);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc5_:Array = [];
         var _loc7_:Array = [];
         var _loc4_:int = param1.readShort();
         var _loc8_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         _loc5_ = [_loc4_,_loc8_,_loc6_];
         var _loc3_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         _loc7_ = [_loc3_,_loc2_,_loc9_];
         SoulSkillControl.getInstance().m_xingYuanWishList1 = _loc5_;
         SoulSkillControl.getInstance().m_xingYuanWishList2 = _loc7_;
         SoulSkillControl.getInstance().refresh();
      }
      
      private static function receiveWishSet(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc6_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "wishCiTiaoId":_loc6_,
                  "wishCiTiaoAttr":_loc3_,
                  "count":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveEnhanceWish");
               PromptControl.getInstance().autoDestroyText("设置成功");
               SoulSkillControl.getInstance().flipCard = 0;
               SoulSkillControl.getInstance().closeWishPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("类型错误");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("词条或属性不合法");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
   }
}

