package newFunc.animalCamp
{
   import control.gp.GPControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class AnimalCampCallBack
   {
      
      private static var m_allBeastBag:Array = [];
      
      public function AnimalCampCallBack()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1171,receiveBeastBag);
         Gateway.register(30601,receiveUnifyBeastSetProd);
         Gateway.register(30603,receiveUnifyBeastRetriveProd);
         Gateway.register(30605,receiveUnifyBeastReduceTimeProd);
         Gateway.register(1173,receiveEquipSoulBeast);
         Gateway.register(1181,receiveBeastBagAllData);
         Gateway.register(1183,receiveBeastBagAbandon);
         Gateway.register(30606,receiveBeastTimes);
         Gateway.register(1213,receiveBeastSelectAbility);
         Gateway.register(1223,receiveBeastExchange);
      }
      
      private static function receiveBeastBag(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc2_:AnimalCampBeastBagData = null;
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = new AnimalCampBeastBagData();
            _loc2_.index = param1.readInt();
            _loc2_.uid = param1.readUTF();
            _loc2_.id = param1.readUnsignedInt();
            _loc2_.num = param1.readUnsignedInt();
            _loc2_.quality = param1.readUnsignedInt();
            _loc2_.qualityId = param1.readUnsignedInt();
            if(_loc4_ == 1)
            {
               m_allBeastBag[_loc2_.index] = _loc2_;
            }
            else
            {
               for each(var _loc7_:AnimalCampBeastBagData in m_allBeastBag)
               {
                  if(_loc7_ && _loc7_.index == _loc2_.index)
                  {
                     m_allBeastBag[_loc2_.index] = null;
                  }
               }
            }
            _loc5_++;
         }
         AnimalCampDataControl.getInstance().receiveBuildBag(_loc6_,m_allBeastBag);
         AnimalCampControl.getInstance().updateExchange();
      }
      
      private static function receiveBeastBagAllData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc3_:AnimalCampBeastBagData = null;
         var _loc8_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc2_:Boolean = false;
         m_allBeastBag = [];
         var _loc9_:String = "";
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc3_ = new AnimalCampBeastBagData();
            _loc3_.index = param1.readInt();
            _loc3_.uid = param1.readUTF();
            _loc3_.id = param1.readUnsignedInt();
            _loc3_.num = param1.readUnsignedInt();
            _loc3_.quality = param1.readUnsignedInt();
            _loc3_.qualityId = param1.readUnsignedInt();
            for each(var _loc4_:AnimalCampBeastBagData in m_allBeastBag)
            {
               if(_loc4_ && _loc4_.index == _loc3_.index)
               {
                  _loc2_ = true;
                  _loc4_.num = _loc3_.num;
                  break;
               }
            }
            if(!_loc2_)
            {
               m_allBeastBag[_loc3_.index] = _loc3_;
            }
            _loc9_ += "id:" + _loc3_.id + ";num:" + _loc3_.num + ";index:" + _loc3_.index + ";quality:" + _loc3_.quality + ";qualityId:" + _loc3_.qualityId + ";|";
            _loc7_++;
         }
         var _loc5_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "_str":_loc9_
         });
         ReportLogUtils.send(_loc5_,"receiveBeastBag");
         AnimalCampDataControl.getInstance().receiveBuildBag(_loc8_,m_allBeastBag);
      }
      
      private static function receiveEquipSoulBeast(param1:ByteArray) : void
      {
         var _loc4_:SoulSlotData = null;
         var _loc5_:String = null;
         var _loc2_:Array = null;
         var _loc7_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc7_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("认主成功");
               _loc4_ = SoulModel.getInstance().curShowSoul;
               _loc5_ = "";
               if(_loc4_)
               {
                  _loc5_ = _loc4_.ball.itemId + "|" + _loc4_.ball.name + "|" + _loc4_.ball.soulBallLv;
               }
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soul_item":_loc5_,
                  "Id":_loc6_,
                  "beastQuality":_loc3_,
                  "account":GameData.me.account.toString(),
                  "createTime":GameData.g_createTime.toString(),
                  "GpLvl":GPControl.getInstance().myGPData.vipLevel,
                  "GpDay":GPControl.getInstance().myGPData.vipDays
               });
               ReportLogUtils.send(_loc2_,"receiveBeast");
               KingdomModule.getInstance().closeBelongSoulPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("武魂错误");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已装备天命兽");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("这个位置不是天命兽");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("没有该配置");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("该武魂没有100级");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("认主错误");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc7_);
         }
      }
      
      private static function receiveUnifyBeastReduceTimeProd(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "reduceTime":1,
                  "account":GameData.me.account.toString(),
                  "createTime":GameData.g_createTime.toString(),
                  "GpLvl":GPControl.getInstance().myGPData.vipLevel,
                  "GpDay":GPControl.getInstance().myGPData.vipDays
               });
               ReportLogUtils.send(_loc2_,"receiveBeast");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc3_);
         }
      }
      
      private static function receiveUnifyBeastRetriveProd(param1:ByteArray) : void
      {
         var arr:Array;
         var _prop:PropBaseData;
         var _prompt:PromptMsgCanCallBack;
         var recvBuf:ByteArray = param1;
         var getqualityId:* = function(param1:*):int
         {
            if(param1 > 0 && param1 < 6)
            {
               return 2;
            }
            if(param1 > 5 && param1 < 11)
            {
               return 3;
            }
            if(param1 > 10 && param1 < 16)
            {
               return 4;
            }
            return 5;
         };
         var _ret:int = recvBuf.readInt();
         var _eggId:int = recvBuf.readInt();
         var _beastId:int = recvBuf.readInt();
         var _beastQuality:int = recvBuf.readInt();
         var _num:int = recvBuf.readInt();
         var _greatNum:int = recvBuf.readInt();
         switch(_ret)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               arr = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "eggId":_eggId,
                  "beastId":_beastId,
                  "beastQuality":_beastQuality,
                  "num":_num,
                  "greatNum":_greatNum,
                  "BeastRetriveProd":1,
                  "account":GameData.me.account.toString(),
                  "createTime":GameData.g_createTime.toString(),
                  "GpLvl":GPControl.getInstance().myGPData.vipLevel,
                  "GpDay":GPControl.getInstance().myGPData.vipDays
               });
               ReportLogUtils.send(arr,"receiveBeast");
               _prop = GameData.g_propList.getProp(_beastId);
               if(_beastQuality)
               {
                  _prop.quality = getqualityId(_beastQuality / 1000);
               }
               else
               {
                  _prop.quality = 1;
               }
               if(_beastQuality == 20000)
               {
                  _prop.quality = 6;
               }
               _prop.beastAbility = _beastQuality / 1000;
               _prompt = new PromptMsgCanCallBack("恭喜你开蛋获得了","提示",3);
               _prompt.yesLabel = "领取";
               _prompt.pustProp(_prop);
               PromptWindowControl.getInstance().prompt(_prompt);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _ret);
         }
      }
      
      private static function receiveUnifyBeastSetProd(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc6_:int;
         switch((_loc6_ = param1.readInt()).toString())
         {
            case "0":
               _loc5_ = param1.readInt();
               _loc4_ = param1.readInt();
               _loc3_ = param1.readInt();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "eggId":_loc5_,
                  "beastId":_loc4_,
                  "beastQuality":_loc3_,
                  "BeastSetProd":1,
                  "account":GameData.me.account.toString(),
                  "createTime":GameData.g_createTime.toString(),
                  "GpLvl":GPControl.getInstance().myGPData.vipLevel,
                  "GpDay":GPControl.getInstance().myGPData.vipDays
               });
               ReportLogUtils.send(_loc2_,"receiveBeast");
               break;
            case "1":
               PromptControl.getInstance().autoDestroyText("蛋不足");
               break;
            case "-16":
               PromptControl.getInstance().autoDestroyText("材料不足");
               break;
            case "-13":
               PromptControl.getInstance().autoDestroyText("孵蛋中");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("孵蛋失败" + _loc6_);
         }
      }
      
      private static function receiveBeastBagAbandon(param1:ByteArray) : void
      {
         var _loc11_:int = 0;
         var _loc4_:int = 0;
         var _loc10_:int = 0;
         var _loc13_:String = null;
         var _loc5_:int = 0;
         var _loc12_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Array = null;
         var _loc8_:PropBaseData = null;
         var _loc6_:PromptMsgCanCallBack = null;
         var _loc9_:int;
         switch(_loc9_ = param1.readInt())
         {
            case 0:
               _loc11_ = param1.readInt();
               _loc4_ = param1.readInt();
               _loc10_ = param1.readInt();
               _loc13_ = "";
               _loc5_ = 0;
               while(_loc5_ < _loc10_)
               {
                  _loc12_ = param1.readInt();
                  _loc3_ = param1.readInt();
                  _loc7_ = param1.readInt();
                  _loc13_ = _loc12_ + ":" + _loc3_ + ":" + _loc7_ + "|";
                  _loc5_++;
               }
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "desc":_loc13_,
                  "abandon":1,
                  "rewardId":_loc11_,
                  "_propNum":_loc4_,
                  "account":GameData.me.account.toString(),
                  "createTime":GameData.g_createTime.toString(),
                  "GpLvl":GPControl.getInstance().myGPData.vipLevel,
                  "GpDay":GPControl.getInstance().myGPData.vipDays
               });
               ReportLogUtils.send(_loc2_,"receiveBeast");
               if(_loc11_)
               {
                  _loc8_ = GameData.g_propList.getProp(_loc11_);
                  _loc6_ = new PromptMsgCanCallBack("恭喜丢弃后获得" + _loc4_ + "个" + _loc8_.name,"提示",3);
                  _loc6_.yesLabel = "领取";
                  _loc6_.pustProp(_loc8_);
                  PromptWindowControl.getInstance().prompt(_loc6_);
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("橙色品质不能丢弃");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc9_);
         }
      }
      
      private static function receiveBeastQualification(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("升级成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("该位置不是天命兽");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("天命兽资质已到达100");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("道具不足");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc2_);
         }
      }
      
      private static function receiveBeastTimes(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         AnimalCampDataControl.num = _loc6_;
         AnimalCampDataControl.greatnum = _loc2_;
         AnimalCampDataControl.showTage = _loc4_;
         AnimalCampControl.getInstance().AbilityList = [];
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc7_ = param1.readInt();
            AnimalCampControl.getInstance().AbilityList.push(AnimalCampControl.getInstance().getEggidById(_loc7_));
            _loc5_++;
         }
         KingdomModule.getInstance().updateText();
         KingdomModule.getInstance().update();
      }
      
      private static function receiveBeastSelectAbility(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Id":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveBeastAbility");
               PromptControl.getInstance().autoDestroyText("选择成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("今天已经选过了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("能力不存在");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveBeastExchange(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ExchangeId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveBeastExchange");
               AnimalCampControl.getInstance().updateExchange();
               PromptControl.getInstance().autoDestroyText("兑换成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("传入id错误");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("异兽核心不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

