package func.barracks.data
{
   import flash.utils.ByteArray;
   import utils.ByteArrayUtilsForRead;
   
   public class GodCampIconOtherData
   {
      
      private var m_godCampId:int;
      
      private var m_godCampName:String;
      
      private var m_godCampLv:int;
      
      private var m_godCampMemberType:int;
      
      private var m_currentIcon:Array;
      
      public function GodCampIconOtherData(param1:ByteArray)
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         super();
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:String = ByteArrayUtilsForRead.readUTF(param1);
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:Array = [];
         _loc7_ = 1;
         while(_loc7_ <= 4)
         {
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_[_loc7_] = _loc4_;
            _loc7_++;
         }
         m_godCampId = _loc3_;
         m_godCampLv = _loc2_;
         m_godCampMemberType = _loc5_;
         m_godCampName = _loc6_;
         m_currentIcon = _loc8_;
      }
      
      public function get currentIcon() : Array
      {
         return m_currentIcon;
      }
      
      public function set currentIcon(param1:Array) : void
      {
         m_currentIcon = param1;
      }
      
      public function get godCampMemberType() : int
      {
         return m_godCampMemberType;
      }
      
      public function set godCampMemberType(param1:int) : void
      {
         m_godCampMemberType = param1;
      }
      
      public function get godCampLv() : int
      {
         return m_godCampLv;
      }
      
      public function set godCampLv(param1:int) : void
      {
         m_godCampLv = param1;
      }
      
      public function get godCampName() : String
      {
         return m_godCampName;
      }
      
      public function set godCampName(param1:String) : void
      {
         m_godCampName = param1;
      }
      
      public function get godCampId() : int
      {
         return m_godCampId;
      }
      
      public function set godCampId(param1:int) : void
      {
         m_godCampId = param1;
      }
   }
}

