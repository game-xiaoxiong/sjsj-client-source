package func.kingdom.donateRank
{
   import animation.RandomMovingMc;
   
   public class DonateArray
   {
      
      public var defaultVisible:Boolean;
      
      private var m_visible:Boolean;
      
      private var m_arr:Array;
      
      public function DonateArray()
      {
         super();
         m_arr = [];
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_visible = param1;
         for each(var _loc2_:RandomMovingMc in m_arr)
         {
            if(!m_visible)
            {
               _loc2_.hide();
            }
            else
            {
               _loc2_.appear();
            }
         }
      }
      
      public function get visible() : Boolean
      {
         return m_visible;
      }
      
      public function push(param1:RandomMovingMc) : void
      {
         if(!m_visible)
         {
            param1.hide();
         }
         else
         {
            param1.appear();
         }
         m_arr.push(param1);
      }
   }
}

