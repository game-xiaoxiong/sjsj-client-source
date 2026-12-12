package control.translateAttr
{
   public class TranslateAttrConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_soulId:int;
      
      private var m_transferType:int;
      
      private var m_resItem:int;
      
      private var m_allSoul:String;
      
      public function TranslateAttrConfigDataItem(param1:Object)
      {
         super();
         m_id = param1["ID"];
         m_soulId = param1["SoulID"];
         m_transferType = param1["TransferType"];
         m_resItem = param1["Item2Del"];
         m_allSoul = param1["AllSoul"];
      }
      
      public function get allSoul() : String
      {
         return m_allSoul;
      }
      
      public function set allSoul(param1:String) : void
      {
         m_allSoul = param1;
      }
      
      public function get resItem() : int
      {
         return m_resItem;
      }
      
      public function set resItem(param1:int) : void
      {
         m_resItem = param1;
      }
      
      public function get transferType() : int
      {
         return m_transferType;
      }
      
      public function set transferType(param1:int) : void
      {
         m_transferType = param1;
      }
      
      public function get soulId() : int
      {
         return m_soulId;
      }
      
      public function set soulId(param1:int) : void
      {
         m_soulId = param1;
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function set id(param1:int) : void
      {
         m_id = param1;
      }
   }
}

