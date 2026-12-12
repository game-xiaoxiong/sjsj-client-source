package net.protocol.orbment
{
   import data.soul.SoulSlotData;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import ui.prompt.PromptControl;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.orbment.Send";
      
      public function Send()
      {
         super();
      }
      
      public static function requestOpenOrbmentGuide(param1:int) : void
      {
         PromptControl.getInstance().debugText("记录已经引导过");
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5693);
         _loc2_.writeShort(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestUpdateOrbmentBag() : void
      {
         PromptControl.getInstance().debugText("申请星魂系统数据");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(1054);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestUpdateOrbmentSynth(param1:int) : void
      {
         PromptControl.getInstance().debugText("请求合成物品:" + param1);
         var _loc2_:ByteArray = BufferFactory.createBufferEx(1058);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestGetOrbmentTaskReward(param1:int) : void
      {
         PromptControl.getInstance().debugText("请求领取星魂活动奖励:" + param1);
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8221);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestOrbmentTaskInfo() : void
      {
         PromptControl.getInstance().debugText("请求领取星魂活动信息");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8219);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestEnterOrbmentTaskPass(param1:int, param2:int) : void
      {
         trace("请求进入星魂任务副本:",param1,"_index:",param2);
         var _loc3_:ByteArray = BufferFactory.createBufferEx(8223);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestSoulOrbmentInfo(param1:int) : void
      {
         trace("武魂星盘信息:",param1);
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5681);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSoulOrbmentUpgrade(param1:int, param2:int) : void
      {
         trace("星盘升级:",param1,"_orbmentSlot",param2);
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5683);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestSoulOrbmentSetItem(param1:int, param2:int, param3:int, param4:int) : void
      {
         trace("星盘镶嵌:",param1,"_orbmentSlot:",param2,"_itemId:",param3,"_skillId:",param4);
         var _loc5_:ByteArray = BufferFactory.createBufferEx(5685);
         _loc5_.writeInt(param1);
         _loc5_.writeInt(1);
         _loc5_.writeInt(param2);
         _loc5_.writeInt(param3);
         _loc5_.writeInt(param4);
         SendData.sendGameData(_loc5_);
      }
      
      public static function requestSaveSoulOrbmentItem(param1:SoulSlotData) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         trace("星盘镶嵌:",param1.slotId,"_skillId:",param1.ball.orbmentSkill);
         var _loc7_:Array = param1.ball.getSaveArr();
         if(!_loc7_ || _loc7_.length == 0)
         {
            if(param1.ball.orbmentSkill == param1.ball.backUpOrbmentSkill)
            {
               trace("没有改变，所以不发协议直接退出");
            }
            else
            {
               trace("只有技能改变，所以不发协议直接退出");
               requestSoulOrbmentActiveSkill(param1.slotId,param1.ball.orbmentSkill);
            }
            return;
         }
         var _loc2_:ByteArray = BufferFactory.createBufferEx(5685);
         _loc2_.writeInt(param1.slotId);
         var _loc4_:Array = param1.ball.orbmentSlotList;
         var _loc6_:int = param1.ball.itemId * 10;
         _loc2_.writeInt(7);
         _loc5_ = 1;
         while(_loc5_ <= 7)
         {
            _loc2_.writeInt(_loc5_ + _loc6_);
            _loc2_.writeInt(_loc4_[_loc5_].item);
            _loc5_++;
         }
         _loc2_.writeInt(param1.ball.orbmentSkill);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requstAwakeOrbmentItem(param1:SoulSlotData, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:Array = param1.ball.getSaveArr();
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5685);
         _loc3_.writeInt(param1.slotId);
         var _loc5_:Array = param1.ball.orbmentSlotList;
         var _loc7_:int = param1.ball.itemId * 10;
         _loc3_.writeInt(7);
         _loc6_ = 1;
         while(_loc6_ <= 7)
         {
            _loc3_.writeInt(_loc6_ + _loc7_);
            _loc3_.writeInt(_loc5_[_loc6_].item);
            _loc6_++;
         }
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requstBackOrbmentItem(param1:SoulSlotData, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30628);
         _loc3_.writeInt(param1.slotId);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestSoulOrbmentStoneRecord() : void
      {
         trace("请求石头历史信息");
         var _loc1_:ByteArray = BufferFactory.createBufferEx(5689);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestSoulOrbmentActiveSkill(param1:int, param2:int) : void
      {
         trace("请求装备主动技能, _slotId:",param1,"_skillId:",param2);
         var _loc3_:ByteArray = BufferFactory.createBufferEx(5687);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestSoulOrbmentResolve(param1:int, param2:int) : void
      {
         trace("星魂石:",param1,"_index",param2);
         var _loc3_:ByteArray = BufferFactory.createBufferEx(1160);
         _loc3_.writeInt(param1);
         _loc3_.writeInt(param2);
         SendData.sendGameData(_loc3_);
      }
   }
}

