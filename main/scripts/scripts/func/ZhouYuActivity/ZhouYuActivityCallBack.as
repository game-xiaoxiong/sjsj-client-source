package func.ZhouYuActivity
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.ThirteenHours.ThirteenHoursControl;
   import func.VeteranReturn.Vnew.VeteranReturnNewControl;
   import func.drawlots.DrawLotsControl;
   import func.moonReunion.MoonReunionControl;
   import func.newYear2026.NewYear2026Control;
   import func.passTitle.PassTitleControl;
   import func.signGift.SignGiftControl;
   import func.soulSkin.SoulSkinControl;
   import func.summerSea.SummerSeaControl;
   import func.xiLeYuanXiao.XiLeYuanXiaoControl;
   import func.zhenZhangLiao.ZhenZhangLiaoControl;
   import net.Gateway;
   import newFunc.newPlayerSave.NewPlayerSaveControl;
   import ui.godcatch.GodCatchControl;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class ZhouYuActivityCallBack
   {
      
      public function ZhouYuActivityCallBack()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8898,receiveAllData);
         Gateway.register(8900,receiveTrial);
         Gateway.register(8902,receiveReward);
         Gateway.register(9200,receiveFruit);
         Gateway.register(2833,receiveMallSpecialData);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         ZhouYuActivityControl.getInstance().arr = [];
         var _loc8_:Array = [];
         var _loc6_:int = 0;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc7_ = param1.readInt();
            _loc8_.push(_loc7_);
            _loc5_++;
         }
         ZhouYuActivityControl.getInstance().arr = _loc8_;
         ZhouYuActivityControl.getInstance().receiverData(_loc6_,_loc4_,_loc3_);
         SummerSeaControl.getInstance().m_progress1 = _loc4_;
         SummerSeaControl.getInstance().update();
      }
      
      private static function receiveTrial(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         ZhouYuActivityControl.getInstance().updateSacrificePanel();
         switch(_loc6_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("提交成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "success":_loc6_,
                  "itemId":_loc3_,
                  "itemNums":_loc4_,
                  "progress":_loc5_
               });
               ReportLogUtils.send(_loc2_,"receiveZhouYuActivity");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("道具不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("进度已满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc6_);
         }
      }
      
      private static function receiveReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "reward":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveZhouYuActivity");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未完成");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("奖励已领取");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveFruit(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         _loc3_ = Math.ceil(Math.random() * 7);
         switch(_loc4_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "pickFruit":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveZhouYuActivity");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("今日巡逻次数已用完");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("今日巡逻次数已用完");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
         if(_loc4_ == 0)
         {
            switch(_loc3_ - 1)
            {
               case 0:
                  PromptControl.getInstance().autoDestroyText("路过一处酒馆发现盗贼并驱之，老板赠送醇香美酒*10");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("巡逻途中顺手救下一位侠客，获得谢礼醇香美酒*10");
                  break;
               case 2:
                  PromptControl.getInstance().autoDestroyText("没发现任何情况，但是嘴馋买了点醇香美酒*10");
                  break;
               case 3:
                  PromptControl.getInstance().autoDestroyText("捉拿市集中闹事之人，乡亲感激赠予了醇香美酒*10");
                  break;
               case 4:
                  PromptControl.getInstance().autoDestroyText("偶遇某只有着蓝色耳朵的猫猫，它赠送了醇香美酒*10");
            }
         }
      }
      
      private static function receiveMallSpecialData(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc11_:Array = [];
         var _loc3_:int = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc3_)
         {
            _loc6_ = param1.readInt();
            _loc10_ = param1.readInt();
            _loc11_.push([_loc6_,_loc10_]);
            _loc8_++;
         }
         var _loc7_:Array = [];
         var _loc4_:int = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc4_)
         {
            _loc2_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc7_.push([_loc2_,_loc5_]);
            _loc9_++;
         }
         ZhouYuActivityControl.getInstance().m_discountList = _loc11_;
         PassTitleControl.getInstance().m_limitTitleList = _loc7_;
         SoulSkinControl.getInstance().m_limitHaloList = _loc7_;
         ZhouYuActivityControl.getInstance().updateDiscountPanel();
         SummerSeaControl.getInstance().updateDiscountPanel();
         SignGiftControl.getInstance().updateDisCountPanel();
         DrawLotsControl.getInstance().update();
         NewYear2026Control.getInstance().update();
         VeteranReturnNewControl.getInstance().updatePanel();
         XiLeYuanXiaoControl.getInstance().updatePanel();
         NewPlayerSaveControl.getInstance().update();
         ThirteenHoursControl.getInstance().updateDiscountPanel();
         ZhenZhangLiaoControl.getInstance().updateDiscountPanel();
         SignGiftControl.getInstance().updateDisCountPanel();
         GodCatchControl.instance.updateShop();
         MoonReunionControl.getInstance().updatePanel();
      }
   }
}

