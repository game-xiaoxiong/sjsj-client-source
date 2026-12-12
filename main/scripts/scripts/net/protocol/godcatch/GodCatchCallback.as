package net.protocol.godcatch
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.godSelected.GodSelectedControl;
   import ui.godcatch.CatchGodData;
   import ui.godcatch.GodCatchControl;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class GodCatchCallback
   {
      
      public function GodCatchCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1129,onReceiveGodData);
         Gateway.register(1131,onReceiveEnterCatchGod);
         Gateway.register(1133,onReceiveCatchOneGod);
         Gateway.register(1135,onReceiveBuyPower);
         Gateway.register(1137,onReceiveAppraisalGod);
      }
      
      private static function onReceiveGodData(param1:ByteArray) : void
      {
         var _loc6_:Array = null;
         var _loc11_:Array = null;
         var _loc4_:int = 0;
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:CatchGodData = null;
         var _loc8_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc9_:Number = Number(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         _loc4_ = _loc2_;
         while(_loc4_ > 0)
         {
            _loc10_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc6_ = [];
            _loc3_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc5_ = _loc3_;
            while(_loc5_ > 0)
            {
               _loc11_ = [];
               _loc11_[0] = ByteArrayUtilsForRead.readUnsignedInt(param1);
               _loc11_[1] = ByteArrayUtilsForRead.readUnsignedInt(param1);
               _loc6_.push(_loc11_);
               _loc5_--;
            }
            _loc7_ = GodCatchControl.instance.getCatchGodDataBySoulId(_loc10_);
            if(_loc7_)
            {
               _loc7_.GodList = _loc6_;
            }
            else
            {
               PromptControl.getInstance().debugText("收到武魂ID：" + _loc10_ + "的器灵数据，但是配表没这个武魂");
            }
            _loc4_--;
         }
         GodCatchControl.instance.setGodCatchData(_loc8_,_loc9_);
      }
      
      private static function onReceiveEnterCatchGod(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:Array = null;
         GodCatchControl.instance.isSendMsg = false;
         var _loc5_:int;
         switch(_loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1)))
         {
            case 0:
               _loc6_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               _loc4_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               _loc3_ = [0,0,0,0,0];
               _loc3_[1] = ByteArrayUtilsForRead.readUnsignedInt(param1);
               _loc3_[2] = ByteArrayUtilsForRead.readUnsignedInt(param1);
               _loc3_[3] = ByteArrayUtilsForRead.readUnsignedInt(param1);
               _loc3_[4] = ByteArrayUtilsForRead.readUnsignedInt(param1);
               GodCatchControl.instance.inEnterCatchMap(_loc6_,_loc3_);
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "soulId":_loc6_,
                  "catchType":_loc4_,
                  "totalMax":_loc3_[1] + ":" + _loc3_[2] + ":" + _loc3_[3] + ":" + _loc3_[4],
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc2_,"EnterCatchGod");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("武魂没开启天命神器,请试试其它武魂");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("灵力不足,请稍后再捕捉");
               break;
            case 3:
               PromptControl.getInstance().debugText("没捕获配置");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("银两不足");
         }
      }
      
      private static function onReceiveCatchOneGod(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1)))
         {
            case 0:
               _loc3_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               _loc5_ = GodCatchControl.instance.iSeletedSoulId;
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "spirit_pri":_loc3_,
                  "soul_id":_loc5_,
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc2_,"CatchOneGod");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("时间到，不能再捕捉");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("你捕捉太快了，请稍等");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("没有这这种品质的器灵");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("该品质达数量上限，不能再捕捉这这种品质了");
         }
      }
      
      private static function onReceiveBuyPower(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("购买成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("灵力已是最大值,不用再购买了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("元宝不足");
         }
      }
      
      private static function onReceiveAppraisalGod(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc10_:String = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:Array = null;
         var _loc8_:int;
         switch(_loc8_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1)))
         {
            case 0:
               _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               _loc6_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
               _loc3_ = [];
               _loc10_ = "";
               _loc7_ = 0;
               while(_loc7_ < _loc6_)
               {
                  _loc9_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
                  _loc3_[_loc7_] = _loc9_;
                  _loc10_ = _loc10_ + _loc9_ + ",";
                  _loc7_++;
               }
               GodSelectedControl.getInstance().m_lotteryResultList = _loc3_;
               GodCatchControl.instance.m_appraisalLotteryPending = true;
               GodCatchControl.instance.onStartAppraisalAnimation();
               _loc4_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "spirit_soul":_loc2_,
                  "spirit_pri":_loc5_,
                  "_spirit_id":_loc10_,
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc4_,"CatchOneGod");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("武魂没开启天命神器,请试试其它武魂");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("碎片不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

