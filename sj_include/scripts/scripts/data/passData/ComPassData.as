package data.passData
{
   import data.GameData;
   
   public class ComPassData
   {
      
      public var finishCount:int = 0;
      
      private var _finishTimeNum:int = 0;
      
      private var _passId:int = 0;
      
      private var _passData:PassData;
      
      private var _finishTime:Date;
      
      public function ComPassData()
      {
         super();
      }
      
      public function get passData() : PassData
      {
         return this._passData;
      }
      
      public function get passId() : int
      {
         return this._passId;
      }
      
      public function set passId(param1:int) : void
      {
         this._passId = param1;
         this._passData = GameData.g_passKeyBox.getValue(this._passId) as PassData;
      }
      
      public function set finishTimeNum(param1:int) : void
      {
         this._finishTime = new Date(param1 * 1000);
      }
      
      public function get finishTime() : Date
      {
         return this._finishTime;
      }
   }
}

