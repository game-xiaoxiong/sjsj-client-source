package data
{
   public final class DataChatMsg
   {
      
      public var channelId:int;
      
      public var shareId:int;
      
      public var msgStr:String;
      
      public var playerID:int;
      
      public var playerName:String;
      
      public var destPlayerID:int;
      
      public var destPlayerName:String;
      
      public var faceID:Array;
      
      public var faceIndex:Array;
      
      public var showName:Boolean;
      
      public var goodsArr:Array;
      
      public var playerArr:Array;
      
      public var replaceStr:String = "";
      
      public var goodsTempArr:Array;
      
      public var url:String = "";
      
      public var suonaLevel:int;
      
      public function DataChatMsg()
      {
         super();
         this.faceIndex = new Array();
         this.faceID = new Array();
         this.goodsArr = new Array();
         this.playerArr = new Array();
         this.goodsTempArr = new Array();
         this.showName = true;
      }
      
      public function destroy() : void
      {
         this.faceID = null;
         this.faceIndex = null;
         this.goodsArr = null;
         this.playerArr = null;
      }
   }
}

