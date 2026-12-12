package data.soul
{
   public class SoulSkinData
   {
      
      private var _uid:String;
      
      private var _soulId:int;
      
      private var _suitId:int;
      
      private var _propId:int;
      
      private var _isDefault:int;
      
      private var _isWear:int;
      
      private var _time:int;
      
      private var _tage:int;
      
      public function SoulSkinData()
      {
         super();
      }
      
      public function setData(param1:int, param2:int, param3:int, param4:int = 0, param5:int = 0, param6:int = 0) : void
      {
         this._soulId = param1;
         this._propId = param2;
         this._suitId = param3;
         this._isDefault = param6;
         this._time = param4;
         this._tage = param5;
      }
      
      public function get tage() : int
      {
         return this._tage;
      }
      
      public function get isWear() : Boolean
      {
         return this._isWear == 1;
      }
      
      public function get isDefault() : Boolean
      {
         return this._isDefault == 1;
      }
      
      public function get soulId() : int
      {
         return this._soulId;
      }
      
      public function get suitId() : int
      {
         return this._suitId;
      }
      
      public function get propId() : int
      {
         return this._propId;
      }
      
      public function get uid() : String
      {
         return this._uid;
      }
      
      public function set uid(param1:String) : void
      {
         this._uid = param1;
      }
      
      public function set propId(param1:int) : void
      {
         this._propId = param1;
      }
      
      public function set time(param1:int) : void
      {
         this._time = param1;
      }
      
      public function get time() : int
      {
         return this._time;
      }
   }
}

