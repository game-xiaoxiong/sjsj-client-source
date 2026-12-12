package data.soul
{
   import data.GameData;
   import data.propData.PropBaseData;
   
   public class SoulSlotData
   {
      
      public var itemId:int;
      
      public var slotId:int;
      
      public var spirit:int;
      
      public var slv:int;
      
      public var lv:int;
      
      public var skinItem:int;
      
      public var mentalMethodScore:int;
      
      private var m_ball:PropBaseData;
      
      public var attrData:SoulAttrData;
      
      public function SoulSlotData()
      {
         super();
         this.m_ball = null;
         this.attrData = new SoulAttrData();
      }
      
      public function get ball() : PropBaseData
      {
         var _loc1_:PropBaseData = null;
         if(Boolean(this.m_ball))
         {
            _loc1_ = GameData.g_goodsList.getItem(this.m_ball.specId);
         }
         if(Boolean(_loc1_))
         {
            return _loc1_;
         }
         return this.m_ball;
      }
      
      public function set ball(param1:PropBaseData) : void
      {
         this.m_ball = param1;
      }
   }
}

