package net.protocol.makesteel
{
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import ui.prompt.PromptControl;
   import ui.steel.MakerSteelData;
   
   public class MakeSteelSend
   {
      
      public function MakeSteelSend()
      {
         super();
      }
      
      public static function requestWeaponDat() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(8455);
         SendData.sendGameData(_loc1_);
      }
      
      public static function requestMakeStove(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8457);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function requestHammerWeapon(param1:int) : void
      {
         var _loc2_:ByteArray = null;
         if(MakerSteelData.instance.getWeaponGCDDayById(param1) == 0)
         {
            _loc2_ = BufferFactory.createBufferEx(8459);
            _loc2_.writeInt(param1);
            SendData.sendGameData(_loc2_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("还不到回收这把武器的时候，试试捶打其他武器吧");
         }
      }
      
      public static function requestWeaponReward(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(8461);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
   }
}

