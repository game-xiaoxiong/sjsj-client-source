package func.zhenZhangLiao
{
   import flash.utils.ByteArray;
   import func.newOrbment.NewOrbmentControl;
   import net.BufferFactory;
   import net.SendData;
   import ui.newSoulSkill.SoulSkillControl;
   
   public class ZhenZhangLiaoSend
   {
      
      public function ZhenZhangLiaoSend()
      {
         super();
      }
      
      public static function requestAllData() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(30902);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestExchange(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30976);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestCommitMaterial(param1:int, param2:int) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(30906);
         _loc3_.writeUnsignedInt(param1);
         _loc3_.writeUnsignedInt(param2);
         SendData.sendGameData(_loc3_);
      }
      
      public static function requestProgressReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30904);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestHitReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(30992);
         _loc2_.writeUnsignedInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestSkillRecommend(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc5_:Array = ZhenZhangLiaoControl.getInstance().getSkillRecommendCached(param1 + "_" + param2 + "_" + param3);
         if(_loc5_ != null)
         {
            if(param2 == 1)
            {
               SoulSkillControl.getInstance().updateSkillRecommend(param1,param2,_loc5_[0],_loc5_[1]);
            }
            else if(param2 == 2)
            {
               NewOrbmentControl.getInstance().updateSkillRecommend(param1,param2,_loc5_[0],_loc5_[1]);
            }
            return;
         }
         var _loc4_:ByteArray = BufferFactory.createBufferEx(9481);
         _loc4_.writeUnsignedInt(param1);
         _loc4_.writeUnsignedInt(param2);
         _loc4_.writeUnsignedInt(param3);
         SendData.sendGameData(_loc4_);
      }
   }
}

