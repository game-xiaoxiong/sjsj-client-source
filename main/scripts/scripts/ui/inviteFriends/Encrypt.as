package ui.inviteFriends
{
   import flash.utils.ByteArray;
   
   public class Encrypt
   {
      
      public function Encrypt()
      {
         super();
      }
      
      public static function encryptString(param1:String) : String
      {
         var _loc2_:ByteArray = convertStringToByteArray(param1);
         var _loc3_:ByteArray = Encrypt.encrypt(_loc2_);
         return convertByteArrayToString(_loc3_);
      }
      
      public static function decryptString(param1:String) : String
      {
         var _loc2_:ByteArray = convertStringToByteArray(param1);
         var _loc3_:ByteArray = Encrypt.decrypt(_loc2_);
         return convertByteArrayToString(_loc3_);
      }
      
      public static function encryptNumber(param1:int) : int
      {
         return param1 * 3;
      }
      
      public static function decryptNumber(param1:int) : int
      {
         return int(param1 / 3);
      }
      
      public static function encrypt(param1:ByteArray) : ByteArray
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            param1[_loc2_] ^= 2;
            _loc2_++;
         }
         return param1;
      }
      
      public static function decrypt(param1:ByteArray) : ByteArray
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            param1[_loc2_] ^= 2;
            _loc2_++;
         }
         return param1;
      }
      
      public static function convertStringToByteArray(param1:String) : ByteArray
      {
         var _loc2_:ByteArray = null;
         if(param1)
         {
            _loc2_ = new ByteArray();
            _loc2_.writeUTFBytes(param1);
         }
         return _loc2_;
      }
      
      public static function convertByteArrayToString(param1:ByteArray) : String
      {
         var _loc2_:String = null;
         if(param1)
         {
            param1.position = 0;
            _loc2_ = param1.readUTFBytes(param1.length);
         }
         return _loc2_;
      }
   }
}

