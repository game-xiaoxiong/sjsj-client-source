package newFunc.ghostPractice
{
   import data.GameData;
   import data.ServerList;
   import data.soul.SoulModel;
   import data.soul.SoulSlotXmlData;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class GhostPracticeCallback
   {
      
      public function GhostPracticeCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8985,receiveGhostPracticeInfo);
         Gateway.register(8987,receiveGhostPractice);
         Gateway.register(8989,receiveGhostTransfrom);
         Gateway.register(8991,receiveGhostPracticeSelect);
      }
      
      private static function receiveGhostPracticeInfo(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         _loc5_ = 0;
         var _loc14_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc8_:String = param1.readUTF();
         var _loc4_:String = param1.readUTF();
         GhostPracticeControl.getInstance().ghostSoulId = _loc14_;
         GhostPracticeControl.getInstance().status = _loc7_;
         GhostPracticeControl.getInstance().ghostSpecId = _loc8_;
         GhostPracticeControl.getInstance().soulSpecId = _loc4_;
         var _loc9_:int = param1.readInt();
         var _loc11_:int = 0;
         var _loc12_:String = "";
         GhostPracticeControl.getInstance().practiceProgressList = [];
         _loc5_ = 0;
         while(_loc5_ < _loc9_)
         {
            _loc11_ = param1.readInt();
            _loc12_ = _loc12_ + _loc11_.toString() + ",";
            GhostPracticeControl.getInstance().practiceProgressList.push(_loc11_);
            _loc5_++;
         }
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         GhostPracticeControl.getInstance().practiceItemList = [];
         var _loc10_:int = param1.readInt();
         var _loc13_:String = "";
         _loc5_ = 0;
         while(_loc5_ < _loc10_)
         {
            _loc3_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc13_ = _loc13_ + _loc3_.toString() + "," + _loc6_ + ";";
            GhostPracticeControl.getInstance().practiceItemList.push([_loc3_,_loc6_]);
            _loc5_++;
         }
         GhostPracticeControl.getInstance().updateGhostPractice();
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "ghostSoulId":_loc14_,
            "status":_loc7_,
            "ghostSpecId":_loc8_,
            "soulSpecId":_loc4_,
            "progress":_loc12_,
            "material":_loc13_
         });
         ReportLogUtils.send(_loc2_,"ghostPractice");
         if(GhostPracticeControl.getInstance().m_hasGetData == false)
         {
            if(_loc7_ == 1)
            {
               TopButtonControl.getInstance().removeDynamicButton(1040);
            }
         }
         GhostPracticeControl.getInstance().m_hasGetData = true;
      }
      
      private static function receiveGhostPractice(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("使用道具成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "itemId":_loc3_,
                  "itemCount":_loc4_
               });
               ReportLogUtils.send(_loc2_,"ghostPractice");
               break;
            case 1:
               prompt("道具不足");
               break;
            case 3:
               prompt("该修行已完成");
               break;
            default:
               prompt("修行失败" + _loc5_);
         }
      }
      
      private static function receiveGhostTransfrom(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc5_:int = param1.readByte();
         var _loc7_:String = "蜕变";
         var _loc4_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(_loc2_);
         if(_loc4_.isGhost == 1)
         {
            _loc7_ = "顿悟";
         }
         switch(_loc6_)
         {
            case 0:
               prompt(_loc7_ + "成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ghostId":_loc2_,
                  "status":_loc5_
               });
               ReportLogUtils.send(_loc3_,"ghostPraticeTransfrom");
               GhostPracticeControl.getInstance().updateGhostPracticeStatus();
               break;
            case 1:
               prompt("修行等级未满");
               break;
            case 2:
               prompt("未放入对应的极武魂");
               break;
            case 3:
               prompt("背包已满");
               break;
            default:
               prompt(_loc7_ + "失败" + _loc6_);
         }
      }
      
      private static function receiveGhostPracticeSelect(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc4_:String = param1.readUTF();
         var _loc8_:String = "执念";
         var _loc3_:String = "蜕变";
         if(_loc6_ == 1)
         {
            _loc8_ = "机缘";
            _loc3_ = "顿悟";
         }
         switch(_loc7_)
         {
            case 0:
               prompt("放入武魂成功");
               if(_loc6_ == 1)
               {
                  GhostPracticeControl.getInstance().ghostSpecId = _loc4_;
               }
               else if(_loc6_ == 2)
               {
                  GhostPracticeControl.getInstance().soulSpecId = _loc4_;
               }
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "type":_loc6_,
                  "gridIndex":_loc5_,
                  "specId":_loc4_
               });
               ReportLogUtils.send(_loc2_,"ghostPracticeSelect");
               GhostPracticeControl.getInstance().updateGhostPractice();
               GhostPracticeControl.getInstance().closeSoulInputPanel();
               break;
            case 1:
               prompt("武魂未开启修行");
               break;
            case 2:
               prompt("不是" + _loc8_ + "武魂");
               break;
            case 3:
               prompt("武魂已开启修行");
               break;
            case 4:
               prompt("武魂未完成修行");
               break;
            case 5:
               prompt("已完成" + _loc3_);
               break;
            case 6:
               prompt("已有极武魂");
               break;
            case 7:
               prompt("武魂不能放入");
               break;
            case 8:
               prompt("请先卸下星魂石");
               break;
            default:
               prompt("放入失败" + _loc7_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

