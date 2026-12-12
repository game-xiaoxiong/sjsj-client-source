package func.emojiSystem
{
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class EmojiSystemCallback
   {
      
      public function EmojiSystemCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8829,OnEmojiData);
         Gateway.register(8831,OnSetUsingEmoji);
         Gateway.register(8833,OnUsingEmoji);
      }
      
      private static function OnEmojiData(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:int = 0;
         var _loc11_:int = 0;
         var _loc5_:Array = [];
         var _loc3_:Array = [];
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_.push(_loc10_);
            _loc8_++;
         }
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc9_ = 0;
         while(_loc9_ < _loc6_)
         {
            _loc4_ = [];
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_.push(_loc2_,_loc11_);
            _loc3_.push(_loc4_);
            _loc9_++;
         }
         EmojiSystemControl.getInstance().receiveData(_loc5_,_loc3_);
         EmojiSystemControl.getInstance().updatePanel();
      }
      
      private static function OnSetUsingEmoji(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("设置成功");
               return;
            case 3:
               PromptControl.getInstance().autoDestroyText("表情重用");
         }
         PromptControl.getInstance().autoDestroyText("您还未拥有该表情");
      }
      
      private static function OnUsingEmoji(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               EmojiSystemControl.getInstance().lastPlayTime = _loc3_;
               RoleInfoManager.showEmojiPanel(false);
               return;
            default:
               PromptControl.getInstance().autoDestroyText("播放失败" + _loc2_);
               return;
         }
      }
   }
}

