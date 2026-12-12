package uiComponent.tip
{
   import data.AbsIconData;
   
   public class weaponSoulTipsData extends AbsIconData
   {
      
      private var m_strTips:String = "";
      
      public function weaponSoulTipsData()
      {
         super();
      }
      
      public function get tipContent() : String
      {
         return this.m_strTips;
      }
      
      public function set tipContent(param1:String) : void
      {
         this.m_strTips = param1;
      }
   }
}

