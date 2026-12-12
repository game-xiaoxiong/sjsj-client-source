package func.VeteranReturn.Vnew.jiJing
{
   import data.AbsIconData;
   
   public class VnewJJData extends AbsIconData
   {
      
      public var Id:int;
      
      public var state:int;
      
      public function VnewJJData()
      {
         super();
      }
      
      public function clone() : VnewJJData
      {
         var _loc1_:VnewJJData = new VnewJJData();
         _loc1_.Id = this.Id;
         _loc1_.state = this.state;
         return VnewJJData;
      }
   }
}

