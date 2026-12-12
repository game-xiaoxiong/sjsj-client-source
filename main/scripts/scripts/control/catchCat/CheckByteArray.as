package control.catchCat
{
   import flash.utils.ByteArray;
   
   public class CheckByteArray extends ByteArray
   {
      
      private var encriptPosition:int;
      
      public function CheckByteArray()
      {
         super();
      }
      
      public function set key(param1:String) : void
      {
         this.clear();
         if(param1 == null || param1.length == 0)
         {
            this.writeUTFBytes("sjsj");
         }
         else
         {
            this.writeUTFBytes(param1);
         }
         this.position = 0;
      }
      
      public function get answer() : String
      {
         var _loc1_:String = this.readUTFBytes(this.length);
         this.position = 0;
         return _loc1_;
      }
      
      public function encryptUTF(param1:String) : void
      {
         var _loc2_:int = 0;
         if(param1 == null)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            encryptInt(int(param1.charCodeAt(_loc2_)));
            _loc2_++;
         }
      }
      
      public function encryptInt(param1:int) : void
      {
         this[encriptPosition] ^= param1;
         encriptPosition = encriptPosition + 1;
         if(encriptPosition >= this.length)
         {
            encriptPosition = 0;
         }
      }
      
      public function encryptNumber(param1:Number) : void
      {
         encryptInt(int(param1));
      }
   }
}

