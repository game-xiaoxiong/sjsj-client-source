package data.soul
{
   import utils.StringUtil;
   
   public class InscriptionXmlData
   {
      
      private var m_iHole:int;
      
      private var m_arrParam:Array;
      
      public function InscriptionXmlData()
      {
         super();
      }
      
      public function get hole() : int
      {
         return this.m_iHole;
      }
      
      public function get param() : Array
      {
         return this.m_arrParam;
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_iHole = int(param1["Hole"]);
         this.m_arrParam = StringUtil.extractStringToArray(param1["Param"],";");
      }
   }
}

