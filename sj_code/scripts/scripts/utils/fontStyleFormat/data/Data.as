package utils.fontStyleFormat.data
{
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   import flash.utils.IDataOutput;
   import flash.utils.IExternalizable;
   
   public class Data implements IExternalizable
   {
      
      private var m_stream:ByteArray;
      
      private var m_type:int;
      
      public function Data()
      {
         super();
      }
      
      public function get type() : int
      {
         return this.m_type;
      }
      
      public function set type(param1:int) : void
      {
         this.m_type = param1;
      }
      
      public function writeExternal(param1:IDataOutput) : void
      {
         var _loc2_:ByteArray = this.getHeaderData();
         param1.writeBytes(_loc2_,0,_loc2_.length);
         this.writeData(param1);
      }
      
      public function readExternal(param1:IDataInput) : void
      {
         throw Error("must override the function!");
      }
      
      protected function writeData(param1:IDataOutput) : void
      {
         throw Error("must override the function!");
      }
      
      private function getHeaderData() : ByteArray
      {
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.writeInt(this.m_type);
         return _loc1_;
      }
   }
}

