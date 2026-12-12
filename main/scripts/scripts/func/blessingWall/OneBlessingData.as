package func.blessingWall
{
   public class OneBlessingData
   {
      
      private var m_blessingId:int;
      
      private var m_name:String;
      
      public function OneBlessingData(param1:int, param2:String)
      {
         super();
         this.m_blessingId = param1;
         this.m_name = param2;
      }
      
      public function getContent() : String
      {
         var _loc1_:String = "";
         return "<font color=\'#FFFFCC\'>[" + this.m_name + "] " + BlessingWallControl.getInstance().getBlessingWord(this.m_blessingId) + "</font>";
      }
      
      public function get name() : String
      {
         return this.m_name;
      }
   }
}

