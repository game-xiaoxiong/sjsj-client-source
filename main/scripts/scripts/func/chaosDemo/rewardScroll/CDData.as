package func.chaosDemo.rewardScroll
{
   import data.AbsIconData;
   
   public class CDData extends AbsIconData
   {
      
      public var Id:int;
      
      public var Progress:Number;
      
      public var state:int;
      
      public function CDData()
      {
         super();
      }
      
      public function clone() : CDData
      {
         var _loc1_:CDData = new CDData();
         _loc1_.Id = this.Id;
         _loc1_.Progress = this.Progress;
         _loc1_.state = this.state;
         return _loc1_;
      }
   }
}

