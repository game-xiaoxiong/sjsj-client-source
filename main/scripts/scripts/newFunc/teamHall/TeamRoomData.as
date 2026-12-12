package newFunc.teamHall
{
   import flash.utils.ByteArray;
   
   public class TeamRoomData
   {
      
      public var serialNumber:int;
      
      public var roomState:int;
      
      public var leaderName:String;
      
      public var leaderSex:int;
      
      public var passId:int;
      
      public var hasPassword:Boolean;
      
      public var memberList:Array = [];
      
      public var roomName:String = "";
      
      public var lockNum:int = 0;
      
      public function TeamRoomData()
      {
         super();
      }
      
      public function initData(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         this.serialNumber = param1.readInt();
         this.roomState = param1.readInt();
         this.leaderName = param1.readUTF();
         this.leaderSex = param1.readInt();
         this.passId = param1.readInt();
         this.hasPassword = param1.readInt() == 1;
         this.roomName = param1.readUTF();
         this.lockNum = 2 - param1.readInt();
         this.memberList = [];
         var _loc2_:int = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            memberList.push(param1.readInt());
            _loc3_++;
         }
      }
   }
}

