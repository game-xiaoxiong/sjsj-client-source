package data.equip
{
   import data.ActionData;
   import utils.StringUtil;
   
   public class ActSuitData extends ActionData
   {
      
      private var m_hiddenParts:Array;
      
      public function ActSuitData()
      {
         super();
      }
      
      public function setHiddenParts(param1:String) : void
      {
         this.m_hiddenParts = [];
         if(param1 == "")
         {
            return;
         }
         this.m_hiddenParts = StringUtil.ToNumberArray(param1);
      }
      
      public function get hiddenParts() : Array
      {
         return this.m_hiddenParts;
      }
      
      public function set hiddenParts(param1:Array) : void
      {
         this.m_hiddenParts = param1;
      }
   }
}

