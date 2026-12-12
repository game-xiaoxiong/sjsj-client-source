package func.VeteranReturn.Vnew.sign
{
   import data.AbsIconData;
   
   public class VnewSignData extends AbsIconData
   {
      
      public var Id:int;
      
      public var state:int;
      
      public function VnewSignData()
      {
         super();
      }
      
      public function clone() : VnewSignData
      {
         var _loc1_:VnewSignData = new VnewSignData();
         _loc1_.Id = this.Id;
         _loc1_.state = this.state;
         return _loc1_;
      }
   }
}

