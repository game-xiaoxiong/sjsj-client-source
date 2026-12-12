package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class ChatUI extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function ChatUI()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["fla_ChatPanelInPass"] = getDefinitionByName("fla_ChatPanelInPass") as Class;
         this.resourceDic["fla_ChatPanel"] = getDefinitionByName("fla_ChatPanel") as Class;
         this.resourceDic["fla_NewChatPanel"] = getDefinitionByName("fla_NewChatPanel") as Class;
         this.resourceDic["Fla_TextEmoji_Chat_Mc"] = getDefinitionByName("Fla_TextEmoji_Chat_Mc") as Class;
      }
   }
}

