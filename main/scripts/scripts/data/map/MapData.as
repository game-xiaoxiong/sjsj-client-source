package data.map
{
   public final class MapData
   {
      
      private var m_id:int;
      
      public var type:int;
      
      public var name:String;
      
      public var soundName:String;
      
      public var arrowsPoint:String;
      
      public var secondName:String;
      
      public var mapGridDataLink:String;
      
      public var width:int;
      
      public var height:int;
      
      public var layers:Array;
      
      public var decorations:Array;
      
      public var shadowType:int;
      
      public var particles:Array;
      
      public var TDMonsterWave:int;
      
      public var isTDInstance:Boolean = false;
      
      public var isParkourInstance:Boolean;
      
      public var regionType:int;
      
      public function MapData()
      {
         super();
      }
      
      public function get id() : int
      {
         return m_id;
      }
      
      public function set id(param1:int) : void
      {
         m_id = param1;
      }
   }
}

