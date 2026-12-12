package data.propData
{
   public class PropStuffData extends PropBaseData
   {
      
      private var m_starType:int;
      
      public function PropStuffData()
      {
         super();
      }
      
      public function get starType() : int
      {
         return this.m_starType;
      }
      
      public function set starType(param1:int) : void
      {
         this.m_starType = param1;
      }
   }
}

