package data.soul
{
   public class InscriptionPercentXmlData
   {
      
      private var m_iLock:int;
      
      private var m_iCostCoin:int;
      
      public function InscriptionPercentXmlData()
      {
         super();
      }
      
      public function get lock() : int
      {
         return this.m_iLock;
      }
      
      public function get costCoin() : int
      {
         return this.m_iCostCoin;
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_iLock = int(param1["Lock"]);
         this.m_iCostCoin = int(param1["CostCoin"]);
      }
   }
}

