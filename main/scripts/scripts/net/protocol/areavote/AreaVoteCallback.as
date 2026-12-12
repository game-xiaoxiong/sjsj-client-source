package net.protocol.areavote
{
   import flash.utils.ByteArray;
   import func.areavote.AreaVoteData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class AreaVoteCallback
   {
      
      public function AreaVoteCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8548,receiveAreaVoteData);
         Gateway.register(8550,receiveResVote);
      }
      
      public static function receiveAreaVoteData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:Array = [];
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_.push(ByteArrayUtilsForRead.readInt(param1));
            _loc4_++;
         }
         AreaVoteData.instance.setVoteData(_loc3_,_loc5_);
      }
      
      public static function receiveResVote(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("投票失败");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("你已经投过了哦，请明天再来");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("投票成功，请明天再来投票支持本国成为擂台赛举办国");
         }
      }
   }
}

