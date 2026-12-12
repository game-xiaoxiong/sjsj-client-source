package func.sportGameThird.data
{
   import data.AbsIconData;
   
   public class SportGameScoreData extends AbsIconData
   {
      
      public var Id:int;
      
      public var desc:String;
      
      public var score:int;
      
      public var maxScore:int;
      
      public var finalScore:int;
      
      public var finalMaxScore:int;
      
      public function SportGameScoreData()
      {
         super();
      }
      
      public function clone() : SportGameScoreData
      {
         var _loc1_:SportGameScoreData = new SportGameScoreData();
         _loc1_.Id = this.Id;
         _loc1_.desc = this.desc;
         _loc1_.score = this.score;
         _loc1_.maxScore = this.maxScore;
         _loc1_.finalScore = this.finalScore;
         _loc1_.finalMaxScore = this.finalMaxScore;
         return SportGameScoreData;
      }
   }
}

