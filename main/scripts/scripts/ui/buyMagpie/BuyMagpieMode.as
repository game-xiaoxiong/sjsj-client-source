package ui.buyMagpie
{
   public class BuyMagpieMode
   {
      
      public static var m_instance:BuyMagpieMode;
      
      public var isCanBuyMagpie:Boolean;
      
      public function BuyMagpieMode()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : BuyMagpieMode
      {
         if(!m_instance)
         {
            m_instance = new BuyMagpieMode();
         }
         return m_instance;
      }
   }
}

