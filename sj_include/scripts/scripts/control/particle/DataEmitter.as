package control.particle
{
   public class DataEmitter
   {
      
      public var id:int;
      
      public var type:int;
      
      public var speed:int;
      
      public var speedRand:Number = 0;
      
      public var direction:int;
      
      public var spread:Number = 0;
      
      public var rate:int;
      
      public var lineWidth:int;
      
      public var lineAngle:int = 60;
      
      public var gravity:Number = 0;
      
      public var gravityDirection:int;
      
      public var lifeSpan:int;
      
      public var lifeRand:Number = 0;
      
      public var imageName:String;
      
      public var imageArray:String;
      
      public var images:Array;
      
      public var x:int;
      
      public var y:int;
      
      public function DataEmitter()
      {
         super();
      }
   }
}

