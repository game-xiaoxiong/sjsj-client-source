package data.propData
{
   import data.AbsIconData;
   import data.GameData;
   import data.soul.SoulSlotXmlData;
   
   public class WeaponGhostData extends AbsIconData
   {
      
      public var describe:String;
      
      public var describeBase:Array = [];
      
      public var describeParam:Array = [];
      
      public var level:int;
      
      public var index:int;
      
      public var attr:int;
      
      public var effect:Array;
      
      private var m_soulId:int;
      
      public function WeaponGhostData()
      {
         super();
      }
      
      public function get soulId() : int
      {
         return this.m_soulId;
      }
      
      public function set soulId(param1:int) : void
      {
         this.m_soulId = param1;
      }
      
      public function get weaponName() : String
      {
         var _loc1_:WeaponInfo = GameData.g_weaponGhostList.getInfo(this.m_soulId);
         if(Boolean(_loc1_))
         {
            return _loc1_.name;
         }
         return "";
      }
      
      public function get weaponOwerName() : String
      {
         var _loc1_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(this.m_soulId);
         if(Boolean(_loc1_))
         {
            return _loc1_.name;
         }
         return "";
      }
   }
}

