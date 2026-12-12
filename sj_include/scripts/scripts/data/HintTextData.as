package data
{
   public class HintTextData
   {
      
      public var type:String;
      
      public var id:int;
      
      public var title:String;
      
      public var text:String;
      
      public var tips:String;
      
      public var btnLab:Array;
      
      public var callBack:Function;
      
      public function HintTextData()
      {
         super();
      }
      
      public function clone() : HintTextData
      {
         var _loc1_:HintTextData = new HintTextData();
         _loc1_.type = this.type;
         _loc1_.id = this.id;
         _loc1_.title = this.title;
         _loc1_.text = this.text;
         _loc1_.tips = this.tips;
         _loc1_.btnLab = this.btnLab;
         return _loc1_;
      }
   }
}

