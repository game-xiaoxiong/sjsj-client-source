package net.protocol.customerService
{
   import data.DataChatMsg;
   import data.customerService.ReplyContent;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.customerService.CustomerServiceControl;
   import ui.prompt.PromptControl;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(29185,recChatContent);
      }
      
      public static function recChatContent(param1:ByteArray) : void
      {
         var _loc9_:String = param1.readUTF();
         var _loc10_:String = param1.readUTF();
         var _loc13_:String = param1.readUTF();
         var _loc12_:int = int(param1.readUnsignedInt());
         var _loc14_:String = param1.readUTF();
         var _loc2_:Array = ReplyContent.getInstance().replyContentArr;
         var _loc7_:String = "<a href=\'event:usefull," + _loc12_.toString() + "," + _loc14_ + "\'>";
         var _loc5_:String = "<a href=\'event:nusefull," + _loc12_.toString() + "," + _loc14_ + "\'>";
         var _loc6_:String = "</a>";
         var _loc11_:String = "<font color=\'#ff0000\'><u>";
         var _loc4_:String = "</font></u>";
         _loc13_ += _loc11_ + "本次回答" + " " + _loc7_ + "【有帮助】" + _loc6_ + " " + _loc4_;
         _loc13_ = _loc13_ + " " + (_loc11_ + _loc5_ + "【没帮助】" + _loc6_ + _loc4_);
         var _loc3_:Array = [];
         _loc3_.push(_loc9_);
         _loc3_.push(_loc10_);
         _loc3_.push(_loc13_);
         _loc3_.push(_loc12_);
         _loc2_.push(_loc3_);
         var _loc8_:DataChatMsg = new DataChatMsg();
         _loc8_.playerName = "<font color=\'#ff22cc\' size=\'12px\'>纯猫猫</font>";
         _loc8_.msgStr = _loc13_;
         _loc8_.channelId = _loc12_;
         CustomerServiceControl.getInstance().addContent(_loc8_);
         PromptControl.getInstance().debugText("title: " + _loc9_ + " content: " + _loc10_ + " reply: " + _loc13_);
         CustomerServiceControl.getInstance().isOpenPanel();
      }
   }
}

