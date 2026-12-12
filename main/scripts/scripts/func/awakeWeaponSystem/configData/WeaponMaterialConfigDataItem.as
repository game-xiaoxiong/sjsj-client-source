package func.awakeWeaponSystem.configData
{
   import utils.StringUtil;
   
   public class WeaponMaterialConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_jumpType:int;
      
      private var m_itemId:int;
      
      private var m_arg1:int;
      
      private var m_desc:String;
      
      private var m_starLevel:int;
      
      private var m_jumpPointVec:Vector.<JumpPointElement>;
      
      public function WeaponMaterialConfigDataItem(param1:Object)
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         super();
         m_jumpPointVec = new Vector.<JumpPointElement>();
         m_id = int(param1["ID"]);
         var _loc4_:Array = StringUtil.extractStringToArray(param1["JumpType"],";");
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length)
         {
            _loc3_ = StringUtil.extractStringToArray(_loc4_[_loc2_]);
            m_jumpPointVec.push(new JumpPointElement(_loc3_[0],_loc3_[1]));
            _loc2_++;
         }
         m_itemId = int(param1["ItemId"]);
         m_desc = param1["Desc"].toString();
         m_starLevel = int(param1["StarLevel"]);
      }
      
      public function get starLevel() : int
      {
         return m_starLevel;
      }
      
      public function get jumpPointVec() : Vector.<JumpPointElement>
      {
         return m_jumpPointVec;
      }
      
      public function get desc() : String
      {
         return m_desc;
      }
      
      public function get arg1() : int
      {
         return m_arg1;
      }
      
      public function get itemId() : int
      {
         return m_itemId;
      }
      
      public function get jumpType() : int
      {
         return m_jumpType;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

