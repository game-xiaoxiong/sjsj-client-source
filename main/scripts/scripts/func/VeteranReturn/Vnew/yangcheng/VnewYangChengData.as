package func.VeteranReturn.Vnew.yangcheng
{
   import data.AbsIconData;
   
   public class VnewYangChengData extends AbsIconData
   {
      
      public var Id:int;
      
      public var DayIndex:int;
      
      public var Progress:int;
      
      public var state:int;
      
      public function VnewYangChengData()
      {
         super();
      }
      
      public function clone() : VnewYangChengData
      {
         var _loc1_:VnewYangChengData = new VnewYangChengData();
         _loc1_.Id = this.Id;
         _loc1_.DayIndex = this.DayIndex;
         _loc1_.Progress = this.Progress;
         _loc1_.state = this.state;
         return _loc1_;
      }
   }
}

