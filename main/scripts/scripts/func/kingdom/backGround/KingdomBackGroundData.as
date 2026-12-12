package func.kingdom.backGround
{
   import data.GameData;
   import data.propData.PropBaseData;
   import func.kingdom.PlayerKingdomControl;
   import func.kingdom.other.OtherKingdomData;
   import utils.DateManage;
   
   public class KingdomBackGroundData
   {
      
      private var m_id:int;
      
      private var m_time:int;
      
      private var m_isUsing:Boolean;
      
      private var m_itemObj:PropBaseData;
      
      private var m_type:int;
      
      private var m_effectName:String;
      
      public function KingdomBackGroundData(param1:int, param2:int, param3:String)
      {
         super();
         this.m_id = param1;
         this.m_type = param2;
         m_effectName = param3;
         m_itemObj = GameData.g_propList.getProp(param1);
      }
      
      public static function get currentBg() : String
      {
         var _loc1_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         return _loc1_.currentBgType;
      }
      
      public static function getDataByIndex(param1:int, param2:int) : KingdomBackGroundData
      {
         var _loc3_:OtherKingdomData = PlayerKingdomControl.getInstance().getMyData();
         return _loc3_.getBgDataByIndex(param1,param2);
      }
      
      public function receiveData(param1:int, param2:int) : void
      {
         this.m_time = param2;
         if(this.m_id == param1)
         {
            this.m_isUsing = true;
         }
         else
         {
            this.m_isUsing = false;
         }
      }
      
      public function get id() : int
      {
         return this.m_id;
      }
      
      public function get time() : int
      {
         return m_time;
      }
      
      public function get isEnabled() : Boolean
      {
         if(DateManage.getInstance().getTime().time / 1000 > m_time)
         {
            return false;
         }
         return true;
      }
      
      public function get isUsing() : Boolean
      {
         return m_isUsing;
      }
      
      public function get Type() : int
      {
         if(m_itemObj == null)
         {
            return 0;
         }
         return m_itemObj.ItemKind2;
      }
      
      public function get BGtype() : int
      {
         return m_type;
      }
      
      public function get effectName() : String
      {
         return m_effectName;
      }
   }
}

