package func.barracks.data
{
   import control.load.ResetBitmap;
   import utils.StringUtil;
   
   public class GodCampIconConfigDataItem
   {
      
      private var m_id:int;
      
      private var m_iconType:int;
      
      private var m_isFree:Boolean;
      
      private var m_cost:Array;
      
      private var m_res:String;
      
      public function GodCampIconConfigDataItem(param1:*)
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         super();
         m_id = param1["Id"];
         m_iconType = param1["IconType"];
         m_isFree = param1["IsFree"] == 0 ? false : true;
         m_cost = [];
         var _loc4_:Array = StringUtil.extractStringToArrayArr(param1["Cost"]);
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length)
         {
            _loc3_ = StringUtil.extractStringToArray(_loc4_[_loc2_]);
            m_cost.push({
               "resId":_loc3_[0],
               "resNum":_loc3_[1]
            });
            _loc2_++;
         }
         m_res = param1["res"];
      }
      
      public function createResetBitmap() : ResetBitmap
      {
         return new ResetBitmap(m_res);
      }
      
      public function get res() : String
      {
         return m_res;
      }
      
      public function get cost() : Array
      {
         return m_cost;
      }
      
      public function get isFree() : Boolean
      {
         return m_isFree;
      }
      
      public function get iconType() : int
      {
         return m_iconType;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

