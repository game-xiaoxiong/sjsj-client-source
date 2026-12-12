package func.MieMieYear.protocal
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.MieMieYear.MieMieYearControl;
   import func.MieMieYear.data.MieMieYearPinkBagData;
   import func.MieMieYear.data.MieMieYearRedBagTreeData;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   
   public class MieMieYearCallback
   {
      
      public function MieMieYearCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8786,receivePinkBagData);
         Gateway.register(30599,receiveUnifyPinkBagData);
         Gateway.register(8788,receivePinkBagHang);
         Gateway.register(8790,receivePinkBagGetReward);
         Gateway.register(8792,receivePinkBagGetDay);
         Gateway.register(5568,receiveRacePassReward);
      }
      
      private static function receivePinkBagData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         MieMieYearControl.getInstance().pinkBagData = new MieMieYearPinkBagData();
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc2_:int = int(param1.readUnsignedInt());
         MieMieYearControl.getInstance().pinkBagData.giveBagCnt = _loc3_;
         MieMieYearControl.getInstance().pinkBagData.giveBagFlag = _loc2_;
         var _loc4_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            MieMieYearControl.getInstance().pinkBagData.addGiveRecord(param1.readUnsignedInt());
            _loc5_++;
         }
         MieMieYearControl.getInstance().updatePanel(21);
      }
      
      private static function receiveUnifyPinkBagData(param1:ByteArray) : void
      {
         var _loc7_:MieMieYearRedBagTreeData = null;
         var _loc6_:int = 0;
         var _loc3_:PlayerData = null;
         var _loc5_:int = param1.readInt();
         var _loc2_:int = int(param1.readUnsignedInt());
         if(_loc2_ == GameData.me.id)
         {
            MieMieYearControl.getInstance().selfPlayerTree = new MieMieYearRedBagTreeData();
            _loc7_ = MieMieYearControl.getInstance().selfPlayerTree;
         }
         else
         {
            MieMieYearControl.getInstance().curPlayerTree = new MieMieYearRedBagTreeData();
            _loc7_ = MieMieYearControl.getInstance().curPlayerTree;
         }
         _loc7_.selfBagCnt = param1.readUnsignedInt();
         _loc7_.selfBagToday = param1.readUnsignedInt();
         var _loc4_:int = int(param1.readUnsignedInt());
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc3_ = new PlayerData();
            _loc3_.id = param1.readUnsignedInt();
            _loc3_.name = param1.readUTF();
            _loc3_.sex = param1.readUnsignedInt();
            _loc7_.vecHang.push(_loc3_);
            _loc6_++;
         }
         MieMieYearControl.getInstance().updatePanel(21);
      }
      
      private static function receivePinkBagHang(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               MieMieYearControl.getInstance().playerHangBag();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("你今天已经给该玩家挂过爱心了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("你没有足够的爱心");
         }
      }
      
      private static function receivePinkBagGetReward(param1:ByteArray) : void
      {
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               _loc4_ = "收集完成";
               _loc3_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
               _loc3_.yesLabel = "确认";
               PromptWindowControl.getInstance().prompt(_loc3_);
               MieMieYearControl.getInstance().updatePanel(21);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("背包空间不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("没有足够的友谊之心可以领取");
         }
      }
      
      private static function receivePinkBagGetDay(param1:ByteArray) : void
      {
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               _loc4_ = "领取完成";
               _loc3_ = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
               _loc3_.yesLabel = "确认";
               PromptWindowControl.getInstance().prompt(_loc3_);
               MieMieYearControl.getInstance().updatePanel(1,{"PARAM_UPDATE_INDEX":3});
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("今天已经领取了");
         }
      }
      
      private static function receiveRacePassReward(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:PropBaseData = null;
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc4_:int = param1.readInt();
         var _loc2_:String = "争分夺秒\n剩余沙漏:" + _loc3_ + "个\n根据沙漏获得以下奖励";
         var _loc6_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"系统提示",3);
         _loc6_.yesLabel = "确认";
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc8_ = param1.readInt();
            _loc7_ = GameData.g_propList.getProp(_loc8_);
            _loc7_.curHeapNum = param1.readInt();
            _loc6_.pustProp(_loc7_);
            _loc5_++;
         }
         PromptWindowControl.getInstance().prompt(_loc6_);
      }
   }
}

